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
  {order:"xz",size:[1,2],count:2}, \
  {order:"xz",size:[2,2],count:4}, \
  {order:"xz",size:[3,2],count:6}, \
  {order:"xz",size:[4,2],count:8}, \
  {order:"xz",size:[5,2],count:10}, \
  {order:"xz",size:[6,2],count:12}, \
  {order:"xz",size:[7,2],count:14}, \
  {order:"xz",size:[8,2],count:16}, \
  {order:"xz",size:[9,2],count:18}, \
  {order:"xz",size:[17,2],count:34} \
]

scoreboard players set #ward.generation.rectangle.blocks bs.data 0
scoreboard players set #ward.generation.rectangle.blocks.finished bs.data 0
$data modify storage bs.generation:on_rectangle in set value {run:"scoreboard players add #ward.generation.rectangle.blocks bs.data 1",size:$(size),batch:1000000,on_finished:"scoreboard players add #ward.generation.rectangle.blocks.finished bs.data 1"}
$function #bs.generation:on_rectangle/$(order)
$assert score #ward.generation.rectangle.blocks bs.data matches $(count)
assert score #ward.generation.rectangle.blocks.finished bs.data matches 1
