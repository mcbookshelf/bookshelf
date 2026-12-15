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
  {block:"minecraft:stone",out:0}, \
  {block:"minecraft:glowstone",out:15}, \
  {block:"minecraft:light[level=4]",out:4}, \
  {block:"minecraft:redstone_torch[lit=false]",out:0}, \
  {block:"minecraft:candle[candles=3,lit=true]",out:9} \
]

$setblock ~ ~ ~ $(block) strict
function #bs.block:get_luminance
$assert data storage bs.block:get_luminance {out:$(out)}
