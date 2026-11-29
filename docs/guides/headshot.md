# 💥 Headshot

Tell a hit to the head from a hit to the body, with [bs.raycast](../modules/raycast.md) and [bs.hitbox](../modules/hitbox.md).

The game gives each entity one hitbox. Here a zombie gets two boxes, one for the body and one for the head, and a ray tells which one it hits.

---

## Split the hitbox

The `boxes` function is an [entity provider](../modules/hitbox.md#entity-providers): the ray runs it as each entity, and it gives the boxes of that entity. It gives a zombie two boxes, each with a number of its own at the end, its flag: `1` for the body, `2` for the head:

`@function headshot:boxes`
```mcfunction
execute unless entity @s[type=minecraft:zombie] run return 0
data modify storage bs.hitbox:get_entity out set value [[-0.3f,0f,-0.3f,0.3f,1.45f,0.3f,1f],[-0.3f,1.45f,-0.3f,0.3f,1.95f,0.3f,2f]]
return 1
```

> Each box is `[x1,y1,z1,x2,y2,z2,flag]`, measured from the feet of the entity. An adult zombie is 0.6 blocks wide and 1.95 blocks high: its head is the top half block.

For another mob, return other boxes for its type.

---

## Shoot

The `shoot` function runs as a player, at the player. It casts a ray from the eyes, which stops at the first block or zombie it meets, 32 blocks away at most. When it meets a zombie, it runs `hit` as that zombie:

`@function headshot:shoot`
```mcfunction
execute anchored eyes positioned ^ ^ ^ run function #bs.raycast:cast.in {with:{blocks:"#bs.hitbox:get_block/collision",entities:"headshot:boxes",max_distance:32,on_entity:"function headshot:hit"}}
```

---

## Tell the head from the body

The `hit` function runs as and at the zombie. The `bs.raycast:flag/2` predicate passes when the box that the ray hits has the flag `2`, which is the head:

`@function headshot:hit`
```mcfunction
execute if predicate bs.raycast:flag/2 run return run function headshot:head
damage @s 5
```

The `head` function deals more damage, and shows particles on the head:

`@function headshot:head`
```mcfunction
particle minecraft:crit ~ ~1.7 ~ 0.2 0.2 0.2 0.5 20
damage @s 20
```

---

## Try it

Summon a zombie 3 blocks in front of you:

```mcfunction
execute rotated ~ 0 run summon minecraft:zombie ^ ^ ^3 {NoAI:true}
```

Then look at its head or at its body, and shoot. The ray goes where you look, so nothing happens when you look elsewhere:

```mcfunction
function headshot:shoot
```

A hit to the body hurts the zombie, and a hit to the head kills it.

To shoot from an item, an advancement or any other trigger, run the function as the player and at the player:

```mcfunction
execute as @p at @s run function headshot:shoot
```

---

```{include} ../_templates/comments.md
```
