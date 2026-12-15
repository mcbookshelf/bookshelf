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
# @cases [ \
  {axes:"x",x:15,y:7777,z:7777,at:"~1.5 ~ ~"}, \
  {axes:"y",x:7777,y:25,z:7777,at:"~ ~2.5 ~"}, \
  {axes:"z",x:7777,y:7777,z:-5,at:"~ ~ ~-.5"}, \
  {axes:"xyz",x:15,y:25,z:-5,at:"~1.5 ~2.5 ~-.5"} \
]

tp @s ~ ~ ~ 10 20
$scoreboard players set @s bs.pos.x $(x)
$scoreboard players set @s bs.pos.y $(y)
$scoreboard players set @s bs.pos.z $(z)
execute store result score #x bs.ctx run data get entity @s Pos[0] 10
execute store result score #y bs.ctx run data get entity @s Pos[1] 10
execute store result score #z bs.ctx run data get entity @s Pos[2] 10
scoreboard players operation @s bs.pos.x += #x bs.ctx
scoreboard players operation @s bs.pos.y += #y bs.ctx
scoreboard players operation @s bs.pos.z += #z bs.ctx
scoreboard players set @s bs.rot.h 7777
scoreboard players set @s bs.rot.v 7777
$execute positioned ~8 ~8 ~8 rotated 77 77 run function #bs.position:set_pos/$(axes).in {scale:0.1}
$execute positioned $(at) run assert entity @s[distance=..0.001,y_rotation=9.99..10.01,x_rotation=19.99..20.01]

tp @s ~ ~ ~ 10 20
data modify storage bs.position:set_pos in set value {scale:0.1}
$execute positioned ~8 ~8 ~8 rotated 77 77 run function #bs.position:set_pos/$(axes)
$execute positioned $(at) run assert entity @s[distance=..0.001,y_rotation=9.99..10.01,x_rotation=19.99..20.01]
