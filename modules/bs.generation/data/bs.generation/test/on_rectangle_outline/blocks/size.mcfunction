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
  {order:"xz",size:[1,3],count:3}, \
  {order:"xz",size:[2,4],count:8}, \
  {order:"xz",size:[3,5],count:12}, \
  {order:"xz",size:[4,6],count:16}, \
  {order:"xz",size:[5,7],count:20}, \
  {order:"xz",size:[6,8],count:24}, \
  {order:"xz",size:[7,9],count:28}, \
  {order:"xz",size:[8,10],count:32}, \
  {order:"xz",size:[9,11],count:36}, \
  {order:"xz",size:[17,19],count:68}, \
  {order:"xy",size:[5,4],count:14}, \
  {order:"xz",size:[5,4],count:14}, \
  {order:"yx",size:[5,4],count:14}, \
  {order:"yz",size:[5,4],count:14}, \
  {order:"zx",size:[5,4],count:14}, \
  {order:"zy",size:[5,4],count:14}, \
  {order:"xz",size:[4,3],count:10}, \
  {order:"xz",size:[5,5],count:16}, \
  {order:"xz",size:[2,2],count:4}, \
  {order:"xz",size:[1,1],count:1}, \
  {order:"xz",size:[1,4],count:4}, \
  {order:"xz",size:[4,1],count:4}, \
  {order:"xz",size:[2,5],count:10} \
]

scoreboard players set #ward.generation.rectangle_outline.blocks bs.data 0
scoreboard players set #ward.generation.rectangle_outline.blocks.finished bs.data 0
$data modify storage bs.generation:on_rectangle_outline in set value {run:"scoreboard players add #ward.generation.rectangle_outline.blocks bs.data 1",size:$(size),batch:1000000,on_finished:"scoreboard players add #ward.generation.rectangle_outline.blocks.finished bs.data 1"}
$function #bs.generation:on_rectangle_outline/$(order)
$assert score #ward.generation.rectangle_outline.blocks bs.data matches $(count)
assert score #ward.generation.rectangle_outline.blocks.finished bs.data matches 1
