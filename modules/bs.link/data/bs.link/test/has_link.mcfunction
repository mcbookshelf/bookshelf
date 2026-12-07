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

summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.parent.has_link"],NoGravity:1b}
summon minecraft:armor_stand ~.5 ~.2 ~.5 {Tags:["ward.link.child.has_link"],NoGravity:1b}
assert not entity @n[tag=ward.link.child.has_link,predicate=bs.link:has_link]
execute as @n[tag=ward.link.child.has_link] at @n[tag=ward.link.parent.has_link] run function #bs.link:create_link
assert entity @n[tag=ward.link.child.has_link,predicate=bs.link:has_link]
assert not entity @n[tag=ward.link.parent.has_link,predicate=bs.link:has_link]

kill @n[tag=ward.link.parent.has_link]
kill @n[tag=ward.link.child.has_link]
