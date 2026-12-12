#!/bin/sh

[ "$1" = python3-pycron ] || exit 0

python3 - "$2" << 'EOF'
import glob
import os
import sys
from datetime import datetime

import pycron

# pycron has no version attribute. The version that the build took from the
# source archive is in the metadata of the installed package.
site = os.path.dirname(os.path.dirname(pycron.__file__))
(metadata,) = glob.glob(os.path.join(site, "pycron-*.dist-info", "METADATA"))
with open(metadata) as f:
    assert f"\nVersion: {sys.argv[1]}\n" in f.read(), metadata

monday_noon = datetime(2026, 12, 7, 12, 30)
assert pycron.is_now("* * * * *", monday_noon)
assert pycron.is_now("30 12 * * 1", monday_noon)
assert pycron.is_now("*/15 8-16 * 12 mon-fri", monday_noon)
assert not pycron.is_now("0 12 * * *", monday_noon)
assert not pycron.is_now("30 12 * * 0", monday_noon)
EOF
