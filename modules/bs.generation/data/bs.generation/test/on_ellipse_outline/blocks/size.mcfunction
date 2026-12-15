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
  {order:"xz",size:[16,16],count:44}, \
  {order:"xz",size:[17,17],count:48}, \
  {order:"xz",size:[48,48],count:132}, \
  {order:"xz",size:[64,24],count:136}, \
  {order:"xz",size:[40,40],count:112}, \
  {order:"xz",size:[90,40],count:196}, \
  {order:"xz",size:[2,10],count:16}, \
  {order:"xy",size:[9,6],count:18}, \
  {order:"yx",size:[9,6],count:18}, \
  {order:"yz",size:[9,6],count:18}, \
  {order:"zx",size:[9,6],count:18}, \
  {order:"xz",size:[9,9],count:24}, \
  {order:"xz",size:[16,5],count:30}, \
  {order:"xz",size:[1,1],count:1}, \
  {order:"xz",size:[2,2],count:4}, \
  {order:"xz",size:[7,1],count:7}, \
  {order:"xz",size:[30,30],count:84} \
]

scoreboard players set #ward.generation.ellipse_outline.blocks bs.data 0
scoreboard players set #ward.generation.ellipse_outline.blocks.finished bs.data 0
$data modify storage bs.generation:on_ellipse_outline in set value {run:"scoreboard players add #ward.generation.ellipse_outline.blocks bs.data 1",size:$(size),batch:1000000,on_finished:"scoreboard players add #ward.generation.ellipse_outline.blocks.finished bs.data 1"}
$function #bs.generation:on_ellipse_outline/$(order)
$assert score #ward.generation.ellipse_outline.blocks bs.data matches $(count)
assert score #ward.generation.ellipse_outline.blocks.finished bs.data matches 1
