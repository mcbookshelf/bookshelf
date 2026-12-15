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
  {state:{id:"minecraft:stone_stairs",properties:{facing:"west",half:"top",shape:"straight",waterlogged:"false"}},id:"minecraft:oak_stairs",expect:{id:"minecraft:oak_stairs",properties:{facing:"west",half:"top",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:oak_stairs",properties:{half:"top",waterlogged:"true"}},id:"minecraft:oak_slab",expect:{id:"minecraft:oak_slab",properties:{type:"bottom",waterlogged:"true"}}}, \
  {state:{id:"minecraft:observer",properties:{facing:"up"}},id:"minecraft:oak_stairs",expect:{id:"minecraft:oak_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:furnace",properties:{facing:"west",lit:"true"}},id:"minecraft:stone",expect:{id:"minecraft:stone"}} \
]

$data modify storage bs.block:state value set value $(state)
$assert run function #bs.block:replace_id.in {id:"$(id)"}
$data modify storage ward.block:test expect set value $(expect)
assert not run data modify storage ward.block:test expect set from storage bs.block:state value
