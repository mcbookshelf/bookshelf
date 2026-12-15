from collections import defaultdict
from collections.abc import Callable, Hashable

from beet import BlockTag, Context, Function

from mcbookshelf.minecraft import condition, snbt
from mcbookshelf.minecraft.block import Block, State, block_table, changing, get_blocks
from mcbookshelf.minecraft.number import Expression, btree, const
from mcbookshelf.pipeline.plugins import Generated, generator
from mcbookshelf.templates import header

type Layout = tuple[tuple[str, tuple[str, ...]], ...]
type Option = tuple[str, tuple[str, ...]]

VALUES: dict[str, Callable[[Block], Hashable]] = {
    "item": lambda block: block.item,
    "instrument": lambda block: block.instrument,
    "sounds": lambda block: block.sounds,
    "blast_resistance": lambda block: block.blast_resistance,
    "friction": lambda block: block.friction,
    "hardness": lambda block: block.hardness,
    "jump_factor": lambda block: block.jump_factor,
    "speed_factor": lambda block: block.speed_factor,
}

TAGS: dict[str, Callable[[Block], bool]] = {
    "can_occlude": lambda block: block.can_occlude,
    "has_state": lambda block: bool(block.properties),
    "ignited_by_lava": lambda block: block.ignited_by_lava,
}

PREDICATES: dict[str, Callable[[State], bool]] = {
    "is_conductive": lambda state: state.is_conductive,
    "is_spawnable": lambda state: state.is_spawnable,
}


TRAITS = ("material", "color", "form", "mineral", "condition", "oxidation", "waxed")
SHAPES = (
    "wall_hanging_sign",
    "hanging_sign",
    "wall_sign",
    "sign",
    "wall_banner",
    "banner",
    "bed",
    "button",
    "pressure_plate",
    "fence_gate",
    "fence",
    "trapdoor",
    "door",
    "slab",
    "stairs",
    "wall",
    "carpet",
    "cake",
    "candle",
    "pane",
    "bars",
    "chain",
    "sapling",
    "fungus",
    "propagule",
)
SHAPE_ALIASES = {"bars": "pane", "fungus": "sapling", "propagule": "sapling"}
COLORS = (
    "white",
    "light_gray",
    "gray",
    "black",
    "brown",
    "red",
    "orange",
    "yellow",
    "lime",
    "green",
    "cyan",
    "light_blue",
    "blue",
    "purple",
    "magenta",
    "pink",
)
WOODS = (
    "acacia",
    "bamboo",
    "birch",
    "cherry",
    "crimson",
    "dark_oak",
    "jungle",
    "mangrove",
    "oak",
    "pale_oak",
    "spruce",
    "warped",
)
MINERALS = (
    "coal",
    "copper",
    "diamond",
    "emerald",
    "gold",
    "iron",
    "lapis",
    "quartz",
    "redstone",
)
MATERIALS = (
    "amethyst",
    "andesite",
    "basalt",
    "bedrock",
    "blackstone",
    "bone",
    "bookshelf",
    "cake",
    "calcite",
    "candle",
    "cinnabar",
    "clay",
    "concrete",
    "deepslate",
    "diorite",
    "dirt",
    "dripstone",
    "end_stone",
    "glass",
    "granite",
    "gravel",
    "hay",
    "honey",
    "honeycomb",
    "ice",
    "kelp",
    "magma",
    "mud",
    "nether",
    "netherite",
    "obsidian",
    "prismarine",
    "pumpkin",
    "purpur",
    "resin",
    "sand",
    "sandstone",
    "shulker_box",
    "snow",
    "soul",
    "sponge",
    "stone",
    "sulfur",
    "terracotta",
    "tnt",
    "tuff",
    "wool",
)
FORMS = (
    "chiseled_bricks",
    "planks",
    "log",
    "wood",
    "leaves",
    "mosaic",
    "bricks",
    "tiles",
    "cobbled",
    "chiseled",
    "cut",
    "smooth",
    "pillar",
    "polished",
    "grate",
    "lamp",
    "dark",
    "glazed",
    "powder",
    "packed",
    "carved",
    "raw",
    "ore",
    "coarse",
    "path",
    "podzol",
    "grass",
    "mycelium",
    "rooted",
    "wart",
    "debris",
    "gilded",
    "reinforced",
    "frosted",
    "crying",
    "tinted",
    "potent",
    "soil",
    "wet",
    "suspicious",
    "nylium",
)
WORDS: dict[str, dict[str, str]] = {
    **{color: {"color": color} for color in COLORS},
    **{material: {"material": material} for material in (*WOODS, *MINERALS, *MATERIALS)},
    **{form: {"form": form} for form in (*FORMS, "stripped")},
    "brick": {"form": "bricks"},
    "tile": {"form": "tiles"},
    "bulb": {"form": "lamp"},
    "stem": {"form": "log"},
    "hyphae": {"form": "wood"},
    "netherrack": {"material": "nether"},
    "cobblestone": {"material": "stone", "form": "cobbled"},
    "cracked": {"condition": "cracked"},
    "mossy": {"condition": "mossy"},
    "exposed": {"oxidation": "exposed"},
    "weathered": {"oxidation": "weathered"},
    "oxidized": {"oxidation": "oxidized"},
    "waxed": {"waxed": "waxed"},
    "block": {},
    "dried": {},
    "stained": {},
}
SPECIAL_TRAITS: dict[str, dict[str, str] | None] = {
    "ancient_debris": {"material": "netherite", "form": "debris"},
    "bamboo_block": {"material": "bamboo", "form": "log"},
    "bricks": {"form": "bricks"},
    "crimson_nylium": {"material": "crimson", "form": "nylium"},
    "glowstone": {"material": "nether", "form": "lamp"},
    "grass_block": {"material": "dirt", "form": "grass"},
    "heavy_weighted_pressure_plate": {"material": "iron"},
    "jack_o_lantern": {"material": "pumpkin", "form": "lamp"},
    "light_weighted_pressure_plate": {"material": "gold"},
    "mycelium": {"material": "dirt", "form": "mycelium"},
    "podzol": {"material": "dirt", "form": "podzol"},
    "redstone_lamp": {"material": "redstone", "form": "lamp"},
    "sea_lantern": {"material": "prismarine", "form": "lamp"},
    "soul_sand": {"material": "soul", "form": "sand"},
    "stripped_bamboo_block": {"material": "bamboo", "form": "stripped_log"},
    "warped_nylium": {"material": "warped", "form": "nylium"},
    "bamboo": None,
    "kelp": None,
    "nether_wart": None,
    "powder_snow": None,
    "pumpkin_stem": None,
    "snow": None,
}


@generator
def beet_default(ctx: Context) -> Generated:
    blocks = list(get_blocks(ctx.cache["minecraft"]).values())
    layouts = {(): 0} | {b.properties: 0 for b in blocks if b.properties}
    layouts = {layout: index for index, layout in enumerate(layouts)}
    options = {option: 0 for layout in layouts for option in layout}
    options = {option: index for index, option in enumerate(options)}
    owner = {id(state): block for block in blocks for state in block.states}
    lights = {b.id: tuple(changing(b, _levels(b))) for b in blocks if len(set(_levels(b))) > 1}
    keys = sorted(set(lights.values()))
    light = {block: keys.index(names) for block, names in lights.items()}

    tables: dict[str, object] = {}
    providers, table = block_table(blocks, {"id": lambda state: owner[id(state)].id})
    yield "bs.block:_block", providers["id"]
    tables["ids"] = [{"id": value} if value else {} for value in table]
    providers, table = block_table(blocks, {"properties": lambda state: state.properties})
    yield "bs.block:_properties", providers["properties"]
    tables["properties"] = [dict(value or ()) for value in table]
    tables["values"] = values = {}
    for name, value in VALUES.items():
        providers, table = block_table(blocks, {name: lambda state, v=value: v(owner[id(state)])})
        yield f"bs.block:_get_{name}", providers[name]
        values[name] = [_value(found) for found in table]
    traits = {b.id: found for b in blocks if (found := _traits(b.id))}
    tables["blocks"] = {
        b.id: _record(b, layouts[b.properties], light.get(b.id), traits.get(b.id))
        for b in blocks
    }
    tables["sets"] = sets = defaultdict(list)
    for block, found in sorted(traits.items()):
        sets[found["set"]].append({"id": block, **{name: found[name] for name in TRAITS}})
    tables["traits"] = {
        shape: {",".join(c[name] for name in TRAITS): c["id"] for c in candidates}
        for shape, candidates in sets.items()
    }
    tables["items"] = _items(blocks)
    tables["options"] = [
        {value: list(choices[i:] + choices[:i]) for i, value in enumerate(choices)}
        for _, choices in options
    ]
    yield "bs.block:__load__", Function([
        "",
        *(
            f"data modify storage bs.block: {key} set value {snbt.dumps(value)}"
            for key, value in tables.items()
        ),
    ])

    yield "bs.block:_get_luminance", _luminance(blocks)
    yield "bs.block:_get_string", btree(
        blocks,
        lambda block: const(layouts[block.properties]),
        lambda group: condition.block(block.id for block in group),
    )
    for name, test in TAGS.items():
        yield f"bs.block:{name}", BlockTag({"values": [b.id for b in blocks if test(b)]})
    for name, test in PREDICATES.items():
        yield f"bs.block:{name}", _predicate(blocks, test)

    for layout, index in layouts.items():
        yield from _layout(layout, index, options)
    for (name, _), index in options.items():
        yield f"bs.block:shift_properties/option/{index}", _function(
            f"$data modify storage bs.block:state value.properties.{name}"
            f' set from storage bs.block: options[{index}]."$({name})"[$(_s)]',
        )
    for index, names in enumerate(keys):
        path = "".join(f'."$({name})"' for name in names)
        yield f"bs.block:lookup_luminance/{index}", _function(
            "$data modify storage bs.block:lookup_luminance out"
            f" set from storage bs.block:lookup_luminance out{path}",
        )


def _layout(layout: Layout, index: int, options: dict[Option, int]) -> Generated:
    """The functions that read or write the properties of a layout."""
    state = "[" + ",".join(f"{name}=$({name})" for name, _ in layout) + "]" if layout else ""
    block = f"$(id){state}"
    yield f"bs.block:lookup_string/{index}", _function(
        f'$data modify storage bs.block:lookup_string out set value "{block}"',
    )
    yield f"bs.block:get_string/{index}", _function(
        f'$data modify storage bs.block:get_string out set value "{block}"',
    )
    yield f"bs.block:setblock/{index}", _function(f"$return run setblock ~ ~ ~ {block} $(_mode)")
    yield f"bs.block:fill_state/{index}", _function(
        f"$return run fill $(_from) $(_to) {block} $(_mode)",
    )
    for feature in ("set_id", "fill_id"):
        yield f"bs.block:{feature}/{index}", _function(
            *([f"function bs.block:apply/{index} with storage bs.block: args"] if layout else []),
            "data modify storage bs.block: args merge from storage bs.block: args._p",
            "data modify storage bs.block: args._nbt set from block ~ ~ ~",
            f"function bs.block:setblock/{index} with storage bs.block: args",
            "execute if data storage bs.block: args._nbt"
            " run data modify block ~ ~ ~ {} merge from storage bs.block: args._nbt",
        )
    if not layout:
        return
    yield f"bs.block:apply/{index}", _function(*(
        f"$data modify storage bs.block: args._p.{name}"
        f' set from storage bs.block: options[{options[name, values]}]."$({name})"[0]'
        for name, values in layout
    ))
    merge, shift = [], []
    for name, values in layout:
        test = f'execute if data storage bs.block:merge_properties in{{properties:["{name}"]}}'
        merge.append(f"{test} run data modify storage bs.block: args.{name}"
                     f" set from storage bs.block: args._w.{name}")
        test = f"execute if data storage bs.block:shift_properties in.properties.{name}"
        path = f"in.properties.{name}"
        amount = f'{{type:"storage",storage:"bs.block:shift_properties",path:"{path}"}}'
        shift.append(f"{test} run data modify storage bs.block: args._s set compute default"
                     f' integer {{type:"floor_mod",left:{amount},right:{len(values)}}}')
        shift.append(f"{test} run function bs.block:shift_properties/option/{options[name, values]}"
                     " with storage bs.block: args")
    yield f"bs.block:merge_properties/{index}", _function(
        *merge,
        f"function bs.block:apply/{index} with storage bs.block: args",
    )
    yield f"bs.block:shift_properties/{index}", _function(*shift)


def _record(block: Block, layout: int, light: int | None, traits: dict | None) -> dict:
    """What the features that read the value need to know about a block id."""
    defaults = dict(block.defaults)
    record: dict[str, object] = {
        "args": {"id": block.id, "_l": layout, "_p": defaults, **defaults},
        "state": _default(block),
        "item": block.item,
        "instrument": block.instrument,
        "sounds": dict(block.sounds),
        "blast_resistance": block.blast_resistance,
        "friction": block.friction,
        "hardness": block.hardness,
        "jump_factor": block.jump_factor,
        "speed_factor": block.speed_factor,
    }
    if traits:
        record["traits"] = traits
    levels = _levels(block)
    if light is None:
        record["luminance"] = levels[0]
        return record
    names = changing(block, levels)
    trie: dict = {"_m": light}
    for state in block.states:
        node = trie
        for name in names[:-1]:
            node = node.setdefault(state.get(name), {})
        node[state.get(names[-1])] = state.luminance
    record["luminance"] = trie
    return record


def _traits(block: str) -> dict[str, str] | None:
    """The set of a block and the value of each of its traits, from the words of its id."""
    name = block.removeprefix("minecraft:")
    shape = next((s for s in SHAPES if name == s or name.endswith(f"_{s}")), "cube")
    if name in SPECIAL_TRAITS:
        found = SPECIAL_TRAITS[name]
    else:
        words = name if shape in ("cube", name) else name.removesuffix(f"_{shape}")
        found = _words(words.split("_") if words else [])
    if found is None or not any(n in found for n in ("material", "color", "form")):
        return None
    found = dict(found)
    if shape == "carpet":
        found.setdefault("material", "wool")
    if shape in ("slab", "stairs") and "form" not in found and found.get("material") in WOODS:
        found["form"] = "planks"
    return {"set": SHAPE_ALIASES.get(shape, shape), **{n: found.get(n, "") for n in TRAITS}}


def _words(words: list[str]) -> dict[str, str] | None:
    """The traits the words of a block id name, longest words first."""
    found: dict[str, str] = {}
    materials, forms = [], []
    i = 0
    while i < len(words):
        size = next((n for n in (3, 2, 1) if "_".join(words[i:i + n]) in WORDS), 0)
        if not size:
            return None
        for key, value in WORDS["_".join(words[i:i + size])].items():
            {"material": materials, "form": forms}.get(key, []).append(value)
            if key not in ("material", "form"):
                found[key] = value
        i += size
    if "stripped" in forms:
        forms = [f"stripped_{form}" for form in forms if form != "stripped"]
    if "chiseled" in forms and "bricks" in forms:
        forms = ["chiseled_bricks"]
    if forms:
        found["form"] = min(forms, key=lambda f: FORMS.index(f.removeprefix("stripped_")))
    if found.get("form") == "ore":
        found["mineral"] = materials.pop()
        materials = materials or ["stone"]
    if len(materials) > 1:
        return None
    return found | ({"material": materials[0]} if materials else {})


def _default(block: Block) -> dict:
    """The default state of a block, without properties when it has none."""
    if block.defaults:
        return {"id": block.id, "properties": dict(block.defaults)}
    return {"id": block.id}


def _levels(block: Block) -> tuple[int, ...]:
    return tuple(state.luminance for state in block.states)


def _items(blocks: list[Block]) -> dict[str, dict]:
    """The default state of the block each item places: the block of its id, or the first one."""
    found: dict[str, Block] = {}
    for block in blocks:
        if block.item != "minecraft:air" and (block.item not in found or block.id == block.item):
            found[block.item] = block
    return {item: _default(block) for item, block in sorted(found.items())}


def _luminance(blocks: list[Block]) -> Expression:
    """The light level of the block, from its properties when it depends on them."""
    def value(block: Block) -> Expression:
        levels = _levels(block)
        if len(set(levels)) == 1:
            return const(levels[0])
        names = changing(block, levels)
        cells = {tuple(state.get(n) for n in names): state.luminance for state in block.states}
        return btree(
            cells.items(),
            lambda cell: const(cell[1]),
            lambda half: condition.any_of(*(_state(names, key) for key, _ in half)),
        )

    return btree(blocks, value, lambda group: condition.block(block.id for block in group))


def _predicate(blocks: list[Block], test: Callable[[State], bool]) -> condition.Condition:
    """A predicate true for the block states that pass the test."""
    always = [b.id for b in blocks if all(test(s) for s in b.states)]
    groups: dict[tuple[tuple[str, ...], frozenset], list[str]] = defaultdict(list)
    for block in blocks:
        results = tuple(test(state) for state in block.states)
        if any(results) and not all(results):
            names = tuple(changing(block, results))
            cells = frozenset(
                tuple(state.get(n) for n in names) for state in block.states if test(state)
            )
            groups[names, cells].append(block.id)
    return condition.any_of(condition.block(always), *(
        condition.block(ids) & condition.any_of(*(_state(names, cell) for cell in sorted(cells)))
        for (names, cells), ids in groups.items()
    ))


def _state(names: tuple[str, ...] | list[str], values: tuple[str, ...]) -> condition.Condition:
    pairs = zip(names, values, strict=True)
    return condition.all_of(*(condition.block_state(n, v) for n, v in pairs))


def _value(found: object) -> object:
    """A value of a world table: sounds as a compound, a hole as an empty string."""
    if found is None:
        return ""
    if isinstance(found, tuple):
        return dict(found)
    return found


def _function(*lines: str) -> Function:
    return Function([header(), "", *lines])
