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

# Blocks moved by their position, as the game does
forceload add 0 0
await loaded 0 319 0
setblock 7 319 2 minecraft:bamboo strict
assert result 1 run execute positioned 7 319 2 run function #bs.hitbox:get_block/collision
assert not run data modify storage bs.hitbox:get_block out set value [[.18958333507180214,0.,.3895833343267441,.37708333507180214,1.,.5770833343267441,1.]]
setblock 12 319 9 minecraft:pointed_dripstone strict
assert result 1 run execute positioned 12 319 9 run function #bs.hitbox:get_block/collision
assert not run data modify storage bs.hitbox:get_block out set value [[.4375,0.,.1875,.8125,.6875,.5625,1.]]
setblock 0 319 0 minecraft:poppy strict
assert result 1 run execute positioned 0 319 0 run function #bs.hitbox:get_block/outline
assert not run data modify storage bs.hitbox:get_block out set value [[.0625,0.,.0625,.4375,.625,.4375,1.]]
setblock 5 319 11 minecraft:poppy strict
assert result 1 run execute positioned 5 319 11 run function #bs.hitbox:get_block/outline
assert not run data modify storage bs.hitbox:get_block out set value [[.3958333432674408,0.,.09583333507180214,.7708333432674408,.625,.47083333507180214,1.]]
setblock 15 319 3 minecraft:bamboo[leaves=large] strict
assert result 1 run execute positioned 15 319 3 run function #bs.hitbox:get_block/outline
assert not run data modify storage bs.hitbox:get_block out set value [[.30416667461395264,0.,.3375000059604645,.9291666746139526,1.,.9625000059604645,1.]]
setblock 5 319 11 minecraft:pointed_dripstone strict
assert result 1 run execute positioned 5 319 11 run function #bs.hitbox:get_block/outline
assert not run data modify storage bs.hitbox:get_block out set value [[.3958333432674408,0.,.1875,.7708333432674408,.6875,.5625,1.]]
setblock 0 319 0 minecraft:air strict
setblock 7 319 2 minecraft:air strict
setblock 5 319 11 minecraft:air strict
setblock 12 319 9 minecraft:air strict
setblock 15 319 3 minecraft:air strict
