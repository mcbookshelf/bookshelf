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

execute in minecraft:overworld run forceload add -30000000 1600
execute in minecraft:overworld unless entity B5-0-0-0-1 run summon minecraft:marker -30000000 0 1600 {UUID:[I;181,0,0,1],Tags:["bs.entity","bs.persistent","smithed.entity","smithed.strict"]}
execute in minecraft:overworld unless entity B5-0-0-0-2 run summon minecraft:text_display -30000000 0 1600 {UUID:[I;181,0,0,2],Tags:["bs.entity","bs.persistent","smithed.entity","smithed.strict"],view_range:0f,alignment:"center"}

scoreboard objectives add bs.const dummy [{text:"BS ",color:"dark_gray"},{text:"Constants",color:"aqua"}]
scoreboard objectives add bs.ctx dummy [{text:"BS ",color:"dark_gray"},{text:"Context",color:"aqua"}]
scoreboard objectives add bs.out dummy [{text:"BS ",color:"dark_gray"},{text:"Output",color:"aqua"}]

scoreboard objectives add bs.pos.x dummy [{text:"BS ",color:"dark_gray"},{text:"Position X",color:"aqua"}]
scoreboard objectives add bs.pos.y dummy [{text:"BS ",color:"dark_gray"},{text:"Position Y",color:"aqua"}]
scoreboard objectives add bs.pos.z dummy [{text:"BS ",color:"dark_gray"},{text:"Position Z",color:"aqua"}]
scoreboard objectives add bs.rot.h dummy [{text:"BS ",color:"dark_gray"},{text:"Rotation H",color:"aqua"}]
scoreboard objectives add bs.rot.v dummy [{text:"BS ",color:"dark_gray"},{text:"Rotation V",color:"aqua"}]

scoreboard players set 180 bs.const 180
scoreboard players set 360 bs.const 360
scoreboard players set 1000 bs.const 1000

data modify storage bs:data position.distance set value [0f,0f,0f,0f,0f,0f,0f,0f,0f,0f,0f,0f,0f,0f,0f,1f]
