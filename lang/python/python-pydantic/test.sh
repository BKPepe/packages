#!/bin/sh

[ "$1" = python3-pydantic ] || exit 0

python3 - "$2" << 'EOF'
import sys
from pathlib import Path

import pydantic
from pydantic import BaseModel, ConfigDict, Field, ValidationError, field_validator, model_validator

assert pydantic.VERSION == sys.argv[1], pydantic.VERSION


class Broker(BaseModel):
    model_config = ConfigDict(extra="forbid")

    host: str = Field(..., min_length=1)
    port: int = Field(default=1883, ge=0, le=65535)
    username: str | None = None
    password: str | None = None
    cafile: Path | None = None

    @field_validator("host", mode="after")
    @classmethod
    def lower_host(cls, v: str) -> str:
        return v.lower()

    @model_validator(mode="after")
    def check_auth(self) -> "Broker":
        if self.username and not self.password:
            raise ValueError("username requires password")
        return self


class Config(BaseModel):
    broker: Broker
    topics: list[str] = Field(..., min_length=1)
    tags: dict[str, str] = Field(default_factory=dict)


config = Config.model_validate(
    {"broker": {"host": "Example.ORG", "port": "8883", "cafile": "/etc/ssl/cert.pem"}, "topics": ["node/#"]}
)
assert config.broker.host == "example.org"
assert config.broker.port == 8883
assert config.broker.cafile == Path("/etc/ssl/cert.pem")
assert config.tags == {}
assert Config.model_validate_json(config.model_dump_json()) == config

for bad in (
    {"broker": {"host": "", "port": 1883}, "topics": ["a"]},
    {"broker": {"host": "a", "port": 70000}, "topics": ["a"]},
    {"broker": {"host": "a", "extra": 1}, "topics": ["a"]},
    {"broker": {"host": "a", "username": "u"}, "topics": ["a"]},
    {"broker": {"host": "a"}, "topics": []},
):
    try:
        Config.model_validate(bad)
    except ValidationError:
        pass
    else:
        sys.exit(f"invalid data passed validation: {bad}")
EOF
