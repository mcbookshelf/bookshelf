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

# Placement boxes after the fluid
setblock ~ ~ ~ minecraft:scaffolding[waterlogged=true] strict
assert result 1 run function #bs.hitbox:get_block/interaction_with_fluid
assert not run data modify storage bs.hitbox:get_block out set value [[0.,.875,0.,1.,1.,1.,1.],[0.,0.,0.,.125,1.,.125,1.],[0.,0.,.875,.125,1.,1.,1.],[.875,0.,0.,1.,1.,.125,1.],[.875,0.,.875,1.,1.,1.,1.],[0.,0.,0.,1.,.8888888955116272,1.,2.],[0.,0.,0.,1.,1.,1.,4.]]
