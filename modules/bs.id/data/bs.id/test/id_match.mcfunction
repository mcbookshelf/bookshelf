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

summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.match.1"]}
scoreboard players set @n[tag=ward.id.match.1] bs.id 1
summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.match.2"]}
scoreboard players set @n[tag=ward.id.match.2] bs.id 2
summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.match.3"]}
scoreboard players set @n[tag=ward.id.match.3] bs.id 3
summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.match.4"]}
scoreboard players set @n[tag=ward.id.match.4] bs.id 4
summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.match.5"]}
scoreboard players set @n[tag=ward.id.match.5] bs.id 5
summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.match.none"]}

data modify storage bs.id:id_match in set value {min:2,max:4}
assert not entity @n[tag=ward.id.match.1,predicate=bs.id:id_match]
assert entity @n[tag=ward.id.match.2,predicate=bs.id:id_match]
assert entity @n[tag=ward.id.match.3,predicate=bs.id:id_match]
assert entity @n[tag=ward.id.match.4,predicate=bs.id:id_match]
assert not entity @n[tag=ward.id.match.5,predicate=bs.id:id_match]
assert not entity @n[tag=ward.id.match.none,predicate=bs.id:id_match]

# A range of one ID matches only that ID
data modify storage bs.id:id_match in set value {min:3,max:3}
assert not entity @n[tag=ward.id.match.2,predicate=bs.id:id_match]
assert entity @n[tag=ward.id.match.3,predicate=bs.id:id_match]
assert not entity @n[tag=ward.id.match.4,predicate=bs.id:id_match]

kill @n[tag=ward.id.match.1]
kill @n[tag=ward.id.match.2]
kill @n[tag=ward.id.match.3]
kill @n[tag=ward.id.match.4]
kill @n[tag=ward.id.match.5]
kill @n[tag=ward.id.match.none]
