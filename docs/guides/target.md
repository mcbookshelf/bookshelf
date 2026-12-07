# 🎯 Target

Make a display entity that a ray can hit, with [bs.raycast](../modules/raycast.md) and [bs.hitbox](../modules/hitbox.md).

A display entity has no hitbox, so the game can't tell when a player aims at it. Here a block display gets a box of its own, and a ray cast from the eyes of a player finds it.

---

## Summon the target

The `summon` function summons a block display. It has the `bs.hitbox.unbounded` tag, which every entity with no hitbox of its own needs for a ray to find it:

`@function target:summon`
```mcfunction
summon minecraft:block_display ~ ~ ~ {Tags:["target","bs.hitbox.unbounded"],block_state:{id:"minecraft:target"}}
```

---

## Give it a box

The `box` function is an [entity provider](../modules/hitbox.md#entity-providers): the ray runs it as each entity, and it gives the boxes of that entity. A block display is drawn from its corner, so its box goes from `0` to `1` on each axis:

`@function target:box`
```mcfunction
execute unless entity @s[tag=target] run return 0
data modify storage bs.hitbox:get_entity out set value [[0f,0f,0f,1f,1f,1f,1f]]
return 1
```

> Each box is `[x1,y1,z1,x2,y2,z2,flag]`, measured from the position of the entity. For a display with a `scale` or a `translation`, change the box to match.

---

## Shoot

The `shoot` function runs as a player, at the player. It casts a ray from the eyes, which stops at the first block or target it meets, 32 blocks away at most. When it meets a target, it runs `hit` as that target:

`@function target:shoot`
```mcfunction
execute anchored eyes positioned ^ ^ ^ run function #bs.raycast:cast.in {with:{blocks:"#bs.hitbox:get_block/collision",entities:"target:box",selector:"tag=target",max_distance:32,on_entity:"function target:hit"}}
```

The `hit` function runs as and at the target. Here it shows an explosion and removes the target:

`@function target:hit`
```mcfunction
particle minecraft:explosion ~0.5 ~0.5 ~0.5
playsound minecraft:entity.generic.explode block @a ~ ~ ~
kill @s
```

Replace these commands with what a hit does.

---

## Try it

Summon a target 4 blocks in front of you, at the height of your eyes:

```mcfunction
execute rotated ~ 0 positioned ^ ^ ^4 align xyz positioned ~ ~1 ~ run function target:summon
```

Then look at it, and shoot. The ray goes where you look, so nothing happens when you look elsewhere:

```mcfunction
function target:shoot
```

To shoot from an item, an advancement or any other trigger, run the function as the player and at the player:

```mcfunction
execute as @p at @s run function target:shoot
```

---

```{include} ../_templates/comments.md
```
