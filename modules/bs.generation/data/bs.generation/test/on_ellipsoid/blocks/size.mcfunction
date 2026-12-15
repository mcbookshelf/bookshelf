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
  {order:"xyz",size:[16,16,3],count:432}, \
  {order:"xyz",size:[17,17,3],count:483}, \
  {order:"xyz",size:[5,5,1],count:21}, \
  {order:"xyz",size:[9,6,4],count:116}, \
  {order:"xzy",size:[9,6,4],count:116}, \
  {order:"yxz",size:[9,6,4],count:116}, \
  {order:"yzx",size:[9,6,4],count:116}, \
  {order:"zxy",size:[9,6,4],count:116}, \
  {order:"zyx",size:[9,6,4],count:116}, \
  {order:"xyz",size:[1,1,1],count:1}, \
  {order:"xyz",size:[2,2,2],count:8}, \
  {order:"xyz",size:[3,3,3],count:19}, \
  {order:"xyz",size:[4,4,4],count:32}, \
  {order:"xyz",size:[5,5,5],count:81}, \
  {order:"xyz",size:[8,8,8],count:280}, \
  {order:"xyz",size:[9,9,9],count:389}, \
  {order:"xyz",size:[16,16,16],count:2176}, \
  {order:"xyz",size:[12,5,7],count:224}, \
  {order:"xyz",size:[3,11,2],count:46}, \
  {order:"xyz",size:[1,7,7],count:37}, \
  {order:"xyz",size:[7,1,7],count:37}, \
  {order:"xyz",size:[7,7,1],count:37}, \
  {order:"xyz",size:[9,1,1],count:9} \
]

scoreboard players set #ward.generation.ellipsoid.blocks bs.data 0
scoreboard players set #ward.generation.ellipsoid.blocks.finished bs.data 0
$data modify storage bs.generation:on_ellipsoid in set value {run:"scoreboard players add #ward.generation.ellipsoid.blocks bs.data 1",size:$(size),batch:1000000,on_finished:"scoreboard players add #ward.generation.ellipsoid.blocks.finished bs.data 1"}
$function #bs.generation:on_ellipsoid/$(order)
$assert score #ward.generation.ellipsoid.blocks bs.data matches $(count)
assert score #ward.generation.ellipsoid.blocks.finished bs.data matches 1
