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

execute if score #i bs.ctx >= #e bs.ctx if data storage bs.spline:catmull_rom in.points[4] run function bs.spline:sample/catmull_rom/next
data modify storage bs.spline:catmull_rom in.time set compute default float bs.spline:_sample/time
data modify storage bs.spline:sample out append value [0f,0f,0f]
data modify storage bs.spline:sample out[-1][0] set compute default float bs.spline:catmull_rom/x
data modify storage bs.spline:sample out[-1][1] set compute default float bs.spline:catmull_rom/y
data modify storage bs.spline:sample out[-1][2] set compute default float bs.spline:catmull_rom/z
scoreboard players add #i bs.ctx 1
execute if score #i bs.ctx <= #l bs.ctx run function bs.spline:sample/catmull_rom/3d
