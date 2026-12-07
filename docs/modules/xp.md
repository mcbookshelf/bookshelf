# 🏅 XP

**`#bs.xp:help`**

Read and modify player XP levels, and set the progress bar by percentage rather than by points.

```{image} /_imgs/modules/xp.png
:class: dark-light p-2
```

---

## Functions

The following functions are available in this module.

---

### Add levels

````{feature} bs.xp:add_levels
```{admonition} How to Remove?
:class: tip

You can use negative numbers to remove experience from the player.
```
````

*Example: add 42 levels*

```mcfunction
# Once (execute on you)
function #bs.xp:add_levels.in {levels:42}

# See the result
# look at your XP bar in survival mode
```

---

### Add points

````{feature} bs.xp:add_points
```{admonition} How to Remove?
:class: tip

You can use negative numbers to remove experience from the player.
```
````

*Example: add 42 experience points*

```mcfunction
# Once (execute on you)
function #bs.xp:add_points.in {points:42}

# See the result
# look at your XP bar in survival mode
```

---

### Add progress

````{feature} bs.xp:add_progress
```{admonition} How to Remove?
:class: tip

You can use negative numbers to remove experience from the player.
```
````

*Example: add 25% to the fill level of your bar*

```mcfunction
# Once (execute on you)
function #bs.xp:add_progress.in {progress:0.25}

# See the result
# look at your XP bar in survival mode
```

---

### Get required points

```{feature} bs.xp:get_required_points
```

*Example: get the total amount of points required to pass to the next level*

```mcfunction
# Once (execute on you)
function #bs.xp:get_required_points

# See the result (execute on you)
tellraw @a [{"text":"I need a total of "},{"nbt":"out","storage":"bs.xp:get_required_points"},{"text":" points to pass to the next level"}]
```

---

### Get remaining points

```{feature} bs.xp:get_remaining_points
```

*Example: get the amount of points needed to pass to the next level*

```mcfunction
# Once (execute on you)
function #bs.xp:get_remaining_points

# See the result (execute on you)
tellraw @a [{"text":"I need "},{"nbt":"out","storage":"bs.xp:get_remaining_points"},{"text":" points to pass to the next level"}]
```

---

### Get total points

```{feature} bs.xp:get_total_points
```

*Example: get your total amount of points*

```mcfunction
# Once (execute on you)
function #bs.xp:get_total_points

# See the result (execute on you)
tellraw @a [{"text":"I have "},{"nbt":"out","storage":"bs.xp:get_total_points"},{"text":" total points"}]
```

---

### Get progress

```{feature} bs.xp:get_progress
```

*Example: get the fraction of the xp bar that is filled*

```mcfunction
# Once (execute on you)
function #bs.xp:get_progress

# See the result
tellraw @a [{"text":"My experience bar is filled at "},{"nbt":"out","storage":"bs.xp:get_progress"},{"text":" of its length"}]
```

---

### Set levels

```{feature} bs.xp:set_levels
```

*Example: set your level to 42*

```mcfunction
# Once (execute on you)
function #bs.xp:set_levels.in {levels:42}

# See the result
# look at your XP bar in survival mode
```

---

### Set points

```{feature} bs.xp:set_points
```

*Example: set your points to 42*

```mcfunction
# Once (execute on you)
function #bs.xp:set_points.in {points:42}

# See the result
# look at your XP bar in survival mode
```

---

### Set total points

```{feature} bs.xp:set_total_points
```

*Example: set your total XP amount to 42*

```mcfunction
# Once (execute on you)
function #bs.xp:set_total_points.in {points:42}

# See the result
# look at your XP bar in survival mode
```

---

### Set progress

```{feature} bs.xp:set_progress
```

```{tip}
The [cooldown guide](../guides/cooldown.md) uses the bar to show the cooldown of an ability.
```

*Example: set your bar at 50%*

```mcfunction
# Once
function #bs.xp:set_progress.in {progress:0.5}

# See the result
# look at your XP bar in survival mode
```

---

```{include} ../_templates/comments.md
```
