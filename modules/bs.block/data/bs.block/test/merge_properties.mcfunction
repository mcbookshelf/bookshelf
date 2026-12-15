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
  {properties:["facing"],state:{id:"minecraft:oak_stairs"},expect:{id:"minecraft:oak_stairs",properties:{facing:"east",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {properties:["facing","half"],state:{id:"minecraft:oak_stairs"},expect:{id:"minecraft:oak_stairs",properties:{facing:"east",half:"top",shape:"straight",waterlogged:"false"}}}, \
  {properties:["half","waterlogged"],state:{id:"minecraft:oak_slab"},expect:{id:"minecraft:oak_slab",properties:{type:"bottom",waterlogged:"true"}}} \
]

setblock ~ ~ ~ minecraft:stone_stairs[facing=east,half=top,waterlogged=true] strict
$data modify storage bs.block:state value set value $(state)
$function #bs.block:merge_properties.in {properties:$(properties)}
$data modify storage ward.block:test expect set value $(expect)
assert not run data modify storage ward.block:test expect set from storage bs.block:state value
