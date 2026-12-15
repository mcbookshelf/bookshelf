# 🔠 String

## Unreleased

- ⚠️ Inputs and outputs were reworked to follow new conventions: each function reads its storage `bs.string:<function>` at `in` and writes `out`, instead of `bs:in string.<function>` and `bs:out string.<function>` ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- ⚠️ `#bs.string:find` fails when the substring is not found, instead of returning -1. It also fails when a string is empty, instead of returning 0 ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- ⚠️ `#bs.string:replace` fails when `old` is empty, instead of logging an error with `bs.log` ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- ⚠️ `#bs.string:find_all` is merged into `#bs.string:find`, which takes its `count`: 1 by default, -1 to find every occurrence. `#bs.string:find` lists the indexes found in `out` and returns the first ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- ⚠️ Renamed inputs: `occurrence` of `#bs.string:find_all`, `maxreplace` of `#bs.string:replace` and `maxsplit` of `#bs.string:split` are now `count`, and `substr` of `#bs.string:replace_range` is now `new`, as in `#bs.string:replace` ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- ♻️ The `count` of `#bs.string:replace` and `#bs.string:split` is optional: leaving it out uses every match ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- ♻️ `#bs.string:replace_range` fails when an index is out of the string, and `#bs.string:parse` fails when the string is not a valid value ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- ♻️ `#bs.string:upper`, `#bs.string:lower` and `#bs.string:reverse` fail past 32,768 characters, and `#bs.string:concat` past 32,768 strings ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- ✨ Every function can be called with a macro, through its `.in` tag ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- 🐛 Every function keeps double quotes and backslashes, which used to break the result of most of them ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- 🐛 `#bs.string:to_string` keeps the suffix of a number, such as `1.5f` ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- 🐛 `#bs.string:concat`, and the functions that build on it, no longer give a wrong string for a list of exactly 65 strings or a string of 65 characters ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- 🐛 `#bs.string:concat` gives an empty string for an empty list, and `#bs.string:upper` and `#bs.string:lower` for an empty string, instead of keeping the previous output ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- 🐛 A `count` of 0 no longer replaces or splits every match ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))
- 🐛 `#bs.string:upper` and `#bs.string:lower` also convert titlecase letters, such as `ǅ` ([#626](https://github.com/mcbookshelf/bookshelf/pull/626))

## `v3.0.1`

- 🐛 Fixed the module tag, set to runtime so that bundles include the module ([#423](https://github.com/mcbookshelf/bookshelf/pull/423))

## `v3.0.0`

- 🎉 Added the module ([#283](https://github.com/mcbookshelf/bookshelf/pull/283))
