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
  {state:{id:"minecraft:stone_stairs",properties:{facing:"west",half:"top",shape:"straight",waterlogged:"false"}},properties:{facing:2},expect:{id:"minecraft:stone_stairs",properties:{facing:"north",half:"top",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:stone_stairs",properties:{facing:"west",half:"top",shape:"straight",waterlogged:"false"}},properties:{facing:-1,half:1,lit:1},expect:{id:"minecraft:stone_stairs",properties:{facing:"south",half:"bottom",shape:"straight",waterlogged:"false"}}}, \
  {state:{id:"minecraft:oak_sign",properties:{rotation:"0",waterlogged:"false"}},properties:{rotation:-1},expect:{id:"minecraft:oak_sign",properties:{rotation:"15",waterlogged:"false"}}}, \
  {state:{id:"minecraft:repeater"},properties:{delay:6},expect:{id:"minecraft:repeater",properties:{delay:"3"}}} \
]

$data modify storage bs.block:state value set value $(state)
$function #bs.block:shift_properties.in {properties:$(properties)}
$data modify storage ward.block:test expect set value $(expect)
assert not run data modify storage ward.block:test expect set from storage bs.block:state value
