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

scoreboard players reset @s bs.link.to
scoreboard players reset @s bs.link.rx
scoreboard players reset @s bs.link.ry
scoreboard players reset @s bs.link.rz
scoreboard players reset @s bs.link.lx
scoreboard players reset @s bs.link.ly
scoreboard players reset @s bs.link.lz
scoreboard players reset @s bs.link.lh
scoreboard players reset @s bs.link.lv

scoreboard players operation #l bs.ctx = @s bs.id
execute if score @s bs.id matches -2147483648.. as @e[predicate=bs.link:_child] run function bs.link:remove_link/__main__
