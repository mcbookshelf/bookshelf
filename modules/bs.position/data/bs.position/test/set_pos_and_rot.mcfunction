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

tp @s ~ ~ ~ 10 20
scoreboard players set @s bs.pos.x 7777
scoreboard players set @s bs.pos.y 7777
scoreboard players set @s bs.pos.z 7777
scoreboard players set @s bs.rot.h 300
scoreboard players set @s bs.rot.v -50
execute store result score @s bs.pos.x run data get entity @s Pos[0] 10
execute store result score @s bs.pos.y run data get entity @s Pos[1] 10
execute store result score @s bs.pos.z run data get entity @s Pos[2] 10
scoreboard players add @s bs.pos.x 15
scoreboard players add @s bs.pos.y 25
scoreboard players remove @s bs.pos.z 5
execute positioned ~8 ~8 ~8 rotated 77 77 run function #bs.position:set_pos_and_rot.in {scale:0.1}
execute positioned ~1.5 ~2.5 ~-.5 run assert entity @s[distance=..0.001,y_rotation=29.99..30.01,x_rotation=-5.01..-4.99]

tp @s ~ ~ ~ 10 20
data modify storage bs.position:set_pos_and_rot in set value {scale:0.1}
execute positioned ~8 ~8 ~8 rotated 77 77 run function #bs.position:set_pos_and_rot
execute positioned ~1.5 ~2.5 ~-.5 run assert entity @s[distance=..0.001,y_rotation=29.99..30.01,x_rotation=-5.01..-4.99]
