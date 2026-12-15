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

function bs.block:fill_id/check with storage bs.block:fill_id in
execute if score #s bs.ctx matches 0 run return fail
execute summon minecraft:marker run function bs.block:fill_id/resolve
execute if score #i bs.ctx < #x bs.ctx run scoreboard players operation #i bs.ctx >< #x bs.ctx
execute if score #j bs.ctx < #y bs.ctx run scoreboard players operation #j bs.ctx >< #y bs.ctx
execute if score #k bs.ctx < #z bs.ctx run scoreboard players operation #k bs.ctx >< #z bs.ctx
execute store result storage bs.block: args._x int 1 run scoreboard players get #x bs.ctx
execute store result storage bs.block: args._y int 1 run scoreboard players get #y bs.ctx
execute store result storage bs.block: args._z int 1 run scoreboard players get #z bs.ctx
execute store result score #x bs.ctx run scoreboard players operation #i bs.ctx -= #x bs.ctx
execute store result score #y bs.ctx run scoreboard players operation #j bs.ctx -= #y bs.ctx
execute store result score #z bs.ctx run scoreboard players operation #k bs.ctx -= #z bs.ctx
function bs.block:fill_id/start with storage bs.block: args
