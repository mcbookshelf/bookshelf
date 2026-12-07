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
# @dummy

scoreboard players set @s bs.pos.x 0
scoreboard players set @s bs.pos.y 0
scoreboard players set @s bs.pos.z 1000

execute rotated -45 -35.265 run function #bs.position:convert/local_to_canonical

assert score @s bs.pos.x matches 576..578
assert score @s bs.pos.y matches 576..578
assert score @s bs.pos.z matches 576..578

scoreboard players set @s bs.pos.x 1000
scoreboard players set @s bs.pos.y 2000
scoreboard players set @s bs.pos.z -3000

execute rotated 35 -18 run function #bs.position:convert/local_to_canonical

assert score @s bs.pos.x matches 2809..2811
assert score @s bs.pos.y matches 974..976
assert score @s bs.pos.z matches -2271..-2269
