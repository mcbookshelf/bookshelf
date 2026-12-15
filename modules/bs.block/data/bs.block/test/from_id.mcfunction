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
  {id:"minecraft:stone",state:{id:"minecraft:stone"}}, \
  {id:"minecraft:stone_stairs",state:{id:"minecraft:stone_stairs",properties:{facing:"north",half:"bottom",shape:"straight",waterlogged:"false"}}} \
]

$data modify storage bs.block:from_id in set value {id:"$(id)"}
function #bs.block:from_id
$data modify storage ward.block:test expect set value $(state)
assert not run data modify storage ward.block:test expect set from storage bs.block:state value
