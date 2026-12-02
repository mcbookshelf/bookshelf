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

summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.equal.4"]}
scoreboard players set @n[tag=ward.id.equal.4] bs.id 4
summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.equal.5"]}
scoreboard players set @n[tag=ward.id.equal.5] bs.id 5
summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.equal.6"]}
scoreboard players set @n[tag=ward.id.equal.6] bs.id 6
summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.equal.none"]}

data modify storage bs.id:id_equal in set value {id:5}
assert not entity @n[tag=ward.id.equal.4,predicate=bs.id:id_equal]
assert entity @n[tag=ward.id.equal.5,predicate=bs.id:id_equal]
assert not entity @n[tag=ward.id.equal.6,predicate=bs.id:id_equal]
assert not entity @n[tag=ward.id.equal.none,predicate=bs.id:id_equal]

# The predicate reads the current input
data modify storage bs.id:id_equal in set value {id:6}
assert not entity @n[tag=ward.id.equal.4,predicate=bs.id:id_equal]
assert not entity @n[tag=ward.id.equal.5,predicate=bs.id:id_equal]
assert entity @n[tag=ward.id.equal.6,predicate=bs.id:id_equal]

kill @n[tag=ward.id.equal.4]
kill @n[tag=ward.id.equal.5]
kill @n[tag=ward.id.equal.6]
kill @n[tag=ward.id.equal.none]
