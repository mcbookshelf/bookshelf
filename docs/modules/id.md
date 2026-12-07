# 🏷️ ID

**`#bs.id:help`**

Give entities unique IDs, and get their UUID.

```{pull-quote}
"We know what we are, but know not what we may be."

-- William Shakespeare
```

---

## Functions

The following functions are available in this module.

---

### Give ID

```{feature} bs.id:give_id
```

*Example: give an ID to each player who doesn't have one*

```mcfunction
execute as @a unless predicate bs.id:has_id run function #bs.id:give_id

# See the result
scoreboard objectives setdisplay sidebar bs.id
```

---

### Get UUID

```{feature} bs.id:get_uuid
```

*Example: keep data for each entity, under their UUID*

```mcfunction
data modify storage ns:store entry set value {coins:10}

# Get the UUID of the current entity
function #bs.id:get_uuid

# Save it: $data modify storage ns:store "$(out)" set from storage ns:store entry
function ns:save with storage bs.id:get_uuid
```

---

## Predicates

The following predicates are available in this module.

---

### Check ID

:::::{tab-set}
::::{tab-item} Has

```{feature} bs.id:has_id
```

*Example: give an ID to each entity that doesn't have one*

```mcfunction
execute as @e[predicate=!bs.id:has_id] run function #bs.id:give_id
```

::::
::::{tab-item} Equal

```{feature} bs.id:id_equal
```

*Example: find the entity whose ID is 1*

```mcfunction
data modify storage bs.id:id_equal in set value {id:1}
execute as @n[predicate=bs.id:id_equal,sort=arbitrary] run say I'm the one
```

::::
::::{tab-item} Match

```{feature} bs.id:id_match
```

*Example: find the entities whose ID is between 2 and 4*

```mcfunction
data modify storage bs.id:id_match in set value {min:2,max:4}
execute as @e[predicate=bs.id:id_match] run say In range
```

*Example: find the entities whose ID is 17 or lower*

```mcfunction
data modify storage bs.id:id_match in set value {min:-2147483648,max:17}
execute as @e[predicate=bs.id:id_match] run say I'm a minor
```

::::
:::::

---

```{include} ../_templates/comments.md
```
