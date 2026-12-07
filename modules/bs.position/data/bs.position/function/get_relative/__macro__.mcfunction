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

execute summon minecraft:marker run function bs.position:utils/get_pos
data modify storage bs.position: x set from storage bs.position: pos[0]
data modify storage bs.position: y set from storage bs.position: pos[1]
data modify storage bs.position: z set from storage bs.position: pos[2]
execute in minecraft:overworld positioned as @s as B5-0-0-0-1 run function bs.position:utils/get_relative_pos with storage bs.position:

$execute store result score @s bs.pos.x run data get storage bs.position: rel[0] $(scale)
$execute store result score @s bs.pos.y run data get storage bs.position: rel[1] $(scale)
$execute store result score @s bs.pos.z run data get storage bs.position: rel[2] $(scale)
