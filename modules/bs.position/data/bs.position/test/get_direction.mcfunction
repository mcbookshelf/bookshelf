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

execute at @s rotated 35 -18 run function #bs.position:get_direction.in {scale:1000}

assert score @s bs.pos.x matches -546..-544
assert score @s bs.pos.y matches 308..310
assert score @s bs.pos.z matches 778..780

data modify storage bs.position:get_direction in set value {scale:16}
execute rotated 90 0 run function #bs.position:get_direction
assert score @s bs.pos.x matches -16
assert score @s bs.pos.y matches -1..0
assert score @s bs.pos.z matches -1..0
