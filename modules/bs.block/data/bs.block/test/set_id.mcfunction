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

setblock ~ ~ ~ minecraft:stone_stairs[facing=west,half=top] strict
function #bs.block:set_id.in {id:"minecraft:oak_stairs",with:{}}
assert block ~ ~ ~ minecraft:oak_stairs[facing=west,half=top]

function #bs.block:set_id.in {id:"minecraft:oak_slab",with:{}}
assert block ~ ~ ~ minecraft:oak_slab[type=bottom]
