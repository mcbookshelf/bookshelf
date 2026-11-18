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

function #bs.spline:sample/bspline.in {points:[[-87.424, -23.744], [22.32, -55.673], [53.55, -50.365], [-79.17, -33.548], [-90.698, -29.994], [-70.837, 43.153]],step:.25}
assert result 9232..9236 run data get storage bs.spline:sample out[0][0] 1000
assert result -49469..-49465 run data get storage bs.spline:sample out[0][1] 1000
assert result 24178..24182 run data get storage bs.spline:sample out[1][0] 1000
assert result -51700..-51696 run data get storage bs.spline:sample out[1][1] 1000
assert result 32882..32886 run data get storage bs.spline:sample out[2][0] 1000
assert result -52005..-52001 run data get storage bs.spline:sample out[2][1] 1000
assert result 34008..34012 run data get storage bs.spline:sample out[3][0] 1000
assert result -50788..-50784 run data get storage bs.spline:sample out[3][1] 1000
assert result 26223..26227 run data get storage bs.spline:sample out[4][0] 1000
assert result -48449..-48445 run data get storage bs.spline:sample out[4][1] 1000
assert result 9156..9160 run data get storage bs.spline:sample out[5][0] 1000
assert result -45388..-45384 run data get storage bs.spline:sample out[5][1] 1000
assert result -13703..-13699 run data get storage bs.spline:sample out[6][0] 1000
assert result -41995..-41991 run data get storage bs.spline:sample out[6][1] 1000
assert result -37898..-37894 run data get storage bs.spline:sample out[7][0] 1000
assert result -38657..-38653 run data get storage bs.spline:sample out[7][1] 1000
assert result -58973..-58969 run data get storage bs.spline:sample out[8][0] 1000
assert result -35760..-35756 run data get storage bs.spline:sample out[8][1] 1000
assert result -73451..-73447 run data get storage bs.spline:sample out[9][0] 1000
assert result -33413..-33409 run data get storage bs.spline:sample out[9][1] 1000
assert result -81757..-81753 run data get storage bs.spline:sample out[10][0] 1000
assert result -30599..-30595 run data get storage bs.spline:sample out[10][1] 1000
assert result -85295..-85291 run data get storage bs.spline:sample out[11][0] 1000
assert result -26026..-26022 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/bspline.in {points:[[19.836, 13.735], [40.484, -34.911], [4.697, 7.609], [3.727, -75.611], [0.052, 75.466], [46.74, -90.519]],step:.25}
assert result 31076..31080 run data get storage bs.spline:sample out[0][0] 1000
assert result -19719..-19715 run data get storage bs.spline:sample out[0][1] 1000
assert result 27658..27662 run data get storage bs.spline:sample out[1][0] 1000
assert result -18200..-18196 run data get storage bs.spline:sample out[1][1] 1000
assert result 22138..22142 run data get storage bs.spline:sample out[2][0] 1000
assert result -14373..-14369 run data get storage bs.spline:sample out[2][1] 1000
assert result 15943..15947 run data get storage bs.spline:sample out[3][0] 1000
assert result -11627..-11623 run data get storage bs.spline:sample out[3][1] 1000
assert result 10498..10502 run data get storage bs.spline:sample out[4][0] 1000
assert result -13350..-13346 run data get storage bs.spline:sample out[4][1] 1000
assert result 6894..6898 run data get storage bs.spline:sample out[5][0] 1000
assert result -21429..-21425 run data get storage bs.spline:sample out[5][1] 1000
assert result 4879..4883 run data get storage bs.spline:sample out[6][0] 1000
assert result -31741..-31737 run data get storage bs.spline:sample out[6][1] 1000
assert result 3868..3872 run data get storage bs.spline:sample out[7][0] 1000
assert result -38661..-38657 run data get storage bs.spline:sample out[7][1] 1000
assert result 3274..3278 run data get storage bs.spline:sample out[8][0] 1000
assert result -36564..-36560 run data get storage bs.spline:sample out[8][1] 1000
assert result 2747..2751 run data get storage bs.spline:sample out[9][0] 1000
assert result -22195..-22191 run data get storage bs.spline:sample out[9][1] 1000
assert result 2880..2884 run data get storage bs.spline:sample out[10][0] 1000
assert result -1799..-1795 run data get storage bs.spline:sample out[10][1] 1000
assert result 4503..4507 run data get storage bs.spline:sample out[11][0] 1000
assert result 16011..16015 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/bspline.in {points:[[49.505, 96.561], [76.715, 19.445], [-1.945, -22.567], [-42.151, -57.998], [57.444, -18.19], [20.495, -19.567]],step:.25}
assert result 59068..59072 run data get storage bs.spline:sample out[0][0] 1000
assert result 25294..25298 run data get storage bs.spline:sample out[0][1] 1000
assert result 49704..49708 run data get storage bs.spline:sample out[1][0] 1000
assert result 11425..11429 run data get storage bs.spline:sample out[1][1] 1000
assert result 35979..35983 run data get storage bs.spline:sample out[2][0] 1000
assert result -695..-691 run data get storage bs.spline:sample out[2][1] 1000
assert result 20146..20150 run data get storage bs.spline:sample out[3][0] 1000
assert result -11512..-11508 run data get storage bs.spline:sample out[3][1] 1000
assert result 4462..4466 run data get storage bs.spline:sample out[4][0] 1000
assert result -21472..-21468 run data get storage bs.spline:sample out[4][1] 1000
assert result -8931..-8927 run data get storage bs.spline:sample out[5][0] 1000
assert result -30768..-30764 run data get storage bs.spline:sample out[5][1] 1000
assert result -18336..-18332 run data get storage bs.spline:sample out[6][0] 1000
assert result -38580..-38576 run data get storage bs.spline:sample out[6][1] 1000
assert result -22172..-22168 run data get storage bs.spline:sample out[7][0] 1000
assert result -43835..-43831 run data get storage bs.spline:sample out[7][1] 1000
assert result -18853..-18849 run data get storage bs.spline:sample out[8][0] 1000
assert result -45460..-45456 run data get storage bs.spline:sample out[8][1] 1000
assert result -7780..-7776 run data get storage bs.spline:sample out[9][0] 1000
assert result -42865..-42861 run data get storage bs.spline:sample out[9][1] 1000
assert result 7712..7716 run data get storage bs.spline:sample out[10][0] 1000
assert result -37387..-37383 run data get storage bs.spline:sample out[10][1] 1000
assert result 23307..23311 run data get storage bs.spline:sample out[11][0] 1000
assert result -30844..-30840 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/bspline.in {points:[[19.213, -29.911], [-8.093, -90.685], [73.042, 38.077], [30.536, 36.916], [61.515, 46.592], [78.875, 7.776]],step:.25}
assert result 9978..9982 run data get storage bs.spline:sample out[0][0] 1000
assert result -59098..-59094 run data get storage bs.spline:sample out[0][1] 1000
assert result 19492..19496 run data get storage bs.spline:sample out[1][0] 1000
assert result -45508..-45504 run data get storage bs.spline:sample out[1][1] 1000
assert result 32156..32160 run data get storage bs.spline:sample out[2][0] 1000
assert result -25064..-25060 run data get storage bs.spline:sample out[2][1] 1000
assert result 44345..44349 run data get storage bs.spline:sample out[3][0] 1000
assert result -2757..-2753 run data get storage bs.spline:sample out[3][1] 1000
assert result 52433..52437 run data get storage bs.spline:sample out[4][0] 1000
assert result 16421..16425 run data get storage bs.spline:sample out[4][1] 1000
assert result 53911..53915 run data get storage bs.spline:sample out[5][0] 1000
assert result 28678..28682 run data get storage bs.spline:sample out[5][1] 1000
assert result 50742..50746 run data get storage bs.spline:sample out[6][0] 1000
assert result 35014..35018 run data get storage bs.spline:sample out[6][1] 1000
assert result 46005..46009 run data get storage bs.spline:sample out[7][0] 1000
assert result 37628..37632 run data get storage bs.spline:sample out[7][1] 1000
assert result 42781..42785 run data get storage bs.spline:sample out[8][0] 1000
assert result 38720..38724 run data get storage bs.spline:sample out[8][1] 1000
assert result 43410..43414 run data get storage bs.spline:sample out[9][0] 1000
assert result 39969..39973 run data get storage bs.spline:sample out[9][1] 1000
assert result 47271..47275 run data get storage bs.spline:sample out[10][0] 1000
assert result 40968..40972 run data get storage bs.spline:sample out[10][1] 1000
assert result 53002..53006 run data get storage bs.spline:sample out[11][0] 1000
assert result 40790..40794 run data get storage bs.spline:sample out[11][1] 1000
