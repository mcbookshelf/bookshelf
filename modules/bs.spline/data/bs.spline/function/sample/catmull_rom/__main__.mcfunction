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

data modify storage bs.spline:catmull_rom in.points set from storage bs.spline:sample in.points
data modify storage bs.spline:sample out set value []
execute store result score #n bs.ctx run data get storage bs.spline:catmull_rom in.points
scoreboard players set #i bs.ctx 0
scoreboard players set #s bs.ctx 0
execute store result score #l bs.ctx run compute default integer bs.spline:_sample/last/catmull_rom
execute store result score #e bs.ctx run compute default integer bs.spline:_sample/next

execute if data storage bs.spline:catmull_rom in.points[0][2] run return run function bs.spline:sample/catmull_rom/3d
execute if data storage bs.spline:catmull_rom in.points[0][1] run return run function bs.spline:sample/catmull_rom/2d
function bs.spline:sample/catmull_rom/1d
