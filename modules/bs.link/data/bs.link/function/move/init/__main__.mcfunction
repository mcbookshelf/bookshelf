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

data modify storage bs.link: move set value {x:0d,y:0d,z:0d,h:0f,v:0f}
scoreboard players operation #l bs.ctx = @s bs.link.to
scoreboard players set #r bs.ctx 0
execute in minecraft:overworld positioned as @s rotated as @s as B5-0-0-0-1 run function bs.link:utils/get_offset
execute if score #r bs.ctx matches 0 run return fail
return 1
