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

forceload add 1042 1000
await loaded 1042 300 1000
summon minecraft:armor_stand 1042.0 300.0 1000.0 {Tags:["ward.link.parent.move_invert"],NoGravity:1b,Rotation:[0f,0f]}
summon minecraft:armor_stand 1043.0 301.0 1002.0 {Tags:["ward.link.child.move_invert"],NoGravity:1b,Rotation:[30.0f,10.0f]}
execute as @n[tag=ward.link.child.move_invert] at @n[tag=ward.link.parent.move_invert] run function #bs.link:create_link
tp @n[tag=ward.link.parent.move_invert] 1042.5 300.25 999.25 40.0 20.0

execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/init
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/invert_x
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/invert_y
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/invert_z
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/invert_h
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/invert_v
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/apply
execute positioned 1042.5 300.75 1002.75 run assert entity @n[tag=ward.link.child.move_invert,distance=..0.002,y_rotation=-10.01..-9.99,x_rotation=-10.01..-9.99]

execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/init
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/invert_x
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/invert_y
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/invert_z
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/invert_h
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/invert_v
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/apply
execute positioned 1042.5 300.75 1002.75 run assert entity @n[tag=ward.link.child.move_invert,distance=..0.002,y_rotation=-10.01..-9.99,x_rotation=-10.01..-9.99]

kill @n[tag=ward.link.parent.move_invert]
execute as @n[tag=ward.link.child.move_invert] run function #bs.link:move/init
execute as @n[tag=ward.link.child.move_invert] run assert not function #bs.link:move/invert_x
execute as @n[tag=ward.link.child.move_invert] run assert not function #bs.link:move/invert_y
execute as @n[tag=ward.link.child.move_invert] run assert not function #bs.link:move/invert_z
execute as @n[tag=ward.link.child.move_invert] run assert not function #bs.link:move/invert_h
execute as @n[tag=ward.link.child.move_invert] run assert not function #bs.link:move/invert_v
execute as @n[tag=ward.link.child.move_invert] run assert not function #bs.link:move/apply
execute positioned 1042.5 300.75 1002.75 run assert entity @n[tag=ward.link.child.move_invert,distance=..0.002]

kill @n[tag=ward.link.child.move_invert]
