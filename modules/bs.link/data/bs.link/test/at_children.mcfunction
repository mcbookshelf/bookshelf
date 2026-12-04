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

summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.parent.at_children"],NoGravity:1b}
summon minecraft:armor_stand ~.5 ~.3 ~.5 {Tags:["ward.link.lonely.at_children"],NoGravity:1b}
execute positioned ~ ~-1 ~ run summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.child.at_children"],NoGravity:1b}
execute as @n[tag=ward.link.child.at_children] at @n[tag=ward.link.parent.at_children] run function #bs.link:create_link

assert run execute as @n[tag=ward.link.parent.at_children] run function #bs.link:at_children.in {run:"tag @n[tag=ward.link.child.at_children,distance=..0.01] add ward.link.checked.at_children"}
assert entity @n[tag=ward.link.child.at_children,tag=ward.link.checked.at_children]

tag @n[tag=ward.link.child.at_children] remove ward.link.checked.at_children
data modify storage bs.link:at_children in set value {run:"tag @n[tag=ward.link.child.at_children,distance=..0.01] add ward.link.checked.at_children"}
assert run execute as @n[tag=ward.link.parent.at_children] run function #bs.link:at_children
assert entity @n[tag=ward.link.child.at_children,tag=ward.link.checked.at_children]

assert not run execute as @n[tag=ward.link.lonely.at_children] run function #bs.link:at_children.in {run:"say fail"}

kill @n[tag=ward.link.parent.at_children]
kill @n[tag=ward.link.child.at_children]
kill @n[tag=ward.link.lonely.at_children]
