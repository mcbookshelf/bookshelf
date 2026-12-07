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

summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.parent.remove"],NoGravity:1b}
summon minecraft:armor_stand ~.5 ~.2 ~.5 {Tags:["ward.link.child.remove"],NoGravity:1b}
summon minecraft:armor_stand ~.5 ~.4 ~.5 {Tags:["ward.link.grandchild.remove"],NoGravity:1b}

execute as @n[tag=ward.link.child.remove] at @n[tag=ward.link.parent.remove] run function #bs.link:create_link
execute as @n[tag=ward.link.grandchild.remove] at @n[tag=ward.link.child.remove] run function #bs.link:create_link
execute as @n[tag=ward.link.parent.remove] run function #bs.link:remove_link
assert not entity @n[tag=ward.link.child.remove,predicate=bs.link:has_link]
assert not entity @n[tag=ward.link.child.remove,scores={bs.link.rx=-2147483648..}]
assert not entity @n[tag=ward.link.grandchild.remove,predicate=bs.link:has_link]
assert entity @n[tag=ward.link.parent.remove,scores={bs.id=-2147483648..}]

execute as @n[tag=ward.link.child.remove] at @n[tag=ward.link.parent.remove] run function #bs.link:create_link
execute as @n[tag=ward.link.child.remove] run function #bs.link:remove_link
assert not entity @n[tag=ward.link.child.remove,predicate=bs.link:has_link]
assert not entity @n[tag=ward.link.child.remove,scores={bs.link.lv=-2147483648..}]

kill @n[tag=ward.link.parent.remove]
kill @n[tag=ward.link.child.remove]
kill @n[tag=ward.link.grandchild.remove]
