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

summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.parent.at_parent"],NoGravity:1b}
summon minecraft:armor_stand ~.5 ~.3 ~.5 {Tags:["ward.link.lonely.at_parent"],NoGravity:1b}
execute positioned ~ ~-1 ~ run summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.child.at_parent"],NoGravity:1b}
execute as @n[tag=ward.link.child.at_parent] at @n[tag=ward.link.parent.at_parent] run function #bs.link:create_link

assert run execute as @n[tag=ward.link.child.at_parent] run function #bs.link:at_parent.in {run:"tag @n[tag=ward.link.parent.at_parent,distance=..0.01] add ward.link.checked.at_parent"}
assert entity @n[tag=ward.link.parent.at_parent,tag=ward.link.checked.at_parent]

tag @n[tag=ward.link.parent.at_parent] remove ward.link.checked.at_parent
data modify storage bs.link:at_parent in set value {run:"tag @n[tag=ward.link.parent.at_parent,distance=..0.01] add ward.link.checked.at_parent"}
assert run execute as @n[tag=ward.link.child.at_parent] run function #bs.link:at_parent
assert entity @n[tag=ward.link.parent.at_parent,tag=ward.link.checked.at_parent]

assert not run execute as @n[tag=ward.link.lonely.at_parent] run function #bs.link:at_parent.in {run:"say fail"}

kill @n[tag=ward.link.parent.at_parent]
kill @n[tag=ward.link.child.at_parent]
kill @n[tag=ward.link.lonely.at_parent]
