#!/bin/sh

[ "$1" = python3-pydantic-core ] || exit 0

python3 - "$2" << 'EOF'
import sys

import pydantic_core
from pydantic_core import SchemaSerializer, SchemaValidator, ValidationError, core_schema

assert pydantic_core.__version__ == sys.argv[1], pydantic_core.__version__

schema = core_schema.typed_dict_schema(
    {
        "host": core_schema.typed_dict_field(core_schema.str_schema(min_length=1)),
        "port": core_schema.typed_dict_field(core_schema.int_schema(ge=0, le=65535)),
    }
)
validator = SchemaValidator(schema)
assert validator.validate_python({"host": "localhost", "port": "1883"}) == {"host": "localhost", "port": 1883}
assert validator.validate_json('{"host": "::1", "port": 8181}') == {"host": "::1", "port": 8181}

try:
    validator.validate_python({"host": "", "port": 70000})
except ValidationError as e:
    assert e.error_count() == 2, e
else:
    sys.exit("invalid data passed validation")

serializer = SchemaSerializer(schema)
assert serializer.to_json({"host": "localhost", "port": 1883}) == b'{"host":"localhost","port":1883}'
EOF
