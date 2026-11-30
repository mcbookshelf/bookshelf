# 🧭 Position

**`#bs.position:help`**

Read and write entity positions and rotations as scoreboard values.

```{image} /_imgs/modules/position.png
:align: center
:class: dark_light p-2
```

```{pull-quote}
"The excitement lies in the exploration of the world around us."

-- Jim Peebles
```

---

## Scores

The functions of this module read and write the scores of the entity that runs them: `bs.pos.x`, `bs.pos.y` and `bs.pos.z` for a position in blocks, `bs.rot.h` and `bs.rot.v` for a rotation in degrees.

A score is a whole number, so each function takes a `scale`. With `1000`, 1.5 blocks are stored as 1500. With `0.001`, a score of 1500 is 1.5 blocks.

```{admonition} Score limit
:class: warning

A score holds a number from -2147483648 to 2147483647. A value multiplied by the scale must stay in that range: with a scale of `1000`, a position must be less than 2147483 blocks from the origin of the world.
```

---

## Functions

The following functions are available in this module.

---

### Add position

:::::{tab-set}
::::{tab-item} x,y,z

```{feature} bs.position:add_pos/xyz
```

*Example: move 48.85 blocks along x and 2.29 blocks along z*

```mcfunction
# Once
scoreboard players set @s bs.pos.x 4885
scoreboard players set @s bs.pos.y 0
scoreboard players set @s bs.pos.z 229
function #bs.position:add_pos/xyz.in {scale:0.01}
```

::::
::::{tab-item} x

```{feature} bs.position:add_pos/x
```

*Example: move 70 blocks along x*

```mcfunction
# Once
scoreboard players set @s bs.pos.x 70
function #bs.position:add_pos/x.in {scale:1}
```

::::
::::{tab-item} y

```{feature} bs.position:add_pos/y
```

*Example: move 82 blocks up*

```mcfunction
# Once
scoreboard players set @s bs.pos.y 82
function #bs.position:add_pos/y.in {scale:1}
```

::::
::::{tab-item} z

```{feature} bs.position:add_pos/z
```

*Example: move 65 blocks along z*

```mcfunction
# Once
scoreboard players set @s bs.pos.z 65
function #bs.position:add_pos/z.in {scale:1}
```

::::
:::::

---

### Add rotation

:::::{tab-set}
::::{tab-item} h,v

```{feature} bs.position:add_rot/hv
```

*Example: turn 45 degrees to the right and look 10 degrees further up*

```mcfunction
# Once
scoreboard players set @s bs.rot.h 45
scoreboard players set @s bs.rot.v -10
function #bs.position:add_rot/hv.in {scale:1}
```

::::
::::{tab-item} h

```{feature} bs.position:add_rot/h
```

*Example: turn 22.5 degrees to the right*

```mcfunction
# Once
scoreboard players set @s bs.rot.h 225
function #bs.position:add_rot/h.in {scale:0.1}
```

::::
::::{tab-item} v

```{feature} bs.position:add_rot/v
```

*Example: look 30 degrees further down*

```mcfunction
# Once
scoreboard players set @s bs.rot.v 30
function #bs.position:add_rot/v.in {scale:1}
```

::::
:::::

---

### Add position and rotation

```{feature} bs.position:add_pos_and_rot
```

*Example: move 1.5 blocks up and turn 90 degrees to the right*

```mcfunction
# Once
scoreboard players set @s bs.pos.x 0
scoreboard players set @s bs.pos.y 15
scoreboard players set @s bs.pos.z 0
scoreboard players set @s bs.rot.h 900
scoreboard players set @s bs.rot.v 0
function #bs.position:add_pos_and_rot.in {scale:0.1}
```

---

### Convert position

:::::{tab-set}
::::{tab-item} Canonical to local

```{feature} bs.position:convert/canonical_to_local
```

*Example: convert a position that is 10 blocks south of you to your local axes*

```mcfunction
# Once
scoreboard players set @s bs.pos.x 0
scoreboard players set @s bs.pos.y 0
scoreboard players set @s bs.pos.z 10
execute rotated as @s run function #bs.position:convert/canonical_to_local

# See the result
tellraw @a [{text:"Left: ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.x"},color:"gold"},{text:", up: ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.y"},color:"gold"},{text:", forward: ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.z"},color:"gold"}]
```

::::
::::{tab-item} Local to canonical

```{feature} bs.position:convert/local_to_canonical
```

*Example: convert a position that is 10 blocks in front of you to the axes of the world*

```mcfunction
# Once
scoreboard players set @s bs.pos.x 0
scoreboard players set @s bs.pos.y 0
scoreboard players set @s bs.pos.z 10
execute rotated as @s run function #bs.position:convert/local_to_canonical

# See the result
tellraw @a [{text:"X = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.x"},color:"gold"},{text:", Y = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.y"},color:"gold"},{text:", Z = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.z"},color:"gold"}]
```

::::
:::::

```{dropdown} What is a local position?
:color: info
:icon: question

A canonical position is measured along the axes of the world: x, y and z. A local position is measured along the axes of a rotation: left, up and forward. These are the axes of the `^` symbol in commands. When the rotation changes, a local position turns with it.
```

---

### Get position

:::::{tab-set}
::::{tab-item} x,y,z

```{feature} bs.position:get_pos/xyz
```

*Example: get your position, in thousandths of a block*

```mcfunction
# Once
execute at @s run function #bs.position:get_pos/xyz.in {scale:1000}

# See the result
tellraw @a [{text:"X = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.x"},color:"gold"},{text:", Y = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.y"},color:"gold"},{text:", Z = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.z"},color:"gold"}]
```

::::
::::{tab-item} x

```{feature} bs.position:get_pos/x
```

*Example: get your x coordinate, in thousandths of a block*

```mcfunction
# Once
execute at @s run function #bs.position:get_pos/x.in {scale:1000}

# See the result
tellraw @a [{text:"X = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.x"},color:"gold"}]
```

::::
::::{tab-item} y

```{feature} bs.position:get_pos/y
```

*Example: get your y coordinate, in thousandths of a block*

```mcfunction
# Once
execute at @s run function #bs.position:get_pos/y.in {scale:1000}

# See the result
tellraw @a [{text:"Y = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.y"},color:"gold"}]
```

::::
::::{tab-item} z

```{feature} bs.position:get_pos/z
```

*Example: get your z coordinate, in thousandths of a block*

```mcfunction
# Once
execute at @s run function #bs.position:get_pos/z.in {scale:1000}

# See the result
tellraw @a [{text:"Z = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.z"},color:"gold"}]
```

::::
:::::

---

### Get rotation

:::::{tab-set}
::::{tab-item} h,v

```{feature} bs.position:get_rot/hv
```

*Example: get your rotation, in thousandths of a degree*

```mcfunction
# Once
execute at @s run function #bs.position:get_rot/hv.in {scale:1000}

# See the result
tellraw @a [{text:"H = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.rot.h"},color:"gold"},{text:", V = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.rot.v"},color:"gold"}]
```

::::
::::{tab-item} h

```{feature} bs.position:get_rot/h
```

*Example: get your horizontal rotation, in thousandths of a degree*

```mcfunction
# Once
execute at @s run function #bs.position:get_rot/h.in {scale:1000}

# See the result
tellraw @a [{text:"H = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.rot.h"},color:"gold"}]
```

::::
::::{tab-item} v

```{feature} bs.position:get_rot/v
```

*Example: get your vertical rotation, in thousandths of a degree*

```mcfunction
# Once
execute at @s run function #bs.position:get_rot/v.in {scale:1000}

# See the result
tellraw @a [{text:"V = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.rot.v"},color:"gold"}]
```

::::
:::::

---

### Get position and rotation

```{feature} bs.position:get_pos_and_rot
```

*Example: save your position and your rotation, to come back to them later*

```mcfunction
# Once
execute at @s run function #bs.position:get_pos_and_rot.in {scale:1000}

# Later
function #bs.position:set_pos_and_rot.in {scale:0.001}
```

---

### Get relative

```{feature} bs.position:get_relative
```

*Example: get your position relative to the nearest creeper, in blocks*

```mcfunction
# Once
execute at @n[type=minecraft:creeper] run function #bs.position:get_relative.in {scale:1}

# See the result
tellraw @a [{text:"X = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.x"},color:"gold"},{text:", Y = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.y"},color:"gold"},{text:", Z = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.z"},color:"gold"}]
```

---

### Get direction

```{feature} bs.position:get_direction
```

*Example: get the direction you look in, as a vector 2 blocks long, in thousandths of a block*

```mcfunction
# Once
execute rotated as @s run function #bs.position:get_direction.in {scale:2000}

# See the result
tellraw @a [{text:"X = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.x"},color:"gold"},{text:", Y = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.y"},color:"gold"},{text:", Z = ",color:"dark_gray"},{score:{name:"@s",objective:"bs.pos.z"},color:"gold"}]
```

---

### Get distance

```{feature} bs.position:get_distance
```

*Example: get the distance between you and the nearest sheep, in blocks*

```mcfunction
# Once
execute at @n[type=minecraft:sheep] store result score @s my_objective run function #bs.position:get_distance.in {scale:1}

# See the result
tellraw @a [{text:"Distance: ",color:"dark_gray"},{score:{name:"@s",objective:"my_objective"},color:"gold"}]
```

---

### Set position

:::::{tab-set}
::::{tab-item} x,y,z

```{feature} bs.position:set_pos/xyz
```

*Example: teleport to 48.85 0 2.29*

```mcfunction
# Once
scoreboard players set @s bs.pos.x 4885
scoreboard players set @s bs.pos.y 0
scoreboard players set @s bs.pos.z 229
function #bs.position:set_pos/xyz.in {scale:0.01}
```

::::
::::{tab-item} x

```{feature} bs.position:set_pos/x
```

*Example: teleport to x = 70, your y and z unchanged*

```mcfunction
# Once
scoreboard players set @s bs.pos.x 70
function #bs.position:set_pos/x.in {scale:1}
```

::::
::::{tab-item} y

```{feature} bs.position:set_pos/y
```

*Example: teleport to y = 82, your x and z unchanged*

```mcfunction
# Once
scoreboard players set @s bs.pos.y 82
function #bs.position:set_pos/y.in {scale:1}
```

::::
::::{tab-item} z

```{feature} bs.position:set_pos/z
```

*Example: teleport to z = 65, your x and y unchanged*

```mcfunction
# Once
scoreboard players set @s bs.pos.z 65
function #bs.position:set_pos/z.in {scale:1}
```

::::
:::::

---

### Set rotation

:::::{tab-set}
::::{tab-item} h,v

```{feature} bs.position:set_rot/hv
```

*Example: look east, 10 degrees up*

```mcfunction
# Once
scoreboard players set @s bs.rot.h -90
scoreboard players set @s bs.rot.v -10
function #bs.position:set_rot/hv.in {scale:1}
```

::::
::::{tab-item} h

```{feature} bs.position:set_rot/h
```

*Example: look north*

```mcfunction
# Once
scoreboard players set @s bs.rot.h 180
function #bs.position:set_rot/h.in {scale:1}
```

::::
::::{tab-item} v

```{feature} bs.position:set_rot/v
```

*Example: look at the horizon*

```mcfunction
# Once
scoreboard players set @s bs.rot.v 0
function #bs.position:set_rot/v.in {scale:1}
```

::::
:::::

---

### Set position and rotation

```{feature} bs.position:set_pos_and_rot
```

*Example: teleport to 48.85 0 2.29 and look south, at the horizon*

```mcfunction
# Once
scoreboard players set @s bs.pos.x 4885
scoreboard players set @s bs.pos.y 0
scoreboard players set @s bs.pos.z 229
scoreboard players set @s bs.rot.h 0
scoreboard players set @s bs.rot.v 0
function #bs.position:set_pos_and_rot.in {scale:0.01}
```

---

```{include} ../_templates/comments.md
```
