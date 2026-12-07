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

forceload add 1060 1000
await loaded 1060 300 1000
summon minecraft:armor_stand 1060.0 300.0 1000.0 {Tags:["ward.link.parent.mirror_plane_y"],NoGravity:1b,Rotation:[0f,0f]}
summon minecraft:armor_stand 1061.0 301.0 1002.0 {Tags:["ward.link.child.mirror_plane_y"],NoGravity:1b,Rotation:[30.0f,10.0f]}
execute as @n[tag=ward.link.child.mirror_plane_y] at @n[tag=ward.link.parent.mirror_plane_y] run function #bs.link:create_link
tp @n[tag=ward.link.parent.mirror_plane_y] 1060.5 300.25 999.25 40.0 20.0

execute as @n[tag=ward.link.child.mirror_plane_y] run function #bs.link:mirror_plane/y
execute positioned 1061.5 300.75 1001.25 run assert entity @n[tag=ward.link.child.mirror_plane_y,distance=..0.002,y_rotation=69.99..70.01,x_rotation=-10.01..-9.99]

execute as @n[tag=ward.link.child.mirror_plane_y] run function #bs.link:mirror_plane/y
execute positioned 1061.5 300.75 1001.25 run assert entity @n[tag=ward.link.child.mirror_plane_y,distance=..0.002,y_rotation=69.99..70.01,x_rotation=-10.01..-9.99]

kill @n[tag=ward.link.parent.mirror_plane_y]
kill @n[tag=ward.link.child.mirror_plane_y]
