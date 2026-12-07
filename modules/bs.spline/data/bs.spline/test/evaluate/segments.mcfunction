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

function #bs.spline:evaluate/bezier.in {points:[[0],[10],[-10],[5],[20],[0],[8]],time:0}
assert result -1..1 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/bezier.in {points:[[0],[10],[-10],[5],[20],[0],[8]],time:1.25}
assert result 10671..10673 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/bezier.in {points:[[0],[10],[-10],[5],[20],[0],[8]],time:2}
assert result 7999..8001 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/bspline.in {points:[[0],[10],[-10],[5],[20]],time:0}
assert result 4999..5001 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/bspline.in {points:[[0],[10],[-10],[5],[20]],time:1.25}
assert result -3790..-3788 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/bspline.in {points:[[0],[10],[-10],[5],[20]],time:2}
assert result 4999..5001 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/catmull_rom.in {points:[[0],[10],[-10],[5],[20]],time:0}
assert result 9999..10001 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/catmull_rom.in {points:[[0],[10],[-10],[5],[20]],time:1.25}
assert result -8712..-8710 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/catmull_rom.in {points:[[0],[10],[-10],[5],[20]],time:2}
assert result 4999..5001 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/hermite.in {points:[[0],[10],[-10],[5],[20],[0]],time:0}
assert result -1..1 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/hermite.in {points:[[0],[10],[-10],[5],[20],[0]],time:1.25}
assert result -2267..-2265 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/hermite.in {points:[[0],[10],[-10],[5],[20],[0]],time:2}
assert result 19999..20001 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/linear.in {points:[[0],[10],[-10]],time:0}
assert result -1..1 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/linear.in {points:[[0],[10],[-10]],time:1.25}
assert result 4999..5001 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/linear.in {points:[[0],[10],[-10]],time:2}
assert result -10001..-9999 run data get storage bs.spline:evaluate out[0] 1000

function #bs.spline:evaluate/linear.in {points:[[30000.5,64,-30000.5],[30001.5,64,-30001.5]],time:0.5}
assert data storage bs.spline:evaluate {out:[30001.0f,64.0f,-30001.0f]}

function #bs.spline:evaluate/bezier.in {points:[[0],[10],[-10],[5],[20],[0],[8],[3],[-4],[6]],time:2.5}
assert result 1373..1377 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/bspline.in {points:[[0],[10],[-10],[5],[20],[0]],time:2.5}
assert result 11769..11773 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/catmull_rom.in {points:[[0],[10],[-10],[5],[20],[0]],time:2.5}
assert result 14686..14690 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/hermite.in {points:[[0],[10],[-10],[5],[20],[0],[8],[3]],time:2.5}
assert result 12123..12127 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/linear.in {points:[[0],[10],[-10],[5]],time:2.5}
assert result -2502..-2498 run data get storage bs.spline:evaluate out[0] 1000
