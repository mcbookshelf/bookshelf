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

forceload add 1084 1000
await loaded 1084 300 1000
summon minecraft:armor_stand 1084.0 300.0 1000.0 {Tags:["ward.link.parent.follow_pos_x"],NoGravity:1b,Rotation:[0f,0f]}
summon minecraft:armor_stand 1085.0 301.0 1002.0 {Tags:["ward.link.child.follow_pos_x"],NoGravity:1b,Rotation:[30.0f,10.0f]}
execute as @n[tag=ward.link.child.follow_pos_x] at @n[tag=ward.link.parent.follow_pos_x] run function #bs.link:create_link
tp @n[tag=ward.link.parent.follow_pos_x] 1084.5 300.25 999.25 40.0 20.0

execute as @n[tag=ward.link.child.follow_pos_x] run function #bs.link:follow_pos/x
execute positioned 1085.5 301.0 1002.0 run assert entity @n[tag=ward.link.child.follow_pos_x,distance=..0.002,y_rotation=29.99..30.01,x_rotation=9.99..10.01]

execute as @n[tag=ward.link.child.follow_pos_x] run function #bs.link:follow_pos/x
execute positioned 1085.5 301.0 1002.0 run assert entity @n[tag=ward.link.child.follow_pos_x,distance=..0.002,y_rotation=29.99..30.01,x_rotation=9.99..10.01]

kill @n[tag=ward.link.parent.follow_pos_x]
kill @n[tag=ward.link.child.follow_pos_x]
