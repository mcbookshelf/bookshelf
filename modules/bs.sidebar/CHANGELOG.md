# 📰 Sidebar

## Unreleased

- ⚠️ Inputs and outputs were completely reworked to follow new conventions ([#617](https://github.com/mcbookshelf/bookshelf/pull/617))
- ⚠️ `#bs.sidebar:create` is renamed `#bs.sidebar:attach` and no longer creates the objective: create it yourself, with its display name, then attach the lines to it ([#617](https://github.com/mcbookshelf/bookshelf/pull/617))
- ⚠️ A line of `#bs.sidebar:attach` is now `{left: <text>, right: <text>}`, each side optional: a list is no longer split into a left and a right side ([#617](https://github.com/mcbookshelf/bookshelf/pull/617))
- 🎉 Added `#bs.sidebar:detach` to remove the lines of a sidebar and stop refreshing it ([#617](https://github.com/mcbookshelf/bookshelf/pull/617))
- 🐛 `#bs.sidebar:attach` fails when a side is not a text component, instead of creating an empty line ([#617](https://github.com/mcbookshelf/bookshelf/pull/617))
- 🐛 Attaching lines again with fewer lines no longer leaves the lines of the previous sidebar ([#617](https://github.com/mcbookshelf/bookshelf/pull/617))

## `v3.0.0`

- ⚡ Optimized the module for the 1.21.5 version of Minecraft ([#367](https://github.com/mcbookshelf/bookshelf/issues/367))
- 🐛 Fixed `#bs.sidebar:create` not functioning correctly ([#301](https://github.com/mcbookshelf/bookshelf/pull/301))

## `v2.0.0`

- 🎉 Added the module
