# 🏔️ Terrain

Build a terrain from noise, with [bs.generation](../modules/generation.md) and [bs.random](../modules/random.md).

The examples use fractal noise, which makes large hills with smaller details on top.

---

## Heightmap

The simplest terrain gives each column a height. The command that runs at each position gives the indexes of the position to a 2D noise as coordinates, then uses the value as the height.

*Example: shape a terrain of 32 by 32 blocks, from 1 to 10 blocks high*

The `column` function reads the noise of its position, and turns it into a height:

`@function terrain:column`
```mcfunction
data modify storage bs.random:fractal_noise in set value {pos:[0,0],size:32,octaves:2,persistence:0.5,lacunarity:2.0}
data modify storage bs.random:fractal_noise in.seed set from storage terrain: seed
execute store result storage bs.random:fractal_noise in.pos[0] int 1 run compute default integer bs.generation:i
execute store result storage bs.random:fractal_noise in.pos[1] int 1 run compute default integer bs.generation:j
function #bs.random:fractal_noise/2d
execute store result storage terrain: height int 1 run data get storage bs.random:fractal_noise out 5
execute positioned ~ ~6 ~ run function terrain:fill with storage terrain:
```

> The noise goes from -1 to 1, so `height` is between -5 and 4. The column is filled from 6 blocks higher, to keep its top above where the terrain starts.

The `fill` function places a column of stone up to that height, with grass on top:

`@function terrain:fill`
```mcfunction
$fill ~ ~-6 ~ ~ ~$(height) ~ minecraft:stone
$setblock ~ ~$(height) ~ minecraft:grass_block
```

The `heightmap` function picks a seed at random, so that each terrain is different, then runs `column` over the region:

`@function terrain:heightmap`
```mcfunction
execute store result storage terrain: seed int 1 run random value 0..1000000
function #bs.generation:on_rectangle/xz.in {run:"function terrain:column",size:[32,32],with:{}}
```

> Every position of a terrain must use the same seed, so the seed is picked once, here, and `column` copies it. For the same terrain every time, set `seed` to a number of your choice.

Run it once, at the corner where the terrain starts:

```mcfunction
function terrain:heightmap
```

---

## Overhangs

A heightmap has one height for each column, so it can't make a cliff that leans over or an arch. For these, give each block a 3D noise value and decide block by block, as the game does.

The 3D noise alone gives floating shapes with no ground. To get a terrain, lower the value as the height goes up: low blocks are always solid, high blocks never are, and in between the noise decides.

*Example: shape a terrain of 48 by 24 by 48 blocks, with overhangs and grass on top*

The `block` function reads the noise of its position, lowers it by its height, and places a block when the result is high enough. Otherwise the position stays empty, and the stone right under it, if any, becomes grass:

`@function terrain:block`
```mcfunction
data modify storage bs.random:fractal_noise in set value {pos:[0,0,0],size:32,octaves:2,persistence:0.5,lacunarity:2.0}
data modify storage bs.random:fractal_noise in.seed set from storage terrain: seed
execute store result storage bs.random:fractal_noise in.pos[0] int 1 run compute default integer bs.generation:i
execute store result storage bs.random:fractal_noise in.pos[1] int 1 run compute default integer bs.generation:j
execute store result storage bs.random:fractal_noise in.pos[2] int 1 run compute default integer bs.generation:k
function #bs.random:fractal_noise/3d
execute store result score #density terrain run data get storage bs.random:fractal_noise out 10
execute store result score #height terrain run compute default integer bs.generation:j
scoreboard players operation #density terrain -= #height terrain
execute if score #density terrain matches -10.. run return run setblock ~ ~ ~ minecraft:stone
execute if block ~ ~-1 ~ minecraft:stone run setblock ~ ~-1 ~ minecraft:grass_block
```

> The generation goes along x, then up, then along z: when it reaches a position, the block under it is already decided.

The `overhangs` function picks a seed at random, then runs `block` over the region, where `j` is the height:

`@function terrain:overhangs`
```mcfunction
execute store result storage terrain: seed int 1 run random value 0..1000000
function #bs.generation:on_cuboid/xyz.in {run:"function terrain:block",size:[48,24,48],with:{}}
```

The scores need an objective, created when the pack loads:

`@function terrain:load`
```mcfunction
scoreboard objectives add terrain dummy
```

`@function_tag minecraft:load`
```json
{
  "values": [
    "terrain:load"
  ]
}
```

Run it once, at the bottom corner where the terrain starts. It has many more blocks than a heightmap, so it takes a few seconds:

```mcfunction
function terrain:overhangs
```

Overhangs appear where the noise changes faster than the height lowers it. For more of them, use a smaller `size` or multiply the noise by more than 8. For a flatter terrain, do the opposite.

---

## Smoother terrain

Simplex noise is a single layer of noise: it gives smooth hills with no details, and costs less. It works the same way in both terrains, with the `bs.random:simplex_noise` storage, which only takes `pos`, `size` and `seed`, and `#bs.random:simplex_noise/2d` or `#bs.random:simplex_noise/3d`.

---

```{include} ../_templates/comments.md
```
