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

# Long jumping goats, told by their box no longer reaching their height, are scaled by 0.7
summon minecraft:goat ~ ~ ~ {Tags:["ward.hitbox.goat"]}
scoreboard players set #s bs.ctx 1000000
data modify storage bs.hitbox:get_entity out set value [[0f,0f,0f,0f,1.3f,0f,1f]]
data modify storage bs.hitbox: i set value 1.3f
execute as @n[tag=ward.hitbox.goat] run function bs.hitbox:get_entity/registry/goat/long_jump with storage bs.hitbox:
assert score #s bs.ctx matches 1000000
assert result 1299..1300 run data get storage bs.hitbox:get_entity out[0][4] 1000
data modify storage bs.hitbox: i set value 5f
execute as @n[tag=ward.hitbox.goat] run function bs.hitbox:get_entity/registry/goat/long_jump with storage bs.hitbox:
assert score #s bs.ctx matches 700000
assert result 909..910 run data get storage bs.hitbox:get_entity out[0][4] 1000
