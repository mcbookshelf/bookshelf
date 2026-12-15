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
  {order:"xz",size:[16,16],count:208}, \
  {order:"xz",size:[17,17],count:225}, \
  {order:"xz",size:[2,10],count:16}, \
  {order:"xy",size:[9,6],count:42}, \
  {order:"xz",size:[9,6],count:42}, \
  {order:"yx",size:[9,6],count:42}, \
  {order:"yz",size:[9,6],count:42}, \
  {order:"zx",size:[9,6],count:42}, \
  {order:"zy",size:[9,6],count:42}, \
  {order:"xz",size:[1,1],count:1}, \
  {order:"xz",size:[2,2],count:4}, \
  {order:"xz",size:[3,3],count:9}, \
  {order:"xz",size:[4,4],count:12}, \
  {order:"xz",size:[5,5],count:21}, \
  {order:"xz",size:[8,8],count:52}, \
  {order:"xz",size:[9,9],count:69}, \
  {order:"xz",size:[12,5],count:48}, \
  {order:"xz",size:[3,11],count:29}, \
  {order:"xz",size:[1,7],count:7}, \
  {order:"xz",size:[7,1],count:7}, \
  {order:"xz",size:[31,31],count:749} \
]

scoreboard players set #ward.generation.ellipse.blocks bs.data 0
scoreboard players set #ward.generation.ellipse.blocks.finished bs.data 0
$data modify storage bs.generation:on_ellipse in set value {run:"scoreboard players add #ward.generation.ellipse.blocks bs.data 1",size:$(size),batch:1000000,on_finished:"scoreboard players add #ward.generation.ellipse.blocks.finished bs.data 1"}
$function #bs.generation:on_ellipse/$(order)
$assert score #ward.generation.ellipse.blocks bs.data matches $(count)
assert score #ward.generation.ellipse.blocks.finished bs.data matches 1
