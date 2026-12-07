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

data modify storage bs.spline:catmull_rom in set from storage bs.spline:evaluate in
execute store result score #t bs.ctx run data get storage bs.spline:catmull_rom in.time
scoreboard players set #s bs.ctx 0
execute if score #t bs.ctx matches 1.. if data storage bs.spline:catmull_rom in.points[4] run function bs.spline:evaluate/catmull_rom/skip

execute if data storage bs.spline:catmull_rom in.points[0][2] run return run function bs.spline:evaluate/catmull_rom/3d
execute if data storage bs.spline:catmull_rom in.points[0][1] run return run function bs.spline:evaluate/catmull_rom/2d
data modify storage bs.spline:evaluate out set value [0f]
data modify storage bs.spline:evaluate out[0] set compute default float bs.spline:catmull_rom/x
