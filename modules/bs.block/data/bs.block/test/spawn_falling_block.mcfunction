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

data modify storage bs.block:state value set value {id:"minecraft:stone_stairs",properties:{facing:"west",half:"top",shape:"straight",waterlogged:"false"}}
assert run function #bs.block:spawn_falling_block.in {with:{nbt:{Tags:["ward.block.falling"],NoGravity:true}}}
assert entity @e[type=minecraft:falling_block,tag=ward.block.falling,distance=..1,nbt={BlockState:{id:"minecraft:stone_stairs",properties:{facing:"west"}}}]
kill @e[type=minecraft:falling_block,tag=ward.block.falling]
