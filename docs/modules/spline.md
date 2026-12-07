# 🧣 Spline

**`#bs.spline:help`**

Create smooth curves from control points, with Bézier, B-spline, Catmull-Rom, Hermite and linear interpolation.

```{image} /_imgs/modules/spline.png
:align: center
:class: dark_light p-2
```

```{pull-quote}
"Do not go where the path may lead, go instead where there is no path and leave a trail."

-- Ralph Waldo Emerson
```

```{admonition} Points
:class: note

- A spline joins as many segments as you need. It takes at least 2 points for a linear spline and 4 for the others: missing points count as 0, and give a wrong result instead of an error.
- Points have 1, 2 or 3 coordinates, all as many as the first point. For more dimensions, run one spline per extra coordinate.
- Points are computed with 32-bit floats, which lose precision as numbers grow. Keep coordinates small, for example relative to the start of the spline.
```

---

## Functions

The following functions are available in this module.

---

### Evaluate

:::::{tab-set}
::::{tab-item} Bézier

```{feature} bs.spline:evaluate/bezier
```

*Example: get the point in the middle of a Bézier curve in 2D ([visualize the curve](#about-splines))*

```mcfunction
# Once
function #bs.spline:evaluate/bezier.in {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data get storage bs.spline:evaluate out
```

::::
::::{tab-item} B-Spline

```{feature} bs.spline:evaluate/bspline
```

*Example: get the point in the middle of a B-Spline curve in 2D ([visualize the curve](#about-splines))*

```mcfunction
# Once
function #bs.spline:evaluate/bspline.in {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data get storage bs.spline:evaluate out
```

::::
::::{tab-item} Catmull-Rom

```{feature} bs.spline:evaluate/catmull_rom
```

*Example: get the point in the middle of a Catmull-Rom curve in 2D ([visualize the curve](#about-splines))*

```mcfunction
# Once
function #bs.spline:evaluate/catmull_rom.in {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data get storage bs.spline:evaluate out
```

::::
::::{tab-item} Hermite

```{feature} bs.spline:evaluate/hermite
```

*Example: get the point in the middle of a Hermite curve in 2D ([visualize the curve](#about-splines))*

```mcfunction
# Once
function #bs.spline:evaluate/hermite.in {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data get storage bs.spline:evaluate out
```

::::
::::{tab-item} Linear

```{feature} bs.spline:evaluate/linear
```

*Example: get the middle of the first segment of a polyline in 2D*

```mcfunction
# Once
function #bs.spline:evaluate/linear.in {points:[[0,0],[4,2],[6,5]],time:0.5}
data get storage bs.spline:evaluate out
```

::::
:::::

---

### Sample

:::::{tab-set}
::::{tab-item} Bézier

```{feature} bs.spline:sample/bezier
```

*Example: get evenly spaced points along a Bézier curve in 2D ([visualize the curve](#about-splines))*

```mcfunction
# Once
function #bs.spline:sample/bezier.in {points:[[0,0],[1,2],[2,-1],[3,1]],step:0.1}
data get storage bs.spline:sample out
```

::::
::::{tab-item} B-Spline

```{feature} bs.spline:sample/bspline
```

*Example: get evenly spaced points along a B-Spline curve in 2D ([visualize the curve](#about-splines))*

```mcfunction
# Once
function #bs.spline:sample/bspline.in {points:[[0,0],[1,2],[2,-1],[3,1]],step:0.1}
data get storage bs.spline:sample out
```

::::
::::{tab-item} Catmull-Rom

```{feature} bs.spline:sample/catmull_rom
```

*Example: get evenly spaced points along a Catmull-Rom curve in 2D ([visualize the curve](#about-splines))*

```mcfunction
# Once
function #bs.spline:sample/catmull_rom.in {points:[[0,0],[1,2],[2,-1],[3,1]],step:0.1}
data get storage bs.spline:sample out
```

::::
::::{tab-item} Hermite

```{feature} bs.spline:sample/hermite
```

*Example: get evenly spaced points along a Hermite curve in 2D ([visualize the curve](#about-splines))*

```mcfunction
# Once
function #bs.spline:sample/hermite.in {points:[[0,0],[1,2],[2,-1],[3,1]],step:0.1}
data get storage bs.spline:sample out
```

::::
::::{tab-item} Linear

```{feature} bs.spline:sample/linear
```

*Example: get evenly spaced points along a polyline in 2D*

```mcfunction
# Once
function #bs.spline:sample/linear.in {points:[[0,0],[4,2],[6,5]],step:0.25}
data get storage bs.spline:sample out
```

::::
:::::

---

## Number providers

The following number providers are available in this module.

---

### Bézier

:::::{tab-set}
::::{tab-item} X

```{feature} context_float_provider bs.spline:bezier/x
```

::::
::::{tab-item} Y

```{feature} context_float_provider bs.spline:bezier/y
```

::::
::::{tab-item} Z

```{feature} context_float_provider bs.spline:bezier/z
```

::::
:::::

*Example: get the height in the middle of a segment, without calling a function*

```mcfunction
# Once
data modify storage bs.spline:bezier in set value {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data modify storage my_pack:path height set compute default float bs.spline:bezier/y
```

---

### B-Spline

:::::{tab-set}
::::{tab-item} X

```{feature} context_float_provider bs.spline:bspline/x
```

::::
::::{tab-item} Y

```{feature} context_float_provider bs.spline:bspline/y
```

::::
::::{tab-item} Z

```{feature} context_float_provider bs.spline:bspline/z
```

::::
:::::

*Example: get the height in the middle of a segment, without calling a function*

```mcfunction
# Once
data modify storage bs.spline:bspline in set value {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data modify storage my_pack:path height set compute default float bs.spline:bspline/y
```

---

### Catmull-Rom

:::::{tab-set}
::::{tab-item} X

```{feature} context_float_provider bs.spline:catmull_rom/x
```

::::
::::{tab-item} Y

```{feature} context_float_provider bs.spline:catmull_rom/y
```

::::
::::{tab-item} Z

```{feature} context_float_provider bs.spline:catmull_rom/z
```

::::
:::::

*Example: get the height in the middle of a segment, without calling a function*

```mcfunction
# Once
data modify storage bs.spline:catmull_rom in set value {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data modify storage my_pack:path height set compute default float bs.spline:catmull_rom/y
```

---

### Hermite

:::::{tab-set}
::::{tab-item} X

```{feature} context_float_provider bs.spline:hermite/x
```

::::
::::{tab-item} Y

```{feature} context_float_provider bs.spline:hermite/y
```

::::
::::{tab-item} Z

```{feature} context_float_provider bs.spline:hermite/z
```

::::
:::::

*Example: get the height in the middle of a segment, without calling a function*

```mcfunction
# Once
data modify storage bs.spline:hermite in set value {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data modify storage my_pack:path height set compute default float bs.spline:hermite/y
```

---

### Linear

:::::{tab-set}
::::{tab-item} X

```{feature} context_float_provider bs.spline:linear/x
```

::::
::::{tab-item} Y

```{feature} context_float_provider bs.spline:linear/y
```

::::
::::{tab-item} Z

```{feature} context_float_provider bs.spline:linear/z
```

::::
:::::

*Example: get the height in the middle of a segment, without calling a function*

```mcfunction
# Once
data modify storage bs.spline:linear in set value {points:[[0,0],[4,2]],time:0.5}
data modify storage my_pack:path height set compute default float bs.spline:linear/y
```

---

(about-splines)=
## About splines

Discover how these curves behave through these visual examples. For more in-depth insights into splines, watch [this video](https://www.youtube.com/watch?v=jvPPXbo87ds).

---

::::{grid} 1 2 2 2
:::{grid-item-card} Bézier
:margin: 0 3 0 0
:text-align: center

![](/_imgs/modules/spline/bezier.gif)

:::

:::{grid-item-card} B-Spline
:margin: 0 3 0 0
:text-align: center

![](/_imgs/modules/spline/bspline.gif)
:::

:::{grid-item-card} Catmull-Rom
:margin: 0 3 0 0
:text-align: center

![](/_imgs/modules/spline/catmull_rom.gif)
:::

:::{grid-item-card} Hermite
:margin: 0 3 0 0
:text-align: center

![](/_imgs/modules/spline/hermite.gif)
:::
::::

---

```{include} ../_templates/comments.md
```
