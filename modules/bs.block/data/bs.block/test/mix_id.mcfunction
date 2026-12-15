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
  {state:{id:"minecraft:stone_stairs"},id:"minecraft:stone_bricks",traits:["form"],expect:{id:"minecraft:stone_brick_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:stone_stairs"},id:"minecraft:bricks",traits:["form"],expect:{id:"minecraft:stone_brick_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:stone_brick_wall"},id:"minecraft:mossy_cobblestone",traits:["condition"],expect:{id:"minecraft:mossy_stone_brick_wall",properties:{east:"none",north:"none",south:"none",up:"true",waterlogged:"false",west:"none"}}}, \
  {state:{id:"minecraft:cut_copper_stairs"},id:"minecraft:waxed_copper_block",traits:["waxed","oxidation"],expect:{id:"minecraft:waxed_cut_copper_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:polished_andesite_stairs"},id:"minecraft:stone_bricks",traits:["form"],expect:{id:"minecraft:polished_andesite_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:stone_stairs"},id:"minecraft:mossy_cobblestone",traits:["condition"],expect:{id:"minecraft:mossy_cobblestone_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:oak_stairs"},id:"minecraft:spruce_planks",traits:["material"],expect:{id:"minecraft:oak_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}} \
]

$data modify storage bs.block:state value set value $(state)
$assert run function #bs.block:mix_id.in {id:"$(id)",traits:$(traits)}
$data modify storage ward.block:test expect set value $(expect)
assert not run data modify storage ward.block:test expect set from storage bs.block:state value
