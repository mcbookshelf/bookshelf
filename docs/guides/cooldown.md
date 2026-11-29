# ⏳ Cooldown

Give an ability a cooldown, and show it on the experience bar, with [bs.schedule](../modules/schedule.md) and [bs.xp](../modules/xp.md).

The experience bar is emptied when the ability is used, then fills up in 5 seconds. The ability can be used again once the bar is full.

```{admonition} The experience of the player is replaced
:class: warning

This guide uses the experience bar as a display. Use it in a map where experience has no other use.
```

---

## Use the ability

The `use` function runs as a player. It does nothing while the cooldown runs, which is while the score of the player is under 100:

`@function cooldown:use`
```mcfunction
execute if score @s cooldown matches ..99 run return fail
say I use my ability!
scoreboard players set @s cooldown -1
return run function cooldown:step
```

Replace the `say` command with what the ability does. The score starts at -1 because `step` adds a point before it shows the score.

---

## Fill the bar

The `step` function adds a point, and shows the score on the bar, as a hundredth of the bar for each point. It then schedules itself for the next tick, until the score is 100:

`@function cooldown:step`
```mcfunction
scoreboard players add @s cooldown 1
execute store result storage bs.xp:set_progress in.progress float 0.01 run scoreboard players get @s cooldown
function #bs.xp:set_progress
execute if score @s cooldown matches 100.. run return 1
return run function #bs.schedule:schedule/replace.in {id:"cooldown:step",run:"function cooldown:step",time:1}
```

> A scheduled command remembers the entity that scheduled it: each player has their own cooldown, and nothing runs for a player whose cooldown is over.

The bar moves every tick, so the cooldown lasts as many ticks as there are points: 100 points last 5 seconds. For another duration, change the `99` and the `100` to the number of ticks, and the `0.01` to 1 divided by that number.

---

## Create the objective

The score needs an objective, created when the pack loads:

`@function cooldown:load`
```mcfunction
scoreboard objectives add cooldown dummy
```

`@function_tag minecraft:load`
```json
{
  "values": [
    "cooldown:load"
  ]
}
```

---

## Try it

Run the function as a player, from an item, an advancement or any other trigger:

```mcfunction
execute as @p run function cooldown:use
```

---

```{include} ../_templates/comments.md
```
