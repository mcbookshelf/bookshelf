import math

from beet import Context

from mcbookshelf.meta import Module
from mcbookshelf.minecraft.condition import Condition
from mcbookshelf.minecraft.number import Expression, cond, first, length, max_, min_, ref, storage
from mcbookshelf.pipeline.plugins import Generated, generator

type Vector = tuple[Expression, Expression, Expression]
type Rotation = tuple[Expression, Expression]
type Components = dict[str, Expression]

RADIANS = math.pi / 180
TINY = 1e-37
ATAN = [
    coefficient / RADIANS
    for coefficient in (
        0.999995630,
        -0.332994597,
        0.195635925,
        -0.121239071,
        0.057477314,
        -0.013480470,
    )
]


@generator
def beet_default(ctx: Context) -> Generated:
    module: Module = ctx.meta["module"]

    def read(feature: str, key: str = "vector") -> Vector:
        x, y, z = (storage(f"{module.id}:{feature}", f"in.{key}[{index}]") for index in range(3))
        return x, y, z

    def rotation(feature: str) -> Rotation:
        h, v = (storage(f"{module.id}:{feature}", f"in.rotation[{index}]") for index in range(2))
        return h, v

    angles = (ref(f"{module.id}:_cartesian_to_spherical/{angle}") for angle in "hv")

    for feature, provider in {
        "abs_max": abs_max(read("abs_max")),
        "abs_min": abs_min(read("abs_min")),
        "dot_product": dot_product(read("dot_product", "a"), read("dot_product", "b")),
        "length": length(*read("length")),
        "cross_product": cross_product(read("cross_product", "a"), read("cross_product", "b")),
        "normalize": normalize(read("normalize")),
        "world_to_local": world_to_local(read("world_to_local"), rotation("world_to_local")),
        "local_to_world": local_to_world(read("local_to_world"), rotation("local_to_world")),
        "spherical_to_cartesian": spherical_to_cartesian(read("spherical_to_cartesian")),
        "_cartesian_to_spherical": first_quadrant(read("cartesian_to_spherical")),
        "cartesian_to_spherical": cartesian_to_spherical(read("cartesian_to_spherical"), *angles),
    }.items():
        if isinstance(provider, Expression):
            yield f"{module.id}:{feature}", provider
        else:
            for component, value in provider.items():
                yield f"{module.id}:{feature}/{component}", value


def positive(x: Expression) -> Condition:
    return ~x.le(0)


def negative(x: Expression) -> Condition:
    return ~x.ge(0)


def abs_max(vector: Vector) -> Expression:
    x, y, z = vector
    return first(
        ((abs(x) - abs(y)).ge(0) & (abs(x) - abs(z)).ge(0), x),
        ((abs(y) - abs(z)).ge(0), y),
        default=z,
    )


def abs_min(vector: Vector) -> Expression:
    x, y, z = vector
    return first(
        ((abs(x) - abs(y)).le(0) & (abs(x) - abs(z)).le(0), x),
        ((abs(y) - abs(z)).le(0), y),
        default=z,
    )


def dot_product(a: Vector, b: Vector) -> Expression:
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def cross_product(a: Vector, b: Vector) -> Components:
    return {
        "x": a[1] * b[2] - a[2] * b[1],
        "y": a[2] * b[0] - a[0] * b[2],
        "z": a[0] * b[1] - a[1] * b[0],
    }


def normalize(vector: Vector) -> Components:
    x, y, z = vector
    size = max_(length(x, y, z), TINY)
    return {"x": x / size, "y": y / size, "z": z / size}


def world_to_local(vector: Vector, rotation: Rotation) -> Components:
    x, y, z = vector
    h, v = RADIANS * rotation[0], RADIANS * rotation[1]
    forward = z * h.cos() - x * h.sin()
    return {
        "x": z * h.sin() + x * h.cos(),
        "y": forward * v.sin() + y * v.cos(),
        "z": forward * v.cos() - y * v.sin(),
    }


def local_to_world(vector: Vector, rotation: Rotation) -> Components:
    x, y, z = vector
    h, v = RADIANS * rotation[0], RADIANS * rotation[1]
    forward = y * v.sin() + z * v.cos()
    return {
        "x": x * h.cos() - forward * h.sin(),
        "y": y * v.cos() - z * v.sin(),
        "z": x * h.sin() + forward * h.cos(),
    }


def spherical_to_cartesian(vector: Vector) -> Components:
    h, v, r = vector
    h, v = RADIANS * h, RADIANS * v
    return {
        "x": -r * h.sin() * v.cos(),
        "y": -r * v.sin(),
        "z": r * h.cos() * v.cos(),
    }


def cartesian_to_spherical(vector: Vector, yaw: Expression, pitch: Expression) -> Components:
    """The yaw, pitch and length of a vector, from its angles in the first quadrant."""
    x, y, z = vector
    yaw = cond(negative(z), 180 - yaw, yaw)
    return {
        "h": cond(positive(x), -yaw, yaw),
        "v": cond(positive(y), -pitch, pitch),
        "r": length(x, y, z),
    }


def first_quadrant(vector: Vector) -> Components:
    x, y, z = vector
    return {"h": atan(abs(x), abs(z)), "v": atan(abs(y), length(x, z))}


def atan(y: Expression, x: Expression) -> Expression:
    """The angle in degrees of a point with positive coordinates, from the x axis."""
    ratio = min_(x, y) / max_(x, y, TINY)
    square = ratio**2
    polynomial = ATAN[-1]
    for coefficient in reversed(ATAN[:-1]):
        polynomial = coefficient + square * polynomial
    angle = ratio * polynomial
    return cond(positive(y - x), 90 - angle, angle)
