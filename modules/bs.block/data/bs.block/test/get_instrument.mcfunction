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

# @cases [ \
  {block:"minecraft:stone",out:"minecraft:block.note_block.basedrum"}, \
  {block:"minecraft:glass",out:"minecraft:block.note_block.hat"}, \
  {block:"minecraft:gold_block",out:"minecraft:block.note_block.bell"}, \
  {block:"minecraft:sand",out:"minecraft:block.note_block.snare"} \
]

$setblock ~ ~ ~ $(block) strict
function #bs.block:get_instrument
$assert data storage bs.block:get_instrument {out:"$(out)"}
