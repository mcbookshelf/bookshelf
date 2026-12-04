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

summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.parent.linked_to"],NoGravity:1b}
summon minecraft:armor_stand ~.5 ~.2 ~.5 {Tags:["ward.link.child.linked_to"],NoGravity:1b}
execute as @n[tag=ward.link.child.linked_to] at @n[tag=ward.link.parent.linked_to] run function #bs.link:create_link

execute store result storage bs.link:linked_to in.id int 1 run scoreboard players get @n[tag=ward.link.parent.linked_to] bs.id
assert entity @n[tag=ward.link.child.linked_to,predicate=bs.link:linked_to]
assert not entity @n[tag=ward.link.parent.linked_to,predicate=bs.link:linked_to]
data modify storage bs.link:linked_to in.id set value -1
assert not entity @n[tag=ward.link.child.linked_to,predicate=bs.link:linked_to]

kill @n[tag=ward.link.parent.linked_to]
kill @n[tag=ward.link.child.linked_to]
