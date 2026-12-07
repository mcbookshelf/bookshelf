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

execute at @s positioned ~-2.5 ~-5.25 ~-3.75 run function #bs.position:get_relative.in {scale:100}

assert score @s bs.pos.x matches 250
assert score @s bs.pos.y matches 525
assert score @s bs.pos.z matches 375

data modify storage bs.position:get_relative in set value {scale:4}
execute at @s positioned ~2.5 ~5.25 ~3.75 run function #bs.position:get_relative
assert score @s bs.pos.x matches -10
assert score @s bs.pos.y matches -21
assert score @s bs.pos.z matches -15
