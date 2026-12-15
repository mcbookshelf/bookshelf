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
  {order:"xyz"}, \
  {order:"xzy"}, \
  {order:"yxz"}, \
  {order:"yzx"}, \
  {order:"zxy"}, \
  {order:"zyx"} \
]

kill @e[tag=ward.generation.ellipsoid_outline.direction]
execute align xyz run summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.generation.ellipsoid_outline.direction"]}
scoreboard players set #ward.generation.ellipsoid_outline.direction bs.data 0
data modify storage bs.generation:on_ellipsoid_outline in set value {run:"execute if entity @e[type=minecraft:marker,tag=ward.generation.ellipsoid_outline.direction,dx=4,dy=4,dz=4] run scoreboard players add #ward.generation.ellipsoid_outline.direction bs.data 1",size:[-5,-4,-3],batch:1000000}
$function #bs.generation:on_ellipsoid_outline/$(order)
assert score #ward.generation.ellipsoid_outline.direction bs.data matches 22
kill @e[tag=ward.generation.ellipsoid_outline.direction]
