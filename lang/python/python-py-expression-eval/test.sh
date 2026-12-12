#!/bin/sh

[ "$1" = python3-py-expression-eval ] || exit 0

python3 - << 'EOF'
from py_expression_eval import Parser

parser = Parser()
expr = parser.parse("32 + (celsius * 9 / 5)")
assert expr.variables() == ["celsius"]
assert expr.evaluate({"celsius": 100}) == 212
assert parser.evaluate("2 ^ x", {"x": 3}) == 8
assert parser.parse("sqrt(x) + abs(y)").evaluate({"x": 16, "y": -2}) == 6
EOF
