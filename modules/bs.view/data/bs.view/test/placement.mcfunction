# ------------------------------------------------------------------------------------------------------------
# Copyright (c) 2026 Gunivers
#
# This file is part of the Bookshelf project (https://github.com/mcbookshelf/bookshelf).
#
# This source code is subject to the terms of the Mozilla Public License, v. 2.0.
# If a copy of the MPL was not distributed with this file, You can obtain one at http://mozilla.org/MPL/2.0/.
#
# Conditions:
# - You may use this file in compliance with the MPL v2.0
# - Any modifications must be documented and disclosed under the same license
#
# For more details, refer to the MPL v2.0.
# ------------------------------------------------------------------------------------------------------------

# @template ward:empty/9x9x9
# @dummy ~4.5 ~ ~4.5
# @cases [ \
  {block:"minecraft:sponge",pos:"~4 ~1 ~6",rot:"0 0",expect:"~4 ~1 ~5"}, \
  {block:"minecraft:sponge",pos:"~4 ~1 ~2",rot:"180 0",expect:"~4 ~1 ~3"}, \
  {block:"minecraft:sponge",pos:"~6 ~1 ~4",rot:"-90 0",expect:"~5 ~1 ~4"}, \
  {block:"minecraft:sponge",pos:"~2 ~1 ~4",rot:"90 0",expect:"~3 ~1 ~4"}, \
  {block:"minecraft:sponge",pos:"~4 ~ ~5",rot:"0 45",expect:"~4 ~1 ~5"}, \
  {block:"minecraft:sponge",pos:"~4 ~3 ~5",rot:"0 -45",expect:"~4 ~2 ~5"}, \
  {block:"minecraft:cauldron",pos:"~4 ~ ~5",rot:"0 45",expect:"~4 ~1 ~5"} \
]

# against a block, where the game would place one: on the aimed face, or on top of a cauldron
$setblock $(pos) $(block)
$tp @s ~4.5 ~ ~4.5 $(rot)
assert run function #bs.view:at_block_placement.in {run:"setblock ~ ~ ~ minecraft:bookshelf",with:{}}
$assert block $(expect) minecraft:bookshelf
