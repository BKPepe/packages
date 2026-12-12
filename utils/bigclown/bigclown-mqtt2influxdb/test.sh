#!/bin/sh

[ "$1" = bigclown-mqtt2influxdb ] || exit 0

set -e

# Loads every module of the bridge and validates the shipped configuration
mqtt2influxdb --test --config /etc/bigclown-mqtt2influxdb.yml

# The write client comes from a patch of this package. The expected lines are
# what influxdb3-python 0.21.0 gives for the same points.
python3 - << 'EOF'
import gzip
import os
import threading
from datetime import datetime, timedelta, timezone
from http.server import BaseHTTPRequestHandler, HTTPServer

from mqtt2influxdb.influxdb import InfluxDBClient3, InfluxDBError, Point

when = datetime(2026, 12, 12, 16, 0, 0, tzinfo=timezone.utc)
cases = [
    (
        Point("temperature").tag("id", "kit 1").field("value", 21.5).field("count", 3).time(when),
        r"temperature,id=kit\ 1 count=3i,value=21.5 1797091200000000000",
    ),
    (Point("room 1,east").field("value", 1), r"room\ 1\,east value=1i"),
    (Point("m").tag("a=b", "x,y z").field("value", 1.5), r"m,a\=b=x\,y\ z value=1.5"),
    (Point("m").tag("path", "C:\\temp").tag("dir", "tmp\\").field("value", 1), r"m,dir=tmp\ ,path=C:\temp value=1i"),
    (Point("m").tag("id", "a\nb").field("value", 1), r"m,id=a\nb value=1i"),
    (Point("m").tag("empty", "").tag("none", None).tag("id", 7).field("value", 1), "m,id=7 value=1i"),
    (Point("m").field("text", 'say "hi" \\ bye'), r'm text="say \"hi\" \\ bye"'),
    (Point("m").field("b", True).field("i", -3).field("f", 21.0).field("small", 1e-07), "m b=true,f=21,i=-3i,small=1e-07"),
    (Point("m").field("none", None).field("nan", float("nan")).field("value", 2), "m value=2i"),
    (Point("m").tag("id", "x").field("nan", float("nan")).field("inf", float("inf")), ""),
    (Point("m").field("value", 1).time(datetime(2026, 12, 12, 16, 0, 0)), "m value=1i 1797091200000000000"),
    (Point("m").field("value", 1).time(when.astimezone(timezone(timedelta(hours=1)))), "m value=1i 1797091200000000000"),
    (Point("m").field("value", 1).time(when + timedelta(microseconds=123456)), "m value=1i 1797091200123456000"),
]
for point, expected in cases:
    line = point.to_line_protocol()
    assert line == expected, (line, expected)

try:
    Point("m").field("value", [1, 2]).to_line_protocol()
except ValueError:
    pass
else:
    raise SystemExit("a list was accepted as a field value")

# What goes over the wire, checked against a local HTTP server
os.environ["NO_PROXY"] = "127.0.0.1"
seen = []


class Handler(BaseHTTPRequestHandler):
    def do_POST(self):
        body = self.rfile.read(int(self.headers["Content-Length"]))
        seen.append((self.path, self.headers, body))
        self.send_response(204 if self.headers["Authorization"] == "Token secret" else 401)
        self.send_header("Content-Length", "0")
        self.end_headers()

    def log_message(self, *args):
        pass


server = HTTPServer(("127.0.0.1", 0), Handler)
threading.Thread(target=server.serve_forever, daemon=True).start()
host = f"127.0.0.1:{server.server_port}"

client = InfluxDBClient3(host=host, token="secret", org="home", database="node", enable_gzip=True)
client.write(cases[0][0])
# A point without a usable field is not sent
client.write(cases[9][0])
client.close()
((path, headers, body),) = seen
assert path == "/api/v2/write?org=home&bucket=node&precision=ns", path
assert headers["Content-Encoding"] == "gzip", headers.items()
assert gzip.decompress(body).decode() == cases[0][1], body

client = InfluxDBClient3(host=f"http://{host}", token="wrong", org="home", database="node")
try:
    client.write(cases[0][0])
except InfluxDBError as e:
    assert "HTTP 401" in str(e), e
else:
    raise SystemExit("a refused write did not raise")
client.close()
assert seen[1][1]["Content-Encoding"] is None, seen[1][1].items()
server.shutdown()
EOF
