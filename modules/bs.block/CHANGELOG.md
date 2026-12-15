# 🧱 Block

## Unreleased

- ⚠️ Inputs and outputs were completely reworked to follow new conventions. The functions share the current block state, `{id, properties}` as in the `block_state` of a block display, in `bs.block:state value`, instead of the virtual block in `bs:out block` ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))
- ⚠️ Renamed functions: type is now id (`#bs.block:get_id`, `#bs.block:set_id`, `#bs.block:fill_id`, `#bs.block:replace_id`, `#bs.block:map_id`, `#bs.block:mix_id`), `#bs.block:get_block` is now `#bs.block:get_state`, `#bs.block:set_block` is now `#bs.block:set_state`, `#bs.block:fill_block` is now `#bs.block:fill_state`, `#bs.block:lookup_type` is now `#bs.block:from_id`, `#bs.block:lookup_item` is now `#bs.block:from_item` and `#bs.block:emit_block_particle` is now `#bs.block:emit_particle` ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))
- ⚠️ Block states no longer hold NBT: `#bs.block:set_id` and `#bs.block:fill_id` keep the NBT of the blocks they replace ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))
- ⚠️ Removed `#bs.block:keep_properties` and `#bs.block:remove_properties`: properties left out of a state take their default value ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))
- ⚠️ `#bs.block:shift_properties` takes the number of values to shift each property by, such as `{rotation:2}` ([#623](https://github.com/mcbookshelf/bookshelf/issues/623)) ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))
- ⚠️ `#bs.block:map_id` and `#bs.block:mix_id` take the traits to transfer, such as `material` or `color`, instead of a mapping registry. Traits come from the block ids, so new blocks get them without a registry, and custom registries are gone ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))
- ⚠️ `#bs.block:replace_id` keeps every property the new block has, when its value is valid, and gives the others their default value ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))
- ✨ Added `#bs.block:get_item` and `#bs.block:get_string`, and `#bs.block:lookup_<attribute>` to read the item, block argument and attributes of the current block state ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))
- ✨ Every function with arguments can be called with a macro, through its `.in` tag ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))
- ⚡ Faster `#bs.block:get_id` and `#bs.block:get_state` ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))
- 🐛 `#bs.block:is_touching_power`, `#bs.block:is_touching_strong_power` and `#bs.block:is_touching_weak_power` check the 6 neighbors of the position, instead of positions further away ([#594](https://github.com/mcbookshelf/bookshelf/pull/594))

## `v1.0.0`

- ⚙️ Load error `TooLazyException`: our devs are too busy coding the future to dig up the past...
