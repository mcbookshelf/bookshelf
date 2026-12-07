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

data remove storage bs.spline:bezier in.points[0]
data remove storage bs.spline:bezier in.points[0]
data remove storage bs.spline:bezier in.points[0]
scoreboard players add #s bs.ctx 1
execute if score #s bs.ctx < #t bs.ctx if data storage bs.spline:bezier in.points[6] run return run function bs.spline:evaluate/bezier/skip
data modify storage bs.spline:bezier in.time set compute default float bs.spline:_evaluate/bezier
