from beet import Context

from mcbookshelf.meta import Module
from mcbookshelf.minecraft.number import context_target, length, score, storage
from mcbookshelf.pipeline.plugins import Generated, generator

RADIANS = 0.01745329252


@generator
def beet_default(ctx: Context) -> Generated:
    module: Module = ctx.meta["module"]
    x, y, z = (score(f"bs.pos.{axis}", context_target()).to_float() for axis in "xyz")
    h, v = (RADIANS * storage(f"{module.id}:", f"rotation[{index}]") for index in (0, 1))

    forward = z * h.cos() - x * h.sin()
    yield f"{module.id}:_convert/canonical_to_local/x", z * h.sin() + x * h.cos()
    yield f"{module.id}:_convert/canonical_to_local/y", forward * v.sin() + y * v.cos()
    yield f"{module.id}:_convert/canonical_to_local/z", forward * v.cos() - y * v.sin()

    forward = y * v.sin() + z * v.cos()
    yield f"{module.id}:_convert/local_to_canonical/x", x * h.cos() - forward * h.sin()
    yield f"{module.id}:_convert/local_to_canonical/y", y * v.cos() - z * v.sin()
    yield f"{module.id}:_convert/local_to_canonical/z", x * h.sin() + forward * h.cos()

    relative = [storage(f"{module.id}:", f"rel[{index}]") for index in range(3)]
    yield f"{module.id}:_get_distance", length(*relative)

    yield f"{module.id}:_get_direction/x", -(h.sin() * v.cos())
    yield f"{module.id}:_get_direction/y", -v.sin()
    yield f"{module.id}:_get_direction/z", h.cos() * v.cos()
