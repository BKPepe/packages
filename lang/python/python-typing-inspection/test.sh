#!/bin/sh

[ "$1" = python3-typing-inspection ] || exit 0

python3 - << 'EOF'
from typing import Annotated, ClassVar, Final, Literal, Union

from typing_inspection import typing_objects
from typing_inspection.introspection import AnnotationSource, inspect_annotation, is_union_origin

assert typing_objects.is_literal(Literal)
assert typing_objects.is_classvar(ClassVar)
assert is_union_origin(Union)

result = inspect_annotation(Final[Annotated[int, "meta"]], annotation_source=AnnotationSource.CLASS)
assert result.type is int
assert result.qualifiers == {"final"}
assert result.metadata == ["meta"]
EOF
