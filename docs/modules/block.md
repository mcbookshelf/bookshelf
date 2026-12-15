# 🧱 Block

**`#bs.block:help`**

Manipulate blocks with their states and NBT, and combine block properties.

```{pull-quote}
"Architecture is the thoughtful making of space."

-- Louis Kahn
```

---

## Block states

Most functions work on the **current block state**, kept in `bs.block:state value`. A state is the compound Minecraft uses for the `block_state` of a block display: an `id` and, when the block has any, its `properties`. Properties left out take their default value.

```mcfunction
data modify storage bs.block:state value set value {id:"minecraft:oak_stairs",properties:{facing:"east"}}
```

The functions chain on it: get a state from the world or from an id, edit it, then place it, spawn it or read its attributes.

*Example: copy the stairs below your feet 3 blocks up, turned to the east and made of spruce*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_state
function #bs.block:replace_id.in {id:"minecraft:spruce_stairs"}
function #bs.block:replace_properties.in {properties:{facing:"east"}}
execute positioned ~ ~2 ~ run function #bs.block:set_state
```

```{admonition} Unknown blocks
:class: warning

Functions fail on a state whose `id` is not a block: lookups give no output, and edits leave the state unchanged.
```

---

## Traits

`map_id` and `mix_id` swap a block for another one of the same shape: stairs stay stairs, slabs stay slabs, full blocks stay full blocks. They pick it by its **traits**, read from the words of its id:

| Trait | Values, for example |
|-------|---------------------|
| `material` | `oak`, `spruce`, `stone`, `deepslate`, `sandstone`, `copper`, `glass`, `wool` |
| `color` | the 16 dye colors: `red`, `light_blue`… |
| `form` | `planks`, `log`, `stripped_log`, `bricks`, `tiles`, `polished`, `chiseled`, `cut`, `smooth`, `cobbled` |
| `mineral` | the mineral of an ore: `coal`, `iron`, `gold`, `diamond`… |
| `condition` | `cracked`, `mossy` |
| `oxidation` | `exposed`, `weathered`, `oxidized` |
| `waxed` | `waxed` |

A block has at most one value per trait: `mossy_stone_brick_stairs` is made of `stone`, in the `bricks` form, and `mossy`. Plain `stone_stairs` have no form.

- `map_id` gives the block the value the given block has for each listed trait, even no value.
- `mix_id` gives it only the values it has none of.

When no block of the shape has all the traits asked for, the listed traits come first, in their order, then the other traits of the block. For each one, a block with the value wins, then a block without the trait. The function fails when no block of the shape has the value of the first listed trait, or when either block has no traits, such as a furnace.

---

## Functions

The following functions are available in this module.

---

### Emit particle

```{feature} bs.block:emit_particle
```

*Example: emit the particle of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_state
execute positioned ~ ~-1 ~ run function #bs.block:emit_particle.in {with:{position:"~ ~1 ~",speed:5,count:30}}
```

---

### Fill

``````{tab-set}
`````{tab-item} State

```{feature} bs.block:fill_state
```

*Example: fill a cube of east facing oak stairs around you*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:oak_stairs",properties:{facing:"east"}}
function #bs.block:fill_state.in {from:"~-3 ~-3 ~-3",to:"~3 ~3 ~3",with:{}}
```

`````
`````{tab-item} Id

```{feature} bs.block:fill_id
```

*Example: turn every stairs around you into spruce stairs, keeping their state*

```mcfunction
# Once
function #bs.block:fill_id.in {id:"minecraft:spruce_stairs",from:"~-3 ~-3 ~-3",to:"~3 ~3 ~3",with:{filter:"#minecraft:stairs"}}
```

`````
``````

---

### Get block

``````{tab-set}
`````{tab-item} Id

```{feature} bs.block:get_id
```

*Example: get the id of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_id

# See the result
data get storage bs.block:state value
```

`````
`````{tab-item} State

```{feature} bs.block:get_state
```

*Example: get the block below your feet, with all its properties*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_state

# See the result
data get storage bs.block:state value
```

`````
`````{tab-item} Item

```{feature} bs.block:get_item
```

*Example: get the item of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_item

# See the result
data get storage bs.block:get_item out
```

`````
`````{tab-item} String

```{feature} bs.block:get_string
```

*Example: get the block below your feet as a block argument*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_string

# See the result
data get storage bs.block:get_string out
```

`````
``````

---

### Get attributes

``````{tab-set}
`````{tab-item} Blast resistance

````{feature} bs.block:get_blast_resistance
```{dropdown} What is Blast Resistance?
:color: info
:icon: question
Blast resistance is a numeric value used by Minecraft to determine how well a block resists explosions. Higher values mean the block is harder to destroy by TNT, creepers, or other explosions.
```
````

*Example: get the blast resistance of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_blast_resistance

# See the result
data get storage bs.block:get_blast_resistance out
```

`````
`````{tab-item} Friction

````{feature} bs.block:get_friction
```{dropdown} What is Friction?
:color: info
:icon: question
Friction is a numeric value used by Minecraft to determine how slippery a block is. For example, normal blocks like stone have a friction of `0.6`, while ice has a higher friction of `0.98`.
```
````

*Example: get the friction of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_friction

# See the result
data get storage bs.block:get_friction out
```

`````
`````{tab-item} Hardness

````{feature} bs.block:get_hardness
```{dropdown} What is Hardness?
:color: info
:icon: question
Hardness is a numeric value used by Minecraft to determine how long it takes to break a block with a tool. For example, stone has a higher hardness than dirt, and obsidian has one of the highest hardness values in the game.
```
````

*Example: get the hardness of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_hardness

# See the result
data get storage bs.block:get_hardness out
```

`````
`````{tab-item} Instrument

```{feature} bs.block:get_instrument
```

*Example: get the note block instrument of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_instrument

# See the result
data get storage bs.block:get_instrument out
```

`````
`````{tab-item} Jump factor

```{feature} bs.block:get_jump_factor
```

*Example: get the jump factor of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_jump_factor

# See the result
data get storage bs.block:get_jump_factor out
```

`````
`````{tab-item} Luminance

````{feature} bs.block:get_luminance
```{note}
The luminance can depend on the block state: a `light` block emits as much light as its level says.
```
````

*Example: get the light level emitted by the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_luminance

# See the result
data get storage bs.block:get_luminance out
```

`````
`````{tab-item} Sounds

```{feature} bs.block:get_sounds
```

*Example: get the step sound of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_sounds

# See the result
data get storage bs.block:get_sounds out.step
```

`````
`````{tab-item} Speed factor

```{feature} bs.block:get_speed_factor
```

*Example: get the speed factor of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_speed_factor

# See the result
data get storage bs.block:get_speed_factor out
```

`````
``````

---

### From id or item

``````{tab-set}
`````{tab-item} Id

```{feature} bs.block:from_id
```

*Example: get oak stairs with their default properties*

```mcfunction
# Once
function #bs.block:from_id.in {id:"minecraft:oak_stairs"}

# See the result
data get storage bs.block:state value
```

`````
`````{tab-item} Item

```{feature} bs.block:from_item
```

*Example: get the block placed by the item in your mainhand*

```mcfunction
# Once
data modify storage bs.block:from_item in.item set from entity @s SelectedItem.id
function #bs.block:from_item

# See the result
data get storage bs.block:state value
```

`````
``````

---

### Is touching power

``````{tab-set}
`````{tab-item} Any

```{feature} bs.block:is_touching_power
```

*Example: check whether you stand next to a powered block or a power source*

```mcfunction
# Once
execute if function #bs.block:is_touching_power run say POWERED
```

`````
`````{tab-item} Strong

```{feature} bs.block:is_touching_strong_power
```

*Example: check whether you stand next to a strongly powered block*

```mcfunction
# Once
execute if function #bs.block:is_touching_strong_power run say STRONG POWER
```

`````
`````{tab-item} Weak

```{feature} bs.block:is_touching_weak_power
```

*Example: check whether you stand next to a weakly powered block*

```mcfunction
# Once
execute if function #bs.block:is_touching_weak_power run say WEAK POWER
```

`````
``````

---

### Lookup attributes

``````{tab-set}
`````{tab-item} Item

```{feature} bs.block:lookup_item
```

*Example: get the item of redstone wire*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:redstone_wire"}
function #bs.block:lookup_item

# See the result: minecraft:redstone
data get storage bs.block:lookup_item out
```

`````
`````{tab-item} String

```{feature} bs.block:lookup_string
```

*Example: get east facing oak stairs as a block argument*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:oak_stairs",properties:{facing:"east"}}
function #bs.block:lookup_string

# See the result: minecraft:oak_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
data get storage bs.block:lookup_string out
```

`````
`````{tab-item} Blast resistance

```{feature} bs.block:lookup_blast_resistance
```

*Example: get the blast resistance of obsidian*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:obsidian"}
function #bs.block:lookup_blast_resistance

# See the result
data get storage bs.block:lookup_blast_resistance out
```

`````
`````{tab-item} Friction

```{feature} bs.block:lookup_friction
```

*Example: get the friction of ice*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:ice"}
function #bs.block:lookup_friction

# See the result
data get storage bs.block:lookup_friction out
```

`````
`````{tab-item} Hardness

```{feature} bs.block:lookup_hardness
```

*Example: get the hardness of stone*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:stone"}
function #bs.block:lookup_hardness

# See the result
data get storage bs.block:lookup_hardness out
```

`````
`````{tab-item} Instrument

```{feature} bs.block:lookup_instrument
```

*Example: get the note block instrument of gold blocks*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:gold_block"}
function #bs.block:lookup_instrument

# See the result
data get storage bs.block:lookup_instrument out
```

`````
`````{tab-item} Jump factor

```{feature} bs.block:lookup_jump_factor
```

*Example: get the jump factor of honey blocks*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:honey_block"}
function #bs.block:lookup_jump_factor

# See the result
data get storage bs.block:lookup_jump_factor out
```

`````
`````{tab-item} Luminance

```{feature} bs.block:lookup_luminance
```

*Example: get the light level emitted by a light block of level 4*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:light",properties:{level:"4"}}
function #bs.block:lookup_luminance

# See the result
data get storage bs.block:lookup_luminance out
```

`````
`````{tab-item} Sounds

```{feature} bs.block:lookup_sounds
```

*Example: get the sounds of glass*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:glass"}
function #bs.block:lookup_sounds

# See the result
data get storage bs.block:lookup_sounds out
```

`````
`````{tab-item} Speed factor

```{feature} bs.block:lookup_speed_factor
```

*Example: get the speed factor of soul sand*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:soul_sand"}
function #bs.block:lookup_speed_factor

# See the result
data get storage bs.block:lookup_speed_factor out
```

`````
``````

---

### Match

```{feature} bs.block:match
```

*Example: check whether the block below your feet is stairs facing east*

```mcfunction
# Once
data modify storage bs.block:match in set value {block:"#minecraft:stairs[facing=east]"}
execute positioned ~ ~-1 ~ if function #bs.block:match run say EAST STAIRS
```

---

### Modify id

``````{tab-set}
`````{tab-item} Replace

```{feature} bs.block:replace_id
```

*Example: turn oak stairs into spruce stairs, keeping their state*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:oak_stairs",properties:{facing:"east",half:"top"}}
function #bs.block:replace_id.in {id:"minecraft:spruce_stairs"}

# See the result
data get storage bs.block:state value
```

`````
`````{tab-item} Map

```{feature} bs.block:map_id
```

*Example: turn oak stairs into spruce stairs, from spruce planks, keeping their state*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:oak_stairs"}
function #bs.block:map_id.in {id:"minecraft:spruce_planks",traits:["material"]}

# See the result
data get storage bs.block:state value
```

`````
`````{tab-item} Mix

```{feature} bs.block:mix_id
```

*Example: turn stone stairs into stone brick stairs, from stone bricks*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:stone_stairs"}
function #bs.block:mix_id.in {id:"minecraft:stone_bricks",traits:["form"]}

# See the result
data get storage bs.block:state value
```

`````
``````

---

### Modify properties

``````{tab-set}
`````{tab-item} Replace

```{feature} bs.block:replace_properties
```

*Example: turn stairs to the east and upside down*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:oak_stairs"}
function #bs.block:replace_properties.in {properties:{facing:"east",half:"top"}}

# See the result
data get storage bs.block:state value
```

`````
`````{tab-item} Shift

```{feature} bs.block:shift_properties
```

*Example: turn a sign by a quarter turn*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:oak_sign",properties:{rotation:"0"}}
function #bs.block:shift_properties.in {properties:{rotation:4}}

# See the result
data get storage bs.block:state value
```

```{admonition} Order of the values
:class: info

Numbers go up, `false` comes before `true`, and the other values follow the order Minecraft gives them. `facing` goes north, south, west, east, so shifting it by 2 turns a block around.
```

`````
`````{tab-item} Merge

```{feature} bs.block:merge_properties
```

*Example: give oak stairs the facing and half of the stairs below your feet*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:oak_stairs"}
execute positioned ~ ~-1 ~ run function #bs.block:merge_properties.in {properties:["facing","half"]}

# See the result
data get storage bs.block:state value
```

`````
``````

---

### Play sound

``````{tab-set}
`````{tab-item} Break

```{feature} bs.block:play_break_sound
```

*Example: play the break sound of glass*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:glass"}
function #bs.block:play_break_sound.in {with:{source:"block"}}
```

`````
`````{tab-item} Fall

```{feature} bs.block:play_fall_sound
```

*Example: play the fall sound of glass*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:glass"}
function #bs.block:play_fall_sound.in {with:{source:"block"}}
```

`````
`````{tab-item} Hit

```{feature} bs.block:play_hit_sound
```

*Example: play the hit sound of glass*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:glass"}
function #bs.block:play_hit_sound.in {with:{source:"block"}}
```

`````
`````{tab-item} Place

```{feature} bs.block:play_place_sound
```

*Example: play the place sound of glass*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:glass"}
function #bs.block:play_place_sound.in {with:{source:"block"}}
```

`````
`````{tab-item} Step

```{feature} bs.block:play_step_sound
```

*Example: play the step sound of the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ run function #bs.block:get_id
function #bs.block:play_step_sound.in {with:{source:"block"}}
```

`````
``````

---

### Set block

``````{tab-set}
`````{tab-item} State

```{feature} bs.block:set_state
```

*Example: place east facing oak stairs at 0 0 0, destroying the block there*

```mcfunction
# Once
data modify storage bs.block:state value set value {id:"minecraft:oak_stairs",properties:{facing:"east"}}
execute positioned 0 0 0 run function #bs.block:set_state.in {with:{mode:"destroy"}}
```

`````
`````{tab-item} Id

```{feature} bs.block:set_id
```

*Example: turn the chest at 0 0 0 into a trapped chest, keeping its state and items*

```mcfunction
# Once
execute positioned 0 0 0 run function #bs.block:set_id.in {id:"minecraft:trapped_chest",with:{}}
```

`````
``````

---

### Spawn entity

``````{tab-set}
`````{tab-item} Block display

```{feature} bs.block:spawn_block_display
```

*Example: spawn a block display of the block at 0 0 0*

```mcfunction
# Once
execute positioned 0 0 0 run function #bs.block:get_state
function #bs.block:spawn_block_display
```

`````
`````{tab-item} Solid block display

```{feature} bs.block:spawn_solid_block_display
```

*Example: spawn a block display with a hitbox of the block at 0 0 0*

```mcfunction
# Once
execute positioned 0 0 0 run function #bs.block:get_state
function #bs.block:spawn_solid_block_display
```

`````
`````{tab-item} Falling block

```{feature} bs.block:spawn_falling_block
```

*Example: spawn a falling block of the block at 0 0 0, with no gravity*

```mcfunction
# Once
execute positioned 0 0 0 run function #bs.block:get_state
function #bs.block:spawn_falling_block.in {with:{nbt:{NoGravity:true}}}
```

`````
``````

---

## Predicates

The following predicates are available in this module.

---

### Is conductive

````{feature} predicate bs.block:is_conductive
```{note}
The conductivity can depend on the block state: a slab is conductive only when it is a double slab.
```
````

*Example: check whether the block below your feet conducts redstone*

```mcfunction
# Once
execute positioned ~ ~-1 ~ if predicate bs.block:is_conductive run say CONDUCTIVE
```

---

### Is powered

``````{tab-set}
`````{tab-item} Any

```{feature} predicate bs.block:is_powered
```

*Example: check whether the block below your feet is powered*

```mcfunction
# Once
execute positioned ~ ~-1 ~ if predicate bs.block:is_powered run say POWERED
```

`````
`````{tab-item} Strongly

````{feature} predicate bs.block:is_strongly_powered
```{dropdown} What is Strongly Powered?
:color: info
:icon: question
A block is strongly powered when it can power adjacent redstone dust (including redstone dust on and beneath the block), in addition to activating adjacent mechanism component, and powering redstone repeaters and redstone comparators facing away from the block.

A block becomes strongly powered by being powered by a redstone power component, a powered redstone repeater, or a powered redstone comparator.
```
````

`````
`````{tab-item} Weakly

````{feature} predicate bs.block:is_weakly_powered
```{dropdown} What is Weakly Powered?
:color: info
:icon: question
A block that is weakly powered cannot power adjacent redstone dust, but can still activate adjacent redstone mechanisms, and power redstone repeaters and redstone comparators facing away from the block.

A block becomes weakly powered when it is powered only by redstone dust.
```
````

`````
``````

---

### Is spawnable

````{feature} predicate bs.block:is_spawnable
```{note}
This does not consider the light level. The result can depend on the block state: a slab is spawnable only when it is not a bottom slab.
```
````

*Example: check whether a mob could spawn on the block below your feet*

```mcfunction
# Once
execute positioned ~ ~-1 ~ if predicate bs.block:is_spawnable run say SPAWNABLE
```

---

## Tags

The following tags are available in this module.

---

### Can occlude

```{feature} block_tag bs.block:can_occlude
```

---

### Has state

```{feature} block_tag bs.block:has_state
```

---

### Ignited by lava

```{feature} block_tag bs.block:ignited_by_lava
```

---

```{include} ../_templates/comments.md
```
