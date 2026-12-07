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

function #bs.spline:evaluate/hermite.in {points:[[-43.932, 72.139, -74.982], [-77.617, -33.806, -31.131], [40.541, -10.6, 47.612], [-56.689, 27.846, 63.36]],time:0.335}
assert result -19580..-19576 run data get storage bs.spline:evaluate out[0] 1000
assert result 31938..31942 run data get storage bs.spline:evaluate out[1] 1000
assert result -37607..-37603 run data get storage bs.spline:evaluate out[2] 1000

function #bs.spline:evaluate/hermite.in {points:[[-7.08, 39.521, 78.623], [88.289, -71.32, -67.473], [-3.736, -94.827, 63.278], [52.453, 15.963, 42.156]],time:0.541}
assert result -1883..-1879 run data get storage bs.spline:evaluate out[0] 1000
assert result -63416..-63412 run data get storage bs.spline:evaluate out[1] 1000
assert result 56193..56197 run data get storage bs.spline:evaluate out[2] 1000

function #bs.spline:evaluate/hermite.in {points:[[-95.867, 99.343, 50.901], [-65.046, 78.179, 56.082], [60.638, 86.245, -80.605], [53.162, 10.496, 86.664]],time:0.491}
assert result -14891..-14887 run data get storage bs.spline:evaluate out[0] 1000
assert result 99572..99576 run data get storage bs.spline:evaluate out[1] 1000
assert result -32945..-32941 run data get storage bs.spline:evaluate out[2] 1000

function #bs.spline:evaluate/hermite.in {points:[[-77.112, 5.973, 69.236], [-55.824, 51.12, -90.78], [98.377, -43.206, 50.107], [-86.718, 59.277, -22.569]],time:0.347}
assert result -10684..-10680 run data get storage bs.spline:evaluate out[0] 1000
assert result -9062..-9058 run data get storage bs.spline:evaluate out[1] 1000
assert result 45960..45964 run data get storage bs.spline:evaluate out[2] 1000

function #bs.spline:evaluate/hermite.in {points:[[32.673, -46.848, 94.262], [-10.238, -89.424, 28.131], [18.667, -98.166, -72.672], [-86.244, 75.308, 64.244]],time:0.928}
assert result 25171..25175 run data get storage bs.spline:evaluate out[0] 1000
assert result -108369..-108365 run data get storage bs.spline:evaluate out[1] 1000
assert result -79010..-79006 run data get storage bs.spline:evaluate out[2] 1000

function #bs.spline:evaluate/hermite.in {points:[[-51.789, 56.13, 8.463], [87.193, -14.746, 84.577], [-61.704, -82.943, -96.216], [-58.203, 9.125, 17.803]],time:0.595}
assert result -45082..-45078 run data get storage bs.spline:evaluate out[0] 1000
assert result -53106..-53102 run data get storage bs.spline:evaluate out[1] 1000
assert result -67535..-67531 run data get storage bs.spline:evaluate out[2] 1000

function #bs.spline:evaluate/hermite.in {points:[[4.016, -92.132, 89.9], [84.573, -12.81, -82.204], [-87.824, 88.474, -18.293], [80.09, 68.175, 30.907]],time:0.214}
assert result -2197..-2193 run data get storage bs.spline:evaluate out[0] 1000
assert result -59643..-59639 run data get storage bs.spline:evaluate out[1] 1000
assert result 52630..52634 run data get storage bs.spline:evaluate out[2] 1000

function #bs.spline:evaluate/hermite.in {points:[[67.941, -85.392, 31.145], [-13.543, -98.592, -38.838], [-59.351, 15.245, -95.393], [40.671, 58.543, 66.27]],time:0.292}
assert result 23752..23756 run data get storage bs.spline:evaluate out[0] 1000
assert result -69209..-69205 run data get storage bs.spline:evaluate out[1] 1000
assert result -14926..-14922 run data get storage bs.spline:evaluate out[2] 1000
