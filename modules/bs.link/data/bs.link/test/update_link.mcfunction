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

summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.parent.update"],NoGravity:1b}
summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.child.update"],NoGravity:1b}
execute as @n[tag=ward.link.child.update] at @n[tag=ward.link.parent.update] run function #bs.link:create_link

tp @n[tag=ward.link.child.update] ~1 ~.2 ~1.5 30 10
execute as @n[tag=ward.link.child.update] run assert function #bs.link:update_link
assert score @n[tag=ward.link.child.update] bs.link.rx matches 8190..8194
assert score @n[tag=ward.link.child.update] bs.link.ry matches 3274..3279
assert score @n[tag=ward.link.child.update] bs.link.rz matches 16382..16386
assert score @n[tag=ward.link.child.update] bs.link.lx matches 8190..8194
assert score @n[tag=ward.link.child.update] bs.link.ly matches 3274..3279
assert score @n[tag=ward.link.child.update] bs.link.lz matches 16382..16386
assert score @n[tag=ward.link.child.update] bs.link.lh matches 491518..491522
assert score @n[tag=ward.link.child.update] bs.link.lv matches 163838..163842

kill @n[tag=ward.link.parent.update]
execute as @n[tag=ward.link.child.update] run assert not function #bs.link:update_link

kill @n[tag=ward.link.child.update]
