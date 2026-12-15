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
  {axes:"h",h:300,v:7777,yaw:"29.99..30.01",pitch:"19.99..20.01"}, \
  {axes:"v",h:7777,v:-50,yaw:"9.99..10.01",pitch:"-5.01..-4.99"}, \
  {axes:"hv",h:300,v:-50,yaw:"29.99..30.01",pitch:"-5.01..-4.99"} \
]

tp @s ~ ~ ~ 10 20
scoreboard players set @s bs.pos.x 7777
scoreboard players set @s bs.pos.y 7777
scoreboard players set @s bs.pos.z 7777
$scoreboard players set @s bs.rot.h $(h)
$scoreboard players set @s bs.rot.v $(v)
$execute positioned ~8 ~8 ~8 rotated 77 77 run function #bs.position:set_rot/$(axes).in {scale:0.1}
$assert entity @s[distance=..0.001,y_rotation=$(yaw),x_rotation=$(pitch)]

tp @s ~ ~ ~ 10 20
data modify storage bs.position:set_rot in set value {scale:0.1}
$execute positioned ~8 ~8 ~8 rotated 77 77 run function #bs.position:set_rot/$(axes)
$assert entity @s[distance=..0.001,y_rotation=$(yaw),x_rotation=$(pitch)]
