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

summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.parent.mirror"],NoGravity:1b,Rotation:[75f,12f]}
summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.child.mirror"],NoGravity:1b,Rotation:[0f,0f]}
execute as @n[tag=ward.link.child.mirror] at @n[tag=ward.link.parent.mirror] run function #bs.link:create_link

execute as @n[tag=ward.link.child.mirror] positioned ~.75 ~.25 ~.75 run assert function #bs.link:mirror_point
execute positioned ~1 ~.5 ~1 run assert entity @n[tag=ward.link.child.mirror,distance=..0.002,y_rotation=-105.01..-104.99,x_rotation=-12.01..-11.99]

kill @n[tag=ward.link.parent.mirror]
execute as @n[tag=ward.link.child.mirror] positioned ~.75 ~.25 ~.75 run assert not function #bs.link:mirror_point

kill @n[tag=ward.link.child.mirror]
