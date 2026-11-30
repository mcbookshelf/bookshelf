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

# @dummy

tp @s ~1.5 ~2.5 ~-.5 10 20
execute store result score #x bs.ctx run data get entity @s Pos[0] 10
execute store result score #y bs.ctx run data get entity @s Pos[1] 10
execute store result score #z bs.ctx run data get entity @s Pos[2] 10

scoreboard players set @s bs.pos.x 7777
scoreboard players set @s bs.pos.y 7777
scoreboard players set @s bs.pos.z 7777
scoreboard players set @s bs.rot.h 7777
scoreboard players set @s bs.rot.v 7777
execute at @s rotated 33.5 -12.5 run function #bs.position:get_pos_and_rot.in {scale:10}
assert score @s bs.pos.x = #x bs.ctx
assert score @s bs.pos.y = #y bs.ctx
assert score @s bs.pos.z = #z bs.ctx
assert score @s bs.rot.h matches 335
assert score @s bs.rot.v matches -125

scoreboard players set @s bs.pos.x 7777
scoreboard players set @s bs.pos.y 7777
scoreboard players set @s bs.pos.z 7777
scoreboard players set @s bs.rot.h 7777
scoreboard players set @s bs.rot.v 7777
data modify storage bs.position:get_pos_and_rot in set value {scale:10}
execute at @s rotated 33.5 -12.5 run function #bs.position:get_pos_and_rot
assert score @s bs.pos.x = #x bs.ctx
assert score @s bs.pos.y = #y bs.ctx
assert score @s bs.pos.z = #z bs.ctx
assert score @s bs.rot.h matches 335
assert score @s bs.rot.v matches -125

execute rotated 270 45 run function #bs.position:get_pos_and_rot.in {scale:10}
assert score @s bs.rot.h matches -900
assert score @s bs.rot.v matches 450
