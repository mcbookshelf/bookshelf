# ➡️ Vector

## Unreleased

- ⚠️ Every feature is now a float provider, with one provider per component when the result is a vector, such as `bs.vector:cross_product/x`, `/y` and `/z` ([#628](https://github.com/mcbookshelf/bookshelf/pull/628))
- ⚠️ Vectors are lists of numbers in storage instead of scores, such as `{vector:[x,y,z]}` in `bs.vector:length in`, and the scale goes to `compute` instead of a `scaling` argument ([#628](https://github.com/mcbookshelf/bookshelf/pull/628))
- ⚠️ `#bs.vector:basis_rot_3d` is now `bs.vector:world_to_local/<x|y|z>`, with the rotation in `rotation:[h,v]` ([#628](https://github.com/mcbookshelf/bookshelf/pull/628))
- ⚠️ Removed `length_squared`, `normalize_max_component` and the `vec_from_*` and `*_from_vec` helpers ([#628](https://github.com/mcbookshelf/bookshelf/pull/628))
- ✨ Added `bs.vector:local_to_world/<x|y|z>`, the inverse of `world_to_local` ([#628](https://github.com/mcbookshelf/bookshelf/pull/628))

## `v2.1.0`

- 🐛 Fixed the missing help function tag ([#211](https://github.com/mcbookshelf/bookshelf/pull/211))

## `v2.0.0`

- ⚠️ Inputs and outputs were reworked to follow new conventions

## `v1.0.0`

- ⚙️ Load error `TooLazyException`: our devs are too busy coding the future to dig up the past...
