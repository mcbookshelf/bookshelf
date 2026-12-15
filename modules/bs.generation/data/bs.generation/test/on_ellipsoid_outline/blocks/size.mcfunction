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
  {order:"xyz",size:[16,16,5],count:372}, \
  {order:"xyz",size:[17,17,5],count:418}, \
  {order:"xyz",size:[33,33,3],count:1342}, \
  {order:"xyz",size:[2,5,5],count:26}, \
  {order:"xyz",size:[5,5,1],count:21}, \
  {order:"xzy",size:[7,5,6],count:78}, \
  {order:"yxz",size:[7,5,6],count:78}, \
  {order:"yzx",size:[7,5,6],count:78}, \
  {order:"zyx",size:[7,5,6],count:78}, \
  {order:"xyz",size:[7,7,7],count:98}, \
  {order:"xyz",size:[9,5,3],count:54}, \
  {order:"xyz",size:[1,1,1],count:1}, \
  {order:"xyz",size:[2,2,2],count:8}, \
  {order:"xyz",size:[4,4,1],count:12}, \
  {order:"xyz",size:[12,3,8],count:120} \
]

scoreboard players set #ward.generation.ellipsoid_outline.blocks bs.data 0
scoreboard players set #ward.generation.ellipsoid_outline.blocks.finished bs.data 0
$data modify storage bs.generation:on_ellipsoid_outline in set value {run:"scoreboard players add #ward.generation.ellipsoid_outline.blocks bs.data 1",size:$(size),batch:1000000,on_finished:"scoreboard players add #ward.generation.ellipsoid_outline.blocks.finished bs.data 1"}
$function #bs.generation:on_ellipsoid_outline/$(order)
$assert score #ward.generation.ellipsoid_outline.blocks bs.data matches $(count)
assert score #ward.generation.ellipsoid_outline.blocks.finished bs.data matches 1
