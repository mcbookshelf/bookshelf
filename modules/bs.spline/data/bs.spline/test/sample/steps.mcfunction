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

function #bs.spline:sample/linear.in {points:[[0],[1],[2],[3],[4],[5],[6],[7]],step:0.1}
assert result 71 run data get storage bs.spline:sample out
assert result 6999..7001 run data get storage bs.spline:sample out[-1][0] 1000
assert result 2999..3001 run data get storage bs.spline:sample out[30][0] 1000

function #bs.spline:sample/bezier.in {points:[[0],[10],[20],[30]],step:0.3}
assert result 4 run data get storage bs.spline:sample out
assert result 26999..27001 run data get storage bs.spline:sample out[-1][0] 1000
