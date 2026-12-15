# ➡️ Vector

**`#bs.vector:help`**

Vector math for datapacks, including rotations and coordinate conversions.

```{image} /_imgs/modules/vector-light.png
:width: 100%
:class: only-light
```

```{image} /_imgs/modules/vector-dark.png
:width: 100%
:class: only-dark
```

```{pull-quote}
"With vectors, physics has found a magnificent language."

-- Richard Feynman
```

---

## Number providers

The following float providers are available in this module.

---

### Absolute max

```{feature} bs.vector:abs_max
```

*Example: get the component of (1, -3, 2) furthest from 0*

```mcfunction
# Once
data modify storage bs.vector:abs_max in set value {vector:[1,-3,2]}
compute default float bs.vector:abs_max
```

---

### Absolute min

```{feature} bs.vector:abs_min
```

*Example: get the component of (1, -3, 2) closest to 0*

```mcfunction
# Once
data modify storage bs.vector:abs_min in set value {vector:[1,-3,2]}
compute default float bs.vector:abs_min
```

---

### Cartesian to spherical

:::::{tab-set}
::::{tab-item} H

```{feature} bs.vector:cartesian_to_spherical/h
```

::::
::::{tab-item} V

```{feature} bs.vector:cartesian_to_spherical/v
```

::::
::::{tab-item} R

```{feature} bs.vector:cartesian_to_spherical/r
```

::::
:::::

*Example: get the rotation that looks along the vector (1, 2, 3)*

```mcfunction
# Once
data modify storage bs.vector:cartesian_to_spherical in set value {vector:[1,2,3]}
compute default float bs.vector:cartesian_to_spherical/h
compute default float bs.vector:cartesian_to_spherical/v
```

---

### Cross product

:::::{tab-set}
::::{tab-item} X

```{feature} bs.vector:cross_product/x
```

::::
::::{tab-item} Y

```{feature} bs.vector:cross_product/y
```

::::
::::{tab-item} Z

```{feature} bs.vector:cross_product/z
```

::::
:::::

*Example: compute $a \times b$ with $a=(1,2,3)$ and $b=(4,5,6)$*

```mcfunction
# Once
data modify storage bs.vector:cross_product in set value {a:[1,2,3],b:[4,5,6]}
compute default float bs.vector:cross_product/x
compute default float bs.vector:cross_product/y
compute default float bs.vector:cross_product/z
```

---

### Dot product

```{feature} bs.vector:dot_product
```

*Example: compute $a \cdot b$ with $a=(1,2,3)$ and $b=(4,5,6)$*

```mcfunction
# Once
data modify storage bs.vector:dot_product in set value {a:[1,2,3],b:[4,5,6]}
compute default float bs.vector:dot_product
```

---

### Length

```{feature} bs.vector:length
```

*Example: get the speed of the nearest arrow, in blocks per tick*

```mcfunction
# Once
data modify storage bs.vector:length in.vector set from entity @n[type=minecraft:arrow] Motion
compute default float bs.vector:length
```

---

### Local to world

:::::{tab-set}
::::{tab-item} X

```{feature} bs.vector:local_to_world/x
```

::::
::::{tab-item} Y

```{feature} bs.vector:local_to_world/y
```

::::
::::{tab-item} Z

```{feature} bs.vector:local_to_world/z
```

::::
:::::

*Example: get the vector that points 1 block in front of you and 0.5 block above your line of sight, along the world axes*

```mcfunction
# Once
data modify storage bs.vector:local_to_world in set value {vector:[0,0.5,1]}
data modify storage bs.vector:local_to_world in.rotation set from entity @s Rotation
compute default float bs.vector:local_to_world/x
compute default float bs.vector:local_to_world/y
compute default float bs.vector:local_to_world/z
```

---

### Normalize

:::::{tab-set}
::::{tab-item} X

```{feature} bs.vector:normalize/x
```

::::
::::{tab-item} Y

```{feature} bs.vector:normalize/y
```

::::
::::{tab-item} Z

```{feature} bs.vector:normalize/z
```

::::
:::::

*Example: get the direction of the vector (1, 2, 3) as a vector of length 1*

```mcfunction
# Once
data modify storage bs.vector:normalize in set value {vector:[1,2,3]}
compute default float bs.vector:normalize/x
compute default float bs.vector:normalize/y
compute default float bs.vector:normalize/z
```

---

### Spherical to cartesian

:::::{tab-set}
::::{tab-item} X

```{feature} bs.vector:spherical_to_cartesian/x
```

::::
::::{tab-item} Y

```{feature} bs.vector:spherical_to_cartesian/y
```

::::
::::{tab-item} Z

```{feature} bs.vector:spherical_to_cartesian/z
```

::::
:::::

*Example: get the vector of length 2 that points along the rotation (45°, 30°)*

```mcfunction
# Once
data modify storage bs.vector:spherical_to_cartesian in set value {vector:[45,30,2]}
compute default float bs.vector:spherical_to_cartesian/x
compute default float bs.vector:spherical_to_cartesian/y
compute default float bs.vector:spherical_to_cartesian/z
```

---

### World to local

:::::{tab-set}
::::{tab-item} X

```{feature} bs.vector:world_to_local/x
```

::::
::::{tab-item} Y

```{feature} bs.vector:world_to_local/y
```

::::
::::{tab-item} Z

```{feature} bs.vector:world_to_local/z
```

::::
:::::

*Example: a block is at `~2 ~5 ~10` from you, get where it is as `^? ^? ^?`*

```mcfunction
# Once
data modify storage bs.vector:world_to_local in set value {vector:[2,5,10]}
data modify storage bs.vector:world_to_local in.rotation set from entity @s Rotation
compute default float bs.vector:world_to_local/x
compute default float bs.vector:world_to_local/y
compute default float bs.vector:world_to_local/z
```

---

```{include} ../_templates/comments.md
```
