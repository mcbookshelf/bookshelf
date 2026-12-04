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

scoreboard players operation #l bs.ctx = @s bs.link.to
scoreboard players set #r bs.ctx 0
execute in minecraft:overworld positioned as @s rotated as @s as B5-0-0-0-1 run function bs.link:utils/get_offset
execute if score #r bs.ctx matches 0 run return fail
execute store result score @s bs.link.rx run data get storage bs.link: c.Pos[0] 16384
execute store result score @s bs.link.ry run data get storage bs.link: c.Pos[1] 16384
execute store result score @s bs.link.rz run data get storage bs.link: c.Pos[2] 16384
execute store result score @s bs.link.lx run compute default float bs.link:_update_link/x 16384
execute store result score @s bs.link.ly run compute default float bs.link:_update_link/y 16384
execute store result score @s bs.link.lz run compute default float bs.link:_update_link/z 16384
execute store result score @s bs.link.lh run compute default float {type:sub,left:{type:storage,storage:"bs.link:",path:"c.Rotation[0]"},right:{type:storage,storage:"bs.link:",path:"p.Rotation[0]"}} 16384
execute store result score @s bs.link.lv run compute default float {type:sub,left:{type:storage,storage:"bs.link:",path:"c.Rotation[1]"},right:{type:storage,storage:"bs.link:",path:"p.Rotation[1]"}} 16384
return 1
