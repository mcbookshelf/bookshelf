# 🧭 Position

## Unreleased

- ⚠️ Functions are grouped by what they read or write: `#bs.position:add_pos` is now `#bs.position:add_pos/xyz`, `#bs.position:add_rot` is `#bs.position:add_rot/hv`, `#bs.position:add_pos_x` is `#bs.position:add_pos/x`, `#bs.position:add_rot_h` is `#bs.position:add_rot/h`, and so on for every `add_*`, `get_*` and `set_*` function of a position or a rotation ([#603](https://github.com/mcbookshelf/bookshelf/pull/603))
- ⚠️ The `_ata` suffix is gone: `#bs.position:get_distance_ata` and `#bs.position:get_relative_ata` are now `#bs.position:get_distance` and `#bs.position:get_relative` ([#603](https://github.com/mcbookshelf/bookshelf/pull/603))
- ⚠️ Removed `#bs.position:get_distance_squared_ata`: it is no longer faster than the distance, use `#bs.position:get_distance` ([#603](https://github.com/mcbookshelf/bookshelf/pull/603))
- ⚠️ `#bs.position:get_relative_from_dir` is now `#bs.position:get_direction` ([#603](https://github.com/mcbookshelf/bookshelf/pull/603))
- ⚠️ `#bs.position:canonical_to_local` and `#bs.position:local_to_canonical` are now `#bs.position:convert/canonical_to_local` and `#bs.position:convert/local_to_canonical` ([#603](https://github.com/mcbookshelf/bookshelf/pull/603))
- ⚠️ `scale` is read from the storage of the group or of the function, such as `bs.position:get_pos in` or `bs.position:get_distance in`. To pass it as a macro, call the `.in` tag: `function #bs.position:get_pos/xyz.in {scale:1000}` ([#603](https://github.com/mcbookshelf/bookshelf/pull/603))
- ⚠️ `#bs.position:get_distance` only returns the distance: the `$position.get_distance_ata bs.out` score is gone ([#603](https://github.com/mcbookshelf/bookshelf/pull/603))
- 🐛 `#bs.position:set_pos/xyz` keeps the rotation of the entity, `#bs.position:set_rot/h` and `#bs.position:set_rot/v` keep its other angle, and every `set` function keeps the entity in its dimension, instead of taking those of the execution ([#603](https://github.com/mcbookshelf/bookshelf/pull/603))

## `v3.1.0`

- 🐛 Replaced `/rotate` with `/tp` to fix jitter and momentum issues ([#455](https://github.com/mcbookshelf/bookshelf/issues/455))

## `v2.1.0`

- 📝 Updated the documentation of `#bs.position:<add|get|set>_pos_and_rot` ([#208](https://github.com/mcbookshelf/bookshelf/issues/208))

## `v2.0.0`

- ⚠️ The location and orientation modules were merged into this one
- ⚠️ Inputs and outputs were reworked to follow new conventions

## `v1.0.0`

- ⚙️ Load error `TooLazyException`: our devs are too busy coding the future to dig up the past...
