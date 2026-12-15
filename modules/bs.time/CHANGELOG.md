# ⌚ Time

## Unreleased

- ⚠️ `#bs.time:get` writes the time to the storage `bs.time:get out` as `{hours:<int>,minutes:<int>,seconds:<int>}`, instead of the `$time.hours`, `$time.minutes` and `$time.seconds` scores of `bs.out` ([#627](https://github.com/mcbookshelf/bookshelf/pull/627))
- ✨ `#bs.time:get` fails when the time can't be read yet, such as in the tick the module loads ([#627](https://github.com/mcbookshelf/bookshelf/pull/627))

## `v4.3.0`

- 🐛 Fixed `#bs.time:get` reading the time in the dimension it runs in instead of the overworld ([#613](https://github.com/mcbookshelf/bookshelf/issues/613))

## `v3.0.0`

- 🐛 Fixed `#bs.time:get` for the 1.21.5 version of Minecraft ([#379](https://github.com/mcbookshelf/bookshelf/issues/379))

## `v1.0.0`

- ⚙️ Load error `TooLazyException`: our devs are too busy coding the future to dig up the past...
