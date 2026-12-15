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
  {order:"xyz",size:[1,2,2],count:4}, \
  {order:"xyz",size:[2,2,2],count:8}, \
  {order:"xyz",size:[3,2,2],count:12}, \
  {order:"xyz",size:[4,2,2],count:16}, \
  {order:"xyz",size:[5,2,2],count:20}, \
  {order:"xyz",size:[6,2,2],count:24}, \
  {order:"xyz",size:[7,2,2],count:28}, \
  {order:"xyz",size:[8,2,2],count:32}, \
  {order:"xyz",size:[9,2,2],count:36}, \
  {order:"xyz",size:[17,2,2],count:68} \
]

scoreboard players set #ward.generation.cuboid.blocks bs.data 0
scoreboard players set #ward.generation.cuboid.blocks.finished bs.data 0
$data modify storage bs.generation:on_cuboid in set value {run:"scoreboard players add #ward.generation.cuboid.blocks bs.data 1",size:$(size),batch:1000000,on_finished:"scoreboard players add #ward.generation.cuboid.blocks.finished bs.data 1"}
$function #bs.generation:on_cuboid/$(order)
$assert score #ward.generation.cuboid.blocks bs.data matches $(count)
assert score #ward.generation.cuboid.blocks.finished bs.data matches 1
