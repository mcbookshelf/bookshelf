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

summon minecraft:armor_stand ~.5 ~ ~.5 {Tags:["ward.link.parent.create"],NoGravity:1b,Rotation:[0f,0f]}
summon minecraft:armor_stand ~1 ~.2 ~1.5 {Tags:["ward.link.child.create"],NoGravity:1b,Rotation:[30f,10f]}

execute as @n[tag=ward.link.child.create] at @n[tag=ward.link.parent.create] run function #bs.link:create_link
assert entity @n[tag=ward.link.parent.create,scores={bs.id=-2147483648..}]
assert entity @n[tag=ward.link.child.create,predicate=bs.link:has_link]
assert score @n[tag=ward.link.child.create] bs.link.to = @n[tag=ward.link.parent.create] bs.id
assert score @n[tag=ward.link.child.create] bs.link.rx matches 8190..8194
assert score @n[tag=ward.link.child.create] bs.link.ry matches 3274..3279
assert score @n[tag=ward.link.child.create] bs.link.rz matches 16382..16386
assert score @n[tag=ward.link.child.create] bs.link.lx matches 8190..8194
assert score @n[tag=ward.link.child.create] bs.link.ly matches 3274..3279
assert score @n[tag=ward.link.child.create] bs.link.lz matches 16382..16386
assert score @n[tag=ward.link.child.create] bs.link.lh matches 491518..491522
assert score @n[tag=ward.link.child.create] bs.link.lv matches 163838..163842

execute store result score #c bs.ctx run scoreboard players get @n[tag=ward.link.parent.create] bs.id
tp @n[tag=ward.link.parent.create] ~.5 ~ ~.5 -90 0
execute as @n[tag=ward.link.child.create] at @n[tag=ward.link.parent.create] run function #bs.link:create_link
assert score @n[tag=ward.link.parent.create] bs.id = #c bs.ctx
assert score @n[tag=ward.link.child.create] bs.link.lx matches -16386..-16382
assert score @n[tag=ward.link.child.create] bs.link.lz matches 8190..8194
assert score @n[tag=ward.link.child.create] bs.link.lh matches 1966078..1966082

kill @n[tag=ward.link.parent.create]
kill @n[tag=ward.link.child.create]
