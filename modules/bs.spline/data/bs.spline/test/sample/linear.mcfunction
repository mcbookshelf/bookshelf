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

function #bs.spline:sample/linear.in {points:[[-20.703, -91.215], [-40.79, 39.149], [-98.795, -1.819], [79.645, 99.66], [-58.935, 14.929], [-96.406, 49.072]],step:.25}
assert result -20705..-20701 run data get storage bs.spline:sample out[0][0] 1000
assert result -91217..-91213 run data get storage bs.spline:sample out[0][1] 1000
assert result -25727..-25723 run data get storage bs.spline:sample out[1][0] 1000
assert result -58626..-58622 run data get storage bs.spline:sample out[1][1] 1000
assert result -30748..-30744 run data get storage bs.spline:sample out[2][0] 1000
assert result -26035..-26031 run data get storage bs.spline:sample out[2][1] 1000
assert result -35770..-35766 run data get storage bs.spline:sample out[3][0] 1000
assert result 6556..6560 run data get storage bs.spline:sample out[3][1] 1000
assert result -40792..-40788 run data get storage bs.spline:sample out[4][0] 1000
assert result 39147..39151 run data get storage bs.spline:sample out[4][1] 1000
assert result -55293..-55289 run data get storage bs.spline:sample out[5][0] 1000
assert result 28905..28909 run data get storage bs.spline:sample out[5][1] 1000
assert result -69795..-69791 run data get storage bs.spline:sample out[6][0] 1000
assert result 18663..18667 run data get storage bs.spline:sample out[6][1] 1000
assert result -84296..-84292 run data get storage bs.spline:sample out[7][0] 1000
assert result 8421..8425 run data get storage bs.spline:sample out[7][1] 1000
assert result -98797..-98793 run data get storage bs.spline:sample out[8][0] 1000
assert result -1821..-1817 run data get storage bs.spline:sample out[8][1] 1000
assert result -54187..-54183 run data get storage bs.spline:sample out[9][0] 1000
assert result 23549..23553 run data get storage bs.spline:sample out[9][1] 1000
assert result -9577..-9573 run data get storage bs.spline:sample out[10][0] 1000
assert result 48918..48922 run data get storage bs.spline:sample out[10][1] 1000
assert result 35033..35037 run data get storage bs.spline:sample out[11][0] 1000
assert result 74288..74292 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/linear.in {points:[[32.583, 43.741], [52.832, -27.932], [58.595, -61.35], [38.229, -18.474], [53.707, 29.533], [74.161, 38.678]],step:.25}
assert result 32581..32585 run data get storage bs.spline:sample out[0][0] 1000
assert result 43739..43743 run data get storage bs.spline:sample out[0][1] 1000
assert result 37643..37647 run data get storage bs.spline:sample out[1][0] 1000
assert result 25821..25825 run data get storage bs.spline:sample out[1][1] 1000
assert result 42705..42709 run data get storage bs.spline:sample out[2][0] 1000
assert result 7903..7907 run data get storage bs.spline:sample out[2][1] 1000
assert result 47768..47772 run data get storage bs.spline:sample out[3][0] 1000
assert result -10016..-10012 run data get storage bs.spline:sample out[3][1] 1000
assert result 52830..52834 run data get storage bs.spline:sample out[4][0] 1000
assert result -27934..-27930 run data get storage bs.spline:sample out[4][1] 1000
assert result 54271..54275 run data get storage bs.spline:sample out[5][0] 1000
assert result -36288..-36284 run data get storage bs.spline:sample out[5][1] 1000
assert result 55711..55715 run data get storage bs.spline:sample out[6][0] 1000
assert result -44643..-44639 run data get storage bs.spline:sample out[6][1] 1000
assert result 57152..57156 run data get storage bs.spline:sample out[7][0] 1000
assert result -52997..-52993 run data get storage bs.spline:sample out[7][1] 1000
assert result 58593..58597 run data get storage bs.spline:sample out[8][0] 1000
assert result -61352..-61348 run data get storage bs.spline:sample out[8][1] 1000
assert result 53502..53506 run data get storage bs.spline:sample out[9][0] 1000
assert result -50633..-50629 run data get storage bs.spline:sample out[9][1] 1000
assert result 48410..48414 run data get storage bs.spline:sample out[10][0] 1000
assert result -39914..-39910 run data get storage bs.spline:sample out[10][1] 1000
assert result 43318..43322 run data get storage bs.spline:sample out[11][0] 1000
assert result -29195..-29191 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/linear.in {points:[[-70.04, -20.427], [76.424, 90.853], [21.805, -94.0], [-72.353, -82.029], [-42.101, -12.821], [-47.571, 99.002]],step:.25}
assert result -70042..-70038 run data get storage bs.spline:sample out[0][0] 1000
assert result -20429..-20425 run data get storage bs.spline:sample out[0][1] 1000
assert result -33426..-33422 run data get storage bs.spline:sample out[1][0] 1000
assert result 7391..7395 run data get storage bs.spline:sample out[1][1] 1000
assert result 3190..3194 run data get storage bs.spline:sample out[2][0] 1000
assert result 35211..35215 run data get storage bs.spline:sample out[2][1] 1000
assert result 39806..39810 run data get storage bs.spline:sample out[3][0] 1000
assert result 63031..63035 run data get storage bs.spline:sample out[3][1] 1000
assert result 76422..76426 run data get storage bs.spline:sample out[4][0] 1000
assert result 90851..90855 run data get storage bs.spline:sample out[4][1] 1000
assert result 62767..62771 run data get storage bs.spline:sample out[5][0] 1000
assert result 44638..44642 run data get storage bs.spline:sample out[5][1] 1000
assert result 49113..49117 run data get storage bs.spline:sample out[6][0] 1000
assert result -1576..-1572 run data get storage bs.spline:sample out[6][1] 1000
assert result 35458..35462 run data get storage bs.spline:sample out[7][0] 1000
assert result -47789..-47785 run data get storage bs.spline:sample out[7][1] 1000
assert result 21803..21807 run data get storage bs.spline:sample out[8][0] 1000
assert result -94002..-93998 run data get storage bs.spline:sample out[8][1] 1000
assert result -1737..-1733 run data get storage bs.spline:sample out[9][0] 1000
assert result -91009..-91005 run data get storage bs.spline:sample out[9][1] 1000
assert result -25276..-25272 run data get storage bs.spline:sample out[10][0] 1000
assert result -88016..-88012 run data get storage bs.spline:sample out[10][1] 1000
assert result -48815..-48811 run data get storage bs.spline:sample out[11][0] 1000
assert result -85024..-85020 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/linear.in {points:[[51.069, 87.558], [59.058, 50.079], [22.561, -34.019], [-86.042, -70.912], [8.413, -31.279], [24.203, 41.355]],step:.25}
assert result 51067..51071 run data get storage bs.spline:sample out[0][0] 1000
assert result 87556..87560 run data get storage bs.spline:sample out[0][1] 1000
assert result 53064..53068 run data get storage bs.spline:sample out[1][0] 1000
assert result 78186..78190 run data get storage bs.spline:sample out[1][1] 1000
assert result 55062..55066 run data get storage bs.spline:sample out[2][0] 1000
assert result 68817..68821 run data get storage bs.spline:sample out[2][1] 1000
assert result 57059..57063 run data get storage bs.spline:sample out[3][0] 1000
assert result 59447..59451 run data get storage bs.spline:sample out[3][1] 1000
assert result 59056..59060 run data get storage bs.spline:sample out[4][0] 1000
assert result 50077..50081 run data get storage bs.spline:sample out[4][1] 1000
assert result 49932..49936 run data get storage bs.spline:sample out[5][0] 1000
assert result 29052..29056 run data get storage bs.spline:sample out[5][1] 1000
assert result 40807..40811 run data get storage bs.spline:sample out[6][0] 1000
assert result 8027..8031 run data get storage bs.spline:sample out[6][1] 1000
assert result 31683..31687 run data get storage bs.spline:sample out[7][0] 1000
assert result -12996..-12992 run data get storage bs.spline:sample out[7][1] 1000
assert result 22559..22563 run data get storage bs.spline:sample out[8][0] 1000
assert result -34021..-34017 run data get storage bs.spline:sample out[8][1] 1000
assert result -4592..-4588 run data get storage bs.spline:sample out[9][0] 1000
assert result -43244..-43240 run data get storage bs.spline:sample out[9][1] 1000
assert result -31743..-31739 run data get storage bs.spline:sample out[10][0] 1000
assert result -52468..-52464 run data get storage bs.spline:sample out[10][1] 1000
assert result -58893..-58889 run data get storage bs.spline:sample out[11][0] 1000
assert result -61691..-61687 run data get storage bs.spline:sample out[11][1] 1000
