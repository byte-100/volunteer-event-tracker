from datetime import datetime
from typing import Annotated, Literal
from pydantic import BaseModel, BeforeValidator, ConfigDict, Field

def sqlite_bool(value: object) -> object:
    """Convert SQLite 0/1 integers into Python booleans while keeping strict bools."""
    if isinstance(value, int) and not isinstance(value, bool):
        if value in (0, 1):
            return bool(value)
        raise ValueError("Expected 0 or 1 for boolean field")
    return value


SqliteBool = Annotated[bool, BeforeValidator(sqlite_bool)]


class ORMModel(BaseModel):
    model_config = ConfigDict(from_attributes=True)