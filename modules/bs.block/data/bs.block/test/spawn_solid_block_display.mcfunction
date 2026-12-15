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

data modify storage bs.block:state value set value {id:"minecraft:bookshelf"}
assert run function #bs.block:spawn_solid_block_display.in {with:{nbt:{Tags:["ward.block.solid"]}}}
assert entity @e[type=minecraft:block_display,tag=ward.block.solid,distance=..1,nbt={block_state:"minecraft:bookshelf"}]
assert entity @e[type=minecraft:shulker,distance=..2,nbt={NoAI:true}]
