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

$execute store result storage bs.position: x double $(scale) run scoreboard players get @s bs.pos.x
$execute store result storage bs.position: y double $(scale) run scoreboard players get @s bs.pos.y
$execute store result storage bs.position: z double $(scale) run scoreboard players get @s bs.pos.z
$execute store result storage bs.position: h double $(scale) run scoreboard players get @s bs.rot.h
$execute store result storage bs.position: v double $(scale) run scoreboard players get @s bs.rot.v

execute at @s positioned 0.0 0.0 0.0 run function bs.position:set_pos_and_rot/run with storage bs.position:
