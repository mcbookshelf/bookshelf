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

summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.parent.local"],NoGravity:1b,Rotation:[0f,0f]}
summon minecraft:armor_stand ~.5 ~ ~1.5 {Tags:["ward.link.child.local"],NoGravity:1b}
execute as @n[tag=ward.link.child.local] at @n[tag=ward.link.parent.local] run function #bs.link:create_link

tp @n[tag=ward.link.parent.local] ~.5 ~ ~.5 52 -12
execute as @n[tag=ward.link.child.local] run assert function #bs.link:follow_local_pos
execute as @n[tag=ward.link.parent.local] at @s positioned ^ ^ ^1 run assert entity @n[tag=ward.link.child.local,distance=..0.002]

kill @n[tag=ward.link.parent.local]
execute as @n[tag=ward.link.child.local] run assert not function #bs.link:follow_local_pos

kill @n[tag=ward.link.child.local]
