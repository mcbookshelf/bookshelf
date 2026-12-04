# 🔗 Link

## Unreleased

- ⚠️ Inputs and outputs were completely reworked to follow new conventions ([#619](https://github.com/mcbookshelf/bookshelf/pull/619))
- ⚠️ The link scores hold positions and rotations multiplied by 16384 instead of 1000, for more precision ([#619](https://github.com/mcbookshelf/bookshelf/pull/619))
- ⚠️ Renamed functions: the `_ata` suffix is gone (`#bs.link:create_link`, `#bs.link:mirror_point`), imitate is now follow and reverse is now invert, with the axes after a slash (`#bs.link:imitate_pos` is `#bs.link:follow_pos/xyz`, `#bs.link:reverse_rot_h` is `#bs.link:invert_rot/h`, …), `#bs.link:mirror_x_plane` is now `#bs.link:mirror_plane/x`, `#bs.link:keep_local_pos` is now `#bs.link:follow_local_pos`, and the predicate `bs.link:link_equal` is now `bs.link:linked_to` ([#619](https://github.com/mcbookshelf/bookshelf/pull/619))
- ⚠️ The behaviors are replaced by custom moves: chain `#bs.link:move/init`, parts such as `#bs.link:move/follow_x` or `#bs.link:move/invert_h`, and `#bs.link:move/apply` in a function tag ([#619](https://github.com/mcbookshelf/bookshelf/pull/619))
- ✨ Added `#bs.link:mirror_plane/y` ([#619](https://github.com/mcbookshelf/bookshelf/pull/619))
- 🐛 The moves work at any distance from the origin of the world ([#619](https://github.com/mcbookshelf/bookshelf/pull/619))

## `v2.2.0`

- ✨ Added `#bs.link:remove_link` to remove specific links ([#233](https://github.com/mcbookshelf/bookshelf/issues/233))
- ✨ Added `#bs.link:<as|at>_children` and `#bs.link:<as|at>_parent` to handle parent-child link relationships ([#233](https://github.com/mcbookshelf/bookshelf/issues/233))

## `v2.1.0`

- 🐛 Fixed missing help function tag ([#211](https://github.com/mcbookshelf/bookshelf/pull/211))

## `v1.0.0`

- ⚙️ Load error `TooLazyException`: our devs are too busy coding the future to dig up the past...
