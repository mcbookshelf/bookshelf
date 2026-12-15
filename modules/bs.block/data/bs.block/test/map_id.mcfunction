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
  {state:{id:"minecraft:oak_stairs",properties:{facing:"east",half:"top",shape:"straight",waterlogged:"false"}},id:"minecraft:spruce_planks",traits:["material"],expect:{id:"minecraft:spruce_stairs",properties:{facing:"east",half:"top",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:sandstone_stairs"},id:"minecraft:red_wool",traits:["color"],expect:{id:"minecraft:red_sandstone_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:white_bed",properties:{facing:"west",occupied:"false",part:"head"}},id:"minecraft:red_concrete",traits:["color"],expect:{id:"minecraft:red_bed",properties:{facing:"west",occupied:"false",part:"head"}}}, \
  {state:{id:"minecraft:oak_stairs"},id:"minecraft:stone_bricks",traits:["material","form"],expect:{id:"minecraft:stone_brick_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:oak_stairs"},id:"minecraft:spruce_log",traits:["material","form"],expect:{id:"minecraft:spruce_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:oak_stairs"},id:"minecraft:smooth_sandstone",traits:["material"],expect:{id:"minecraft:sandstone_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:stone_brick_stairs"},id:"minecraft:stone",traits:["form"],expect:{id:"minecraft:stone_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:exposed_cut_copper_stairs"},id:"minecraft:waxed_oxidized_copper",traits:["oxidation"],expect:{id:"minecraft:oxidized_cut_copper_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:oak_stairs"},id:"minecraft:oak_planks",traits:["material"],expect:{id:"minecraft:oak_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}} \
]

$data modify storage bs.block:state value set value $(state)
$assert run function #bs.block:map_id.in {id:"$(id)",traits:$(traits)}
$data modify storage ward.block:test expect set value $(expect)
assert not run data modify storage ward.block:test expect set from storage bs.block:state value
