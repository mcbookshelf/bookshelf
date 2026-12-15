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

setblock ~1 ~ ~ minecraft:dirt
data modify storage bs.block:state value set value {id:"minecraft:oak_stairs",properties:{facing:"east"}}
function #bs.block:fill_state.in {from:"~ ~ ~",to:"~1 ~ ~1",with:{}}
assert block ~ ~ ~ minecraft:oak_stairs[facing=east]
assert block ~1 ~ ~1 minecraft:oak_stairs[facing=east]

data modify storage bs.block:state value set value {id:"minecraft:spruce_planks"}
function #bs.block:fill_state.in {from:"~ ~ ~",to:"~1 ~ ~1",with:{filter:"minecraft:oak_stairs[facing=east]"}}
assert block ~ ~ ~ minecraft:spruce_planks
assert block ~1 ~ ~1 minecraft:spruce_planks
