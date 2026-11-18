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

```{admonition} Supported dimensions
:class: warning

These functions support only 1D, 2D, and 3D splines, and every point must have the same number of coordinates as the first. If you need to handle more dimensions, you can run multiple 1D splines for each axis or component.
```

```{admonition} Precision
:class: note

The points are computed with 32-bit floats, and the results are lists of floats. They are precise to a thousandth of a block within 8192 blocks of the origin, to a few thousandths at 30000, and to a pixel, 1/16 of a block, around 1000000.
```

```{admonition} Any number of points
:class: tip

All spline functions in this module accept a variable number of points. You are not restricted to using just four or any fixed count. Splines are built by combining multiple curve segments, so you can define as many points as needed.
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

```{tip}
A provider computes one coordinate of one segment, from its own storage. It is the fastest way to get a point when you only need one segment, or one coordinate. For a spline of several segments, use the functions above: they write to the same storage, so set it again after calling them.
```

---

### Segment

:::::{tab-set}
::::{tab-item} Bézier

```{feature} context_float_provider bs.spline:bezier/x
```

```{feature} context_float_provider bs.spline:bezier/y
```

```{feature} context_float_provider bs.spline:bezier/z
```

*Example: get the height in the middle of a segment, without calling a function*

```mcfunction
# Once
data modify storage bs.spline:bezier in set value {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data modify storage my_pack:path height set compute default float bs.spline:bezier/y
```

::::
::::{tab-item} B-Spline

```{feature} context_float_provider bs.spline:bspline/x
```

```{feature} context_float_provider bs.spline:bspline/y
```

```{feature} context_float_provider bs.spline:bspline/z
```

*Example: get the height in the middle of a segment, without calling a function*

```mcfunction
# Once
data modify storage bs.spline:bspline in set value {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data modify storage my_pack:path height set compute default float bs.spline:bspline/y
```

::::
::::{tab-item} Catmull-Rom

```{feature} context_float_provider bs.spline:catmull_rom/x
```

```{feature} context_float_provider bs.spline:catmull_rom/y
```

```{feature} context_float_provider bs.spline:catmull_rom/z
```

*Example: get the height in the middle of a segment, without calling a function*

```mcfunction
# Once
data modify storage bs.spline:catmull_rom in set value {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data modify storage my_pack:path height set compute default float bs.spline:catmull_rom/y
```

::::
::::{tab-item} Hermite

```{feature} context_float_provider bs.spline:hermite/x
```

```{feature} context_float_provider bs.spline:hermite/y
```

```{feature} context_float_provider bs.spline:hermite/z
```

*Example: get the height in the middle of a segment, without calling a function*

```mcfunction
# Once
data modify storage bs.spline:hermite in set value {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}
data modify storage my_pack:path height set compute default float bs.spline:hermite/y
```

::::
::::{tab-item} Linear

```{feature} context_float_provider bs.spline:linear/x
```

```{feature} context_float_provider bs.spline:linear/y
```

```{feature} context_float_provider bs.spline:linear/z
```

*Example: get the height in the middle of a segment, without calling a function*

```mcfunction
# Once
data modify storage bs.spline:linear in set value {points:[[0,0],[4,2]],time:0.5}
data modify storage my_pack:path height set compute default float bs.spline:linear/y
```

::::
:::::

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
