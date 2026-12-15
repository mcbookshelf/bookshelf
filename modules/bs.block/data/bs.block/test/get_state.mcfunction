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
  {block:"minecraft:stone",state:{id:"minecraft:stone"}}, \
  {block:"minecraft:stone_stairs[facing=west,half=top]",state:{id:"minecraft:stone_stairs",properties:{facing:"west",half:"top",shape:"straight",waterlogged:"false"}}}, \
  {block:"minecraft:redstone_wire[power=5,north=side]",state:{id:"minecraft:redstone_wire",properties:{east:"none",north:"side",power:"5",south:"none",west:"none"}}}, \
  {block:"minecraft:note_block[instrument=bell,note=12,powered=true]",state:{id:"minecraft:note_block",properties:{instrument:"bell",note:"12",powered:"true"}}}, \
  {block:"minecraft:light[level=4]",state:{id:"minecraft:light",properties:{level:"4",waterlogged:"false"}}} \
]

$setblock ~ ~ ~ $(block) strict
function #bs.block:get_state
$data modify storage ward.block:test expect set value $(state)
assert not run data modify storage ward.block:test expect set from storage bs.block:state value
