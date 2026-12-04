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

execute store success score #r bs.ctx positioned as @n[predicate=bs.link:_parent,sort=arbitrary] rotated as @n[predicate=bs.link:_parent,sort=arbitrary] run tp @s ~ ~ ~ ~ ~
execute if score #r bs.ctx matches 0 run return fail
data modify storage bs.link: p set from entity @s
data modify storage bs.link: x set from storage bs.link: p.Pos[0]
data modify storage bs.link: y set from storage bs.link: p.Pos[1]
data modify storage bs.link: z set from storage bs.link: p.Pos[2]
tp @s ~ ~ ~ ~ ~
execute rotated 180 90 run function bs.link:utils/tp_relative with storage bs.link:
data modify storage bs.link: c set from entity @s
tp @s -30000000 0 1600
