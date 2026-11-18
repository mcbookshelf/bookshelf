# 🧣 Spline

## Unreleased

- ⚠️ Inputs and outputs were completely reworked to follow new conventions
- ⚠️ Renamed the functions to group them by operation: `#bs.spline:evaluate_bezier` is now `#bs.spline:evaluate/bezier`, and the same goes for `sample_<type>`
- ⚠️ The functions of an operation share one storage, `bs.spline:evaluate` or `bs.spline:sample`, with the arguments in `in` and the result in `out`
- ⚠️ Removed the `stream_<type>` functions: call `evaluate/<type>` each tick instead, or use `bs.animation` to move entities along a curve
- ⚠️ Points are lists of floats instead of doubles
- ✨ The functions take their arguments as a macro too, with their `.in` tag: `function #bs.spline:evaluate/bezier.in {points:[[0,0],[1,2],[2,-1],[3,1]],time:0.5}`
- ✨ Added the `bs.spline:<type>/<x|y|z>` float providers, to get one coordinate of a point on one segment without calling a function
- ✨ Control points can be any distance apart: the curves no longer overflow beyond about 2000 blocks between two points
- ⚡ Points are computed with number providers, in floats: `evaluate` is about twice as fast
- 🐛 `evaluate/bspline` and `evaluate/catmull_rom` give the end of the spline when `time` is the number of segments

## `v4.0.1`

- 🐛 Fixed the output of the 2D and 3D stream functions ([#546](https://github.com/mcbookshelf/bookshelf/pull/546))

## `v3.1.0`

- ✨ Added linear splines ([#417](https://github.com/mcbookshelf/bookshelf/issues/417))

## `v3.0.1`

- 🐛 Hermite tangents are in absolute coordinates instead of relative ones ([#412](https://github.com/mcbookshelf/bookshelf/issues/412))

## `v3.0.0`

- 🎉 Added the module ([#241](https://github.com/mcbookshelf/bookshelf/issues/241))
