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
  {order:"xyz",size:[1,3,3],count:9}, \
  {order:"xyz",size:[2,4,3],count:24}, \
  {order:"xyz",size:[3,5,3],count:42}, \
  {order:"xyz",size:[4,6,3],count:64}, \
  {order:"xyz",size:[5,7,3],count:90}, \
  {order:"xyz",size:[6,8,3],count:120}, \
  {order:"xyz",size:[7,9,3],count:154}, \
  {order:"xyz",size:[8,10,3],count:192}, \
  {order:"xyz",size:[9,11,3],count:234}, \
  {order:"xyz",size:[17,19,3],count:714}, \
  {order:"xyz",size:[5,1,3],count:15}, \
  {order:"xyz",size:[5,4,3],count:54}, \
  {order:"xzy",size:[5,4,3],count:54}, \
  {order:"yxz",size:[5,4,3],count:54}, \
  {order:"yzx",size:[5,4,3],count:54}, \
  {order:"zxy",size:[5,4,3],count:54}, \
  {order:"zyx",size:[5,4,3],count:54}, \
  {order:"xyz",size:[4,4,4],count:56}, \
  {order:"xyz",size:[2,2,2],count:8}, \
  {order:"xyz",size:[1,1,1],count:1}, \
  {order:"xyz",size:[5,1,1],count:5}, \
  {order:"xyz",size:[1,5,5],count:25}, \
  {order:"xyz",size:[5,5,1],count:25}, \
  {order:"xyz",size:[2,5,5],count:50} \
]

scoreboard players set #ward.generation.cuboid_outline.blocks bs.data 0
scoreboard players set #ward.generation.cuboid_outline.blocks.finished bs.data 0
$data modify storage bs.generation:on_cuboid_outline in set value {run:"scoreboard players add #ward.generation.cuboid_outline.blocks bs.data 1",size:$(size),batch:1000000,on_finished:"scoreboard players add #ward.generation.cuboid_outline.blocks.finished bs.data 1"}
$function #bs.generation:on_cuboid_outline/$(order)
$assert score #ward.generation.cuboid_outline.blocks bs.data matches $(count)
assert score #ward.generation.cuboid_outline.blocks.finished bs.data matches 1
