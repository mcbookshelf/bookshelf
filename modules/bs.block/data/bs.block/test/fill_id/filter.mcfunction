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

setblock ~ ~ ~ minecraft:birch_stairs[facing=west]
setblock ~1 ~ ~ minecraft:stone
function #bs.block:fill_id.in {id:"minecraft:acacia_stairs",from:"~1 ~ ~",to:"~ ~ ~",with:{filter:"#minecraft:stairs"}}
assert block ~ ~ ~ minecraft:acacia_stairs[facing=west]
assert block ~1 ~ ~ minecraft:stone
