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

scoreboard objectives add ward.id.give_id dummy
summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.first"]}
summon minecraft:marker ~.5 ~.5 ~.5 {Tags:["ward.id.second"]}

# Each call gives the next ID and returns it
execute store result score #first ward.id.give_id as @n[tag=ward.id.first] run function #bs.id:give_id
execute store result score #second ward.id.give_id as @n[tag=ward.id.second] run function #bs.id:give_id
assert score @n[tag=ward.id.first] bs.id = #first ward.id.give_id
assert score @n[tag=ward.id.second] bs.id = #second ward.id.give_id
scoreboard players add #first ward.id.give_id 1
assert score #second ward.id.give_id = #first ward.id.give_id
assert score #second ward.id.give_id matches 2..

# A new call replaces the previous ID
execute as @n[tag=ward.id.first] run function #bs.id:give_id
assert score @n[tag=ward.id.first] bs.id > @n[tag=ward.id.second] bs.id

# Each entity gets its own ID
execute as @e[tag=ward.id.first] run function #bs.id:give_id
execute as @e[tag=ward.id.second] run function #bs.id:give_id
assert score @n[tag=ward.id.second] bs.id > @n[tag=ward.id.first] bs.id

# Without an entity, the call fails
assert not function #bs.id:give_id

kill @n[tag=ward.id.first]
kill @n[tag=ward.id.second]
scoreboard objectives remove ward.id.give_id
