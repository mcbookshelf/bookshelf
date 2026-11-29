# 🔘 Button

Make a button that lights up when a player looks at it, and runs a command when the player clicks it, with [bs.interaction](../modules/interaction.md).

The button is a block display, which shows a small redstone lamp, with an interaction entity riding it, which detects the player.

---

## Create the button

The `create` function summons both entities, then gives the interaction its three events:

`@function button:create`
```mcfunction
summon minecraft:block_display ~ ~ ~ {Tags:["button"],block_state:{id:"minecraft:redstone_lamp"},transformation:{translation:[-0.25f,0f,-0.25f],scale:[0.5f,0.5f,0.5f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]},Passengers:[{id:"minecraft:interaction",Tags:["button"],width:0.5f,height:0.5f}]}
execute as @n[type=minecraft:interaction,tag=button] run function #bs.interaction:on_hover_enter.in {run:"execute on vehicle run data modify entity @s block_state set value {id:'minecraft:redstone_lamp',properties:{lit:'true'}}",executor:"target",with:{}}
execute as @n[type=minecraft:interaction,tag=button] run function #bs.interaction:on_hover_leave.in {run:"execute unless entity @s[tag=bs.interaction.hovered] on vehicle run data modify entity @s block_state set value {id:'minecraft:redstone_lamp'}",executor:"target",with:{}}
execute as @n[type=minecraft:interaction,tag=button] run function #bs.interaction:on_right_click.in {run:"function button:press",executor:"source",with:{}}
```

> The two hover events run as the interaction, the `"target"`, and reach the display with `on vehicle`: they set the `lit` property of the lamp it shows. The click event runs as the player, the `"source"`.
>
> The block state is written with single quotes, since the command is itself between double quotes.

The lamp turns off only when no one looks at the button any more: an interaction has the `bs.interaction.hovered` tag while at least one player looks at it.

---

## Press the button

The `press` function runs as the player who clicks. Here it plays a sound and gives the player speed:

`@function button:press`
```mcfunction
playsound minecraft:block.stone_button.click_on block @s
effect give @s minecraft:speed 10 1
```

Replace these commands with what the button does.

---

## Try it

Create a button 2 blocks in front of you, at the height of your eyes:

```mcfunction
execute rotated ~ 0 positioned ^ ^1.3 ^2 run function button:create
```

Look at it to light it up, and right click it to press it.

To remove a button, kill both entities:

```mcfunction
kill @e[tag=button,distance=..2]
```

---

```{include} ../_templates/comments.md
```
