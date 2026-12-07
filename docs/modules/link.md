# 🔗 Link

**`#bs.link:help`**

Link entities together so their positions and rotations stay synchronized.

```{image} /_imgs/modules/link.png
:align: center
:class: dark_light
```

```{pull-quote}
"Invisible threads are the strongest ties."

-- Friedrich Nietzsche
```

---

## Functions

The following functions are available in this module.

---

### Create link

```{feature} bs.link:create_link
```

*Example: link armor stands to the nearest sheep*

```mcfunction
# Once
execute as @e[type=armor_stand] at @n[type=sheep] run function #bs.link:create_link
```

---

### Follow local position

```{feature} bs.link:follow_local_pos
```

*Example: make armor stands turn around you*

```mcfunction
# Once
execute as @e[type=armor_stand] run function #bs.link:create_link

# In a loop
execute as @e[predicate=bs.link:has_link] run function #bs.link:follow_local_pos
```

```{dropdown} What is a local position?
:color: info
:icon: question

Unlike relative coordinates, local coordinates follow the rotation of the entity. When the parent turns, the child turns around it. In commands, local coordinates use the `^` symbol.
```

---

### Follow position

:::::{tab-set}
::::{tab-item} x,y,z

```{feature} bs.link:follow_pos/xyz
```

::::
::::{tab-item} x

```{feature} bs.link:follow_pos/x
```

::::
::::{tab-item} y

```{feature} bs.link:follow_pos/y
```

::::
::::{tab-item} z

```{feature} bs.link:follow_pos/z
```

::::
:::::

*Example: make armor stands follow your moves*

```mcfunction
# Once
execute as @e[type=armor_stand] run function #bs.link:create_link

# In a loop
execute as @e[predicate=bs.link:has_link] run function #bs.link:follow_pos/xyz
```

---

### Follow rotation

:::::{tab-set}
::::{tab-item} h,v

```{feature} bs.link:follow_rot/hv
```

::::
::::{tab-item} h

```{feature} bs.link:follow_rot/h
```

::::
::::{tab-item} v

```{feature} bs.link:follow_rot/v
```

::::
:::::

*Example: make armor stands turn with you*

```mcfunction
# In a loop
execute as @e[predicate=bs.link:has_link] run function #bs.link:follow_rot/hv
```

---

### Follow position and rotation

```{feature} bs.link:follow_pos_and_rot
```

*Example: make armor stands follow your moves and turns*

```mcfunction
# In a loop
execute as @e[predicate=bs.link:has_link] run function #bs.link:follow_pos_and_rot
```

---

### Invert position

:::::{tab-set}
::::{tab-item} x,y,z

```{feature} bs.link:invert_pos/xyz
```

::::
::::{tab-item} x

```{feature} bs.link:invert_pos/x
```

::::
::::{tab-item} y

```{feature} bs.link:invert_pos/y
```

::::
::::{tab-item} z

```{feature} bs.link:invert_pos/z
```

::::
:::::

*Example: make armor stands do the opposite of your moves*

```mcfunction
# Once
execute as @e[type=armor_stand] run function #bs.link:create_link

# In a loop
execute as @e[predicate=bs.link:has_link] run function #bs.link:invert_pos/xyz
```

```{admonition} Invert updates the link
:class: info

To invert a move, the entity compares the parent with its last position, so each call rewrites the link scores of what it inverts. Don't mix inverted moves with `#bs.link:update_link` or `#bs.link:follow_local_pos` on the same entity.
```

---

### Invert rotation

:::::{tab-set}
::::{tab-item} h,v

```{feature} bs.link:invert_rot/hv
```

::::
::::{tab-item} h

```{feature} bs.link:invert_rot/h
```

::::
::::{tab-item} v

```{feature} bs.link:invert_rot/v
```

::::
:::::

*Example: make armor stands turn the other way*

```mcfunction
# In a loop
execute as @e[predicate=bs.link:has_link] run function #bs.link:invert_rot/hv
```

---

### Invert position and rotation

```{feature} bs.link:invert_pos_and_rot
```

*Example: make armor stands do the opposite of your moves and turns*

```mcfunction
# In a loop
execute as @e[predicate=bs.link:has_link] run function #bs.link:invert_pos_and_rot
```

---

### Mirror plane

:::::{tab-set}
::::{tab-item} x

```{feature} bs.link:mirror_plane/x
```

::::
::::{tab-item} y

```{feature} bs.link:mirror_plane/y
```

::::
::::{tab-item} z

```{feature} bs.link:mirror_plane/z
```

::::
:::::

*Example: make armor stands mirror you across a plane*

```mcfunction
# Once
execute as @e[type=armor_stand] run function #bs.link:create_link

# In a loop
execute as @e[predicate=bs.link:has_link] run function #bs.link:mirror_plane/x
```

---

### Mirror point

```{feature} bs.link:mirror_point
```

*Example: make armor stands mirror you around 0 0 0*

```mcfunction
# Once
execute as @e[type=armor_stand] run function #bs.link:create_link

# In a loop
execute as @e[predicate=bs.link:has_link] positioned 0 0 0 run function #bs.link:mirror_point
```

---

### Remove link

```{feature} bs.link:remove_link
```

*Example: unlink the nearest armor stand*

```mcfunction
# Once
execute as @n[type=armor_stand] run function #bs.link:remove_link
```

---

### Run on children

:::::{tab-set}
::::{tab-item} As

```{feature} bs.link:as_children
```

*Example: make the children of an entity say hello*

```mcfunction
execute as @n[type=sheep] run function #bs.link:as_children.in {run:"say Hello World"}
```

::::
::::{tab-item} At

```{feature} bs.link:at_children
```

*Example: strike lightning at the children of an entity*

```mcfunction
execute as @n[type=sheep] run function #bs.link:at_children.in {run:"summon lightning_bolt"}
```

::::
:::::

---

### Run on parent

:::::{tab-set}
::::{tab-item} As

```{feature} bs.link:as_parent
```

*Example: make the parent of an armor stand say hello*

```mcfunction
execute as @n[type=armor_stand] run function #bs.link:as_parent.in {run:"say Hello World"}
```

::::
::::{tab-item} At

```{feature} bs.link:at_parent
```

*Example: strike lightning at the parent of an armor stand*

```mcfunction
execute as @n[type=armor_stand] run function #bs.link:at_parent.in {run:"summon lightning_bolt"}
```

::::
:::::

---

### Update link

```{feature} bs.link:update_link
```

*Example: keep the position the armor stands were moved to*

```mcfunction
# Once
execute as @e[type=armor_stand,predicate=bs.link:has_link] run function #bs.link:update_link
```

---

## Predicates

The following predicates are available in this module.

---

### Has link

```{feature} bs.link:has_link
```

*Example: say hello if the entity is linked*

```mcfunction
execute if predicate bs.link:has_link run say I have a parent
```

---

### Linked to

```{feature} bs.link:linked_to
```

*Example: find the children of the parent with the id 1*

```mcfunction
data modify storage bs.link:linked_to in set value {id:1}
execute as @e[predicate=bs.link:linked_to] run say I'm a child
```

---

(custom-moves)=
## Custom moves

Each move of this module is a function tag that chains parts. Chain the parts you want in your own function tag to build a custom move, still in a single teleport.

Start the tag with `#bs.link:move/init`, end it with `#bs.link:move/apply`, and put one part for each coordinate or angle the entity must follow or invert between them. A coordinate or angle without a part doesn't change.

```{admonition} Performance
:class: tip

`#bs.link:move/init` reads where the entity and its parent are, once for the whole move. Each part then runs a few commands, and a coordinate or angle without a part costs nothing.
```

*Example: `#bs.link:mirror_plane/x` is this tag*

```json
{
  "values": [
    "#bs.link:move/init",
    "#bs.link:move/invert_x",
    "#bs.link:move/follow_y",
    "#bs.link:move/follow_z",
    "#bs.link:move/invert_h",
    "#bs.link:move/follow_v",
    "#bs.link:move/apply"
  ]
}
```

*Example: a custom move that follows the parent on the ground but goes down when it goes up, in `data/my_pack/tags/function/seesaw.json`*

```json
{
  "values": [
    "#bs.link:move/init",
    "#bs.link:move/follow_x",
    "#bs.link:move/invert_y",
    "#bs.link:move/follow_z",
    "#bs.link:move/apply"
  ]
}
```

```mcfunction
# In a loop
execute as @e[predicate=bs.link:has_link] run function #my_pack:seesaw
```

---

### Apply

```{feature} bs.link:move/apply
```

---

### Follow parts

:::::{tab-set}
::::{tab-item} x

```{feature} bs.link:move/follow_x
```

::::
::::{tab-item} y

```{feature} bs.link:move/follow_y
```

::::
::::{tab-item} z

```{feature} bs.link:move/follow_z
```

::::
::::{tab-item} h

```{feature} bs.link:move/follow_h
```

::::
::::{tab-item} v

```{feature} bs.link:move/follow_v
```

::::
:::::

---

### Init

```{feature} bs.link:move/init
```

---

### Invert parts

:::::{tab-set}
::::{tab-item} x

```{feature} bs.link:move/invert_x
```

::::
::::{tab-item} y

```{feature} bs.link:move/invert_y
```

::::
::::{tab-item} z

```{feature} bs.link:move/invert_z
```

::::
::::{tab-item} h

```{feature} bs.link:move/invert_h
```

::::
::::{tab-item} v

```{feature} bs.link:move/invert_v
```

::::
:::::

---

```{include} ../_templates/comments.md
```
