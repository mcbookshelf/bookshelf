# 🏷️ ID

## Unreleased

- ⚠️ Inputs and outputs were completely reworked to follow new conventions ([#618](https://github.com/mcbookshelf/bookshelf/pull/618))
- ⚠️ Renamed `#bs.id:give_suid` to `#bs.id:give_id`, and the predicates `bs.id:has_suid`, `bs.id:suid_equal` and `bs.id:suid_match` to `bs.id:has_id`, `bs.id:id_equal` and `bs.id:id_match` ([#618](https://github.com/mcbookshelf/bookshelf/pull/618))
- ⚠️ The predicates read their input from their storage instead of the `bs.in` scores: `{id:<int>}` for `bs.id:id_equal` and `{min:<int>,max:<int>}` for `bs.id:id_match` ([#618](https://github.com/mcbookshelf/bookshelf/pull/618))
- ⚠️ Removed the chain unique IDs: `#bs.id:give_cuid`, `#bs.id:update_cuids`, the `bs.cid` objective and their predicates ([#618](https://github.com/mcbookshelf/bookshelf/pull/618))
- ⚠️ Removed `bs.id:suid_lower` and `bs.id:suid_upper`: use `bs.id:id_match` with `-2147483648` or `2147483647` as the open bound ([#618](https://github.com/mcbookshelf/bookshelf/pull/618))
- ⚠️ The module no longer creates the `bs.in` objective ([#618](https://github.com/mcbookshelf/bookshelf/pull/618))
- ✨ Added `#bs.id:get_uuid` to get the UUID of an entity or a player as a hyphenated string ([#618](https://github.com/mcbookshelf/bookshelf/pull/618))
- ✨ `#bs.id:give_id` returns the ID it gives, and fails without an entity ([#618](https://github.com/mcbookshelf/bookshelf/pull/618))

## `v2.1.1`

- 🐛 Fixed load function ([#236](https://github.com/mcbookshelf/bookshelf/issues/236))

## `v1.0.0`

- ⚙️ Load error `TooLazyException`: our devs are too busy coding the future to dig up the past...
