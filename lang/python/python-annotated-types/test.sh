#!/bin/sh

[ "$1" = python3-annotated-types ] || exit 0

python3 - << 'EOF'
from typing import Annotated, get_args

import annotated_types as at

age = Annotated[int, at.Ge(0), at.Lt(150)]
ge, lt = get_args(age)[1:]
assert (ge.ge, lt.lt) == (0, 150)
assert at.Len(1, 5) == at.Len(min_length=1, max_length=5)
assert list(at.Interval(gt=1, le=9)) == [at.Gt(1), at.Le(9)]
EOF
