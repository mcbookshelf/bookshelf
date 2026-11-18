from beet import Context

from mcbookshelf.meta import Module
from mcbookshelf.minecraft.number import Expression, score, storage
from mcbookshelf.pipeline.plugins import Generated, generator


def bezier(
    p0: Expression,
    p1: Expression,
    p2: Expression,
    p3: Expression,
    t: Expression,
) -> Expression:
    return p0 + t * (3 * (1 - t) * ((p1 - p0) + t * (p2 - p1)) + t**2 * (p3 - p0))


def bspline(
    p0: Expression,
    p1: Expression,
    p2: Expression,
    p3: Expression,
    t: Expression,
) -> Expression:
    return p1 + (
        (1 - t) ** 3 * (p0 - p1) + ((1 + t) ** 3 - 4 * t**3) * (p2 - p1) + t**3 * (p3 - p1)
    ) / 6


def catmull_rom(
    p0: Expression,
    p1: Expression,
    p2: Expression,
    p3: Expression,
    t: Expression,
) -> Expression:
    return p1 + t * (
        0.5 * (1 - t) ** 2 * (p1 - p0)
        + (7 / 6 - 1.5 * (t - 2 / 3) ** 2) * (p2 - p1)
        + (0.5 * (t - 0.5) ** 2 - 0.125) * (p3 - p1)
    )


def hermite(
    p0: Expression,
    m0: Expression,
    p1: Expression,
    m1: Expression,
    t: Expression,
) -> Expression:
    """Tangents are points: the tangent vectors are `m0 - p0` and `m1 - p1`."""
    return p0 + t * (
        (1 - t) ** 2 * (m0 - p0)
        + (1.125 - 2 * (t - 0.75) ** 2) * (p1 - p0)
        + ((t - 0.5) ** 2 - 0.25) * (m1 - p1)
    )


def linear(
    p0: Expression,
    p1: Expression,
    _p2: Expression,
    _p3: Expression,
    t: Expression,
) -> Expression:
    return p0 + t * (p1 - p0)


# curve, then the points of the first segment and the points each next segment adds
CURVES = {
    "bezier": (bezier, 4, 3),
    "bspline": (bspline, 4, 1),
    "catmull_rom": (catmull_rom, 4, 1),
    "hermite": (hermite, 4, 2),
    "linear": (linear, 2, 1),
}


@generator
def beet_default(ctx: Context) -> Generated:
    module: Module = ctx.meta["module"]
    n, i, s = (score("bs.ctx", holder).to_float() for holder in ("#n", "#i", "#s"))
    step = storage(f"{module.id}:sample", "in.step")
    yield f"{module.id}:_sample/time", i * step - s
    yield f"{module.id}:_sample/next", ((1 + s) / step).ceil().to_int()

    for name, (curve, first, size) in CURVES.items():
        t = storage(f"{module.id}:{name}", "in.time")
        for index, axis in enumerate("xyz"):
            points = (storage(f"{module.id}:{name}", f"in.points[{p}][{index}]") for p in range(4))
            yield f"{module.id}:{name}/{axis}", curve(*points, t)

        segments = (n - (first - size)) / size if size > 1 else n - (first - size)
        yield f"{module.id}:_evaluate/{name}", t - s
        yield f"{module.id}:_sample/last/{name}", (0.000001 + segments / step).floor().to_int()
