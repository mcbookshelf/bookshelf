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
  {state:{id:"minecraft:stone"},out:0}, \
  {state:{id:"minecraft:glowstone"},out:15}, \
  {state:{id:"minecraft:light",properties:{level:"4"}},out:4}, \
  {state:{id:"minecraft:redstone_torch",properties:{lit:"false"}},out:0}, \
  {state:{id:"minecraft:candle",properties:{candles:"3",lit:"true"}},out:9}, \
  {state:{id:"minecraft:light"},out:15} \
]

$data modify storage bs.block:state value set value $(state)
function #bs.block:lookup_luminance
$assert data storage bs.block:lookup_luminance {out:$(out)}
