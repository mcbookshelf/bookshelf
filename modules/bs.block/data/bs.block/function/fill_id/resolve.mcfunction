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

function bs.block:fill_id/from with storage bs.block:fill_id in
data modify storage bs.block: args._pos set from entity @s Pos
execute store result score #x bs.ctx run data get storage bs.block: args._pos[0]
execute store result score #y bs.ctx run data get storage bs.block: args._pos[1]
execute store result score #z bs.ctx run data get storage bs.block: args._pos[2]
function bs.block:fill_id/to with storage bs.block:fill_id in
data modify storage bs.block: args._pos set from entity @s Pos
execute store result score #i bs.ctx run data get storage bs.block: args._pos[0]
execute store result score #j bs.ctx run data get storage bs.block: args._pos[1]
execute store result score #k bs.ctx run data get storage bs.block: args._pos[2]
tp @s ~ -1000000 ~
kill @s
