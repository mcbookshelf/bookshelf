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

function #bs.spline:sample/catmull_rom.in {points:[[28.252, 39.112], [69.669, -39.269], [-69.043, -72.749], [96.654, 54.11], [-75.561, -27.302], [-54.375, 26.465]],step:.25}
assert result 69667..69671 run data get storage bs.spline:sample out[0][0] 1000
assert result -39271..-39267 run data get storage bs.spline:sample out[0][1] 1000
assert result 40520..40524 run data get storage bs.spline:sample out[1][0] 1000
assert result -54556..-54552 run data get storage bs.spline:sample out[1][1] 1000
assert result -7457..-7453 run data get storage bs.spline:sample out[2][0] 1000
assert result -68839..-68835 run data get storage bs.spline:sample out[2][1] 1000
assert result -51549..-51545 run data get storage bs.spline:sample out[3][0] 1000
assert result -76707..-76703 run data get storage bs.spline:sample out[3][1] 1000
assert result -69045..-69041 run data get storage bs.spline:sample out[4][0] 1000
assert result -72751..-72747 run data get storage bs.spline:sample out[4][1] 1000
assert result -41105..-41101 run data get storage bs.spline:sample out[5][0] 1000
assert result -47429..-47425 run data get storage bs.spline:sample out[5][1] 1000
assert result 15897..15901 run data get storage bs.spline:sample out[6][0] 1000
assert result -6326..-6322 run data get storage bs.spline:sample out[6][1] 1000
assert result 71853..71857 run data get storage bs.spline:sample out[7][0] 1000
assert result 33279..33283 run data get storage bs.spline:sample out[7][1] 1000
assert result 96652..96656 run data get storage bs.spline:sample out[8][0] 1000
assert result 54108..54112 run data get storage bs.spline:sample out[8][1] 1000
assert result 72825..72829 run data get storage bs.spline:sample out[9][0] 1000
assert result 45231..45235 run data get storage bs.spline:sample out[9][1] 1000
assert result 19576..19580 run data get storage bs.spline:sample out[10][0] 1000
assert result 17970..17974 run data get storage bs.spline:sample out[10][1] 1000
assert result -38188..-38184 run data get storage bs.spline:sample out[11][0] 1000
assert result -11574..-11570 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/catmull_rom.in {points:[[-52.574, 63.379], [-74.566, -1.011], [-90.112, -5.845], [-80.108, -27.195], [45.974, 68.397], [-54.322, 56.472]],step:.25}
assert result -74568..-74564 run data get storage bs.spline:sample out[0][0] 1000
assert result -1012..-1008 run data get storage bs.spline:sample out[0][1] 1000
assert result -79507..-79503 run data get storage bs.spline:sample out[1][0] 1000
assert result -6022..-6018 run data get storage bs.spline:sample out[1][1] 1000
assert result -84341..-84337 run data get storage bs.spline:sample out[2][0] 1000
assert result -6120..-6116 run data get storage bs.spline:sample out[2][1] 1000
assert result -88175..-88171 run data get storage bs.spline:sample out[3][0] 1000
assert result -4873..-4869 run data get storage bs.spline:sample out[3][1] 1000
assert result -90114..-90110 run data get storage bs.spline:sample out[4][0] 1000
assert result -5847..-5843 run data get storage bs.spline:sample out[4][1] 1000
assert result -92130..-92126 run data get storage bs.spline:sample out[5][0] 1000
assert result -12764..-12760 run data get storage bs.spline:sample out[5][1] 1000
assert result -93964..-93960 run data get storage bs.spline:sample out[6][0] 1000
assert result -22799..-22795 run data get storage bs.spline:sample out[6][1] 1000
assert result -91372..-91368 run data get storage bs.spline:sample out[7][0] 1000
assert result -29695..-29691 run data get storage bs.spline:sample out[7][1] 1000
assert result -80110..-80106 run data get storage bs.spline:sample out[8][0] 1000
assert result -27197..-27193 run data get storage bs.spline:sample out[8][1] 1000
assert result -51446..-51442 run data get storage bs.spline:sample out[9][0] 1000
assert result -9002..-8998 run data get storage bs.spline:sample out[9][1] 1000
assert result -10175..-10171 run data get storage bs.spline:sample out[10][0] 1000
assert result 20010..20014 run data get storage bs.spline:sample out[10][1] 1000
assert result 27648..27652 run data get storage bs.spline:sample out[11][0] 1000
assert result 49316..49320 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/catmull_rom.in {points:[[93.697, 71.881], [-28.393, -69.96], [22.631, -34.923], [-76.37, -1.071], [-45.94, 81.636], [91.931, -47.389]],step:.25}
assert result -28395..-28391 run data get storage bs.spline:sample out[0][0] 1000
assert result -69962..-69958 run data get storage bs.spline:sample out[0][1] 1000
assert result -24295..-24291 run data get storage bs.spline:sample out[1][0] 1000
assert result -73612..-73608 run data get storage bs.spline:sample out[1][1] 1000
assert result -4326..-4322 run data get storage bs.spline:sample out[2][0] 1000
assert result -63424..-63420 run data get storage bs.spline:sample out[2][1] 1000
assert result 16364..16368 run data get storage bs.spline:sample out[3][0] 1000
assert result -47747..-47743 run data get storage bs.spline:sample out[3][1] 1000
assert result 22629..22633 run data get storage bs.spline:sample out[4][0] 1000
assert result -34925..-34921 run data get storage bs.spline:sample out[4][1] 1000
assert result 5394..5398 run data get storage bs.spline:sample out[5][0] 1000
assert result -27524..-27520 run data get storage bs.spline:sample out[5][1] 1000
assert result -25584..-25580 run data get storage bs.spline:sample out[6][0] 1000
assert result -20978..-20974 run data get storage bs.spline:sample out[6][1] 1000
assert result -57206..-57202 run data get storage bs.spline:sample out[7][0] 1000
assert result -12943..-12939 run data get storage bs.spline:sample out[7][1] 1000
assert result -76372..-76368 run data get storage bs.spline:sample out[8][0] 1000
assert result -1073..-1069 run data get storage bs.spline:sample out[8][1] 1000
assert result -80383..-80379 run data get storage bs.spline:sample out[9][0] 1000
assert result 21131..21135 run data get storage bs.spline:sample out[9][1] 1000
assert result -75962..-75958 run data get storage bs.spline:sample out[10][0] 1000
assert result 50460..50464 run data get storage bs.spline:sample out[10][1] 1000
assert result -64137..-64133 run data get storage bs.spline:sample out[11][0] 1000
assert result 74700..74704 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/catmull_rom.in {points:[[-34.374, 62.225], [26.113, 7.634], [-4.569, -32.73], [-23.737, -94.98], [-98.451, 38.492], [76.454, 66.023]],step:.25}
assert result 26111..26115 run data get storage bs.spline:sample out[0][0] 1000
assert result 7632..7636 run data get storage bs.spline:sample out[0][1] 1000
assert result 24581..24585 run data get storage bs.spline:sample out[1][0] 1000
assert result -2946..-2942 run data get storage bs.spline:sample out[1][1] 1000
assert result 15748..15752 run data get storage bs.spline:sample out[2][0] 1000
assert result -12071..-12067 run data get storage bs.spline:sample out[2][1] 1000
assert result 4427..4431 run data get storage bs.spline:sample out[3][0] 1000
assert result -21436..-21432 run data get storage bs.spline:sample out[3][1] 1000
assert result -4571..-4567 run data get storage bs.spline:sample out[4][0] 1000
assert result -32731..-32727 run data get storage bs.spline:sample out[4][1] 1000
assert result -8871..-8867 run data get storage bs.spline:sample out[5][0] 1000
assert result -51343..-51339 run data get storage bs.spline:sample out[5][1] 1000
assert result -11403..-11399 run data get storage bs.spline:sample out[6][0] 1000
assert result -74722..-74718 run data get storage bs.spline:sample out[6][1] 1000
assert result -15311..-15307 run data get storage bs.spline:sample out[7][0] 1000
assert result -92668..-92664 run data get storage bs.spline:sample out[7][1] 1000
assert result -23739..-23735 run data get storage bs.spline:sample out[8][0] 1000
assert result -94982..-94978 run data get storage bs.spline:sample out[8][1] 1000
assert result -44362..-44358 run data get storage bs.spline:sample out[9][0] 1000
assert result -72893..-72889 run data get storage bs.spline:sample out[9][1] 1000
assert result -73226..-73222 run data get storage bs.spline:sample out[10][0] 1000
assert result -33857..-33853 run data get storage bs.spline:sample out[10][1] 1000
assert result -96024..-96020 run data get storage bs.spline:sample out[11][0] 1000
assert result 7984..7988 run data get storage bs.spline:sample out[11][1] 1000
