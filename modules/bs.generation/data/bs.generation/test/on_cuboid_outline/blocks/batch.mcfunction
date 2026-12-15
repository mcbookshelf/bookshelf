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
  {size:[4,5,3],batch:1,count:54}, \
  {size:[4,5,3],batch:2,count:54}, \
  {size:[9,10,3],batch:3,count:214}, \
  {size:[9,10,3],batch:4,count:214}, \
  {size:[9,10,3],batch:5,count:214}, \
  {size:[9,10,3],batch:6,count:214}, \
  {size:[14,10,3],batch:7,count:324} \
]

$scoreboard players set #ward.generation.cuboid_outline.blocks.$(batch) bs.data 0
$data remove storage ward.generation:cuboid_outline blocks.b$(batch)
$data modify storage bs.generation:on_cuboid_outline in set value {run:"scoreboard players add #ward.generation.cuboid_outline.blocks.$(batch) bs.data 1",size:$(size),batch:$(batch),on_finished:"data modify storage ward.generation:cuboid_outline blocks.b$(batch) set value 1b"}
function #bs.generation:on_cuboid_outline/xyz
$await data storage ward.generation:cuboid_outline blocks.b$(batch)
$assert score #ward.generation.cuboid_outline.blocks.$(batch) bs.data matches $(count)
