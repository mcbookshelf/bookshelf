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

function #bs.spline:sample/hermite.in {points:[[-44.473, 30.931], [-24.736, -64.889], [-55.897, -91.783], [54.103, 96.382], [85.813, -48.404], [1.632, -75.546], [15.701, 49.709], [11.512, 80.437]],step:.25}
assert result -44475..-44471 run data get storage bs.spline:sample out[0][0] 1000
assert result 30929..30933 run data get storage bs.spline:sample out[0][1] 1000
assert result -48641..-48637 run data get storage bs.spline:sample out[1][0] 1000
assert result -10540..-10536 run data get storage bs.spline:sample out[1][1] 1000
assert result -61470..-61466 run data get storage bs.spline:sample out[2][0] 1000
assert result -65926..-65922 run data get storage bs.spline:sample out[2][1] 1000
assert result -68658..-68654 run data get storage bs.spline:sample out[3][0] 1000
assert result -103563..-103559 run data get storage bs.spline:sample out[3][1] 1000
assert result -55899..-55895 run data get storage bs.spline:sample out[4][0] 1000
assert result -91785..-91781 run data get storage bs.spline:sample out[4][1] 1000
assert result -14342..-14338 run data get storage bs.spline:sample out[5][0] 1000
assert result -57274..-57270 run data get storage bs.spline:sample out[5][1] 1000
assert result 39229..39233 run data get storage bs.spline:sample out[6][0] 1000
assert result -43182..-43178 run data get storage bs.spline:sample out[6][1] 1000
assert result 80663..80667 run data get storage bs.spline:sample out[7][0] 1000
assert result -42547..-42543 run data get storage bs.spline:sample out[7][1] 1000
assert result 85811..85815 run data get storage bs.spline:sample out[8][0] 1000
assert result -48406..-48402 run data get storage bs.spline:sample out[8][1] 1000
assert result 63214..63218 run data get storage bs.spline:sample out[9][0] 1000
assert result -38333..-38329 run data get storage bs.spline:sample out[9][1] 1000
assert result 40756..40760 run data get storage bs.spline:sample out[10][0] 1000
assert result -6583..-6579 run data get storage bs.spline:sample out[10][1] 1000
assert result 23297..23301 run data get storage bs.spline:sample out[11][0] 1000
assert result 28783..28787 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/hermite.in {points:[[1.13, 83.926], [-72.7, -24.102], [43.599, 63.22], [-50.133, 41.113], [55.251, -45.043], [-23.4, -43.205], [-21.342, 12.283], [-38.339, 52.297]],step:.25}
assert result 1128..1132 run data get storage bs.spline:sample out[0][0] 1000
assert result 83924..83928 run data get storage bs.spline:sample out[0][1] 1000
assert result 1775..1779 run data get storage bs.spline:sample out[1][0] 1000
assert result 66534..66538 run data get storage bs.spline:sample out[1][1] 1000
assert result 24850..24854 run data get storage bs.spline:sample out[2][0] 1000
assert result 62831..62835 run data get storage bs.spline:sample out[2][1] 1000
assert result 46681..46685 run data get storage bs.spline:sample out[3][0] 1000
assert result 64498..64502 run data get storage bs.spline:sample out[3][1] 1000
assert result 43597..43601 run data get storage bs.spline:sample out[4][0] 1000
assert result 63218..63222 run data get storage bs.spline:sample out[4][1] 1000
assert result 35923..35927 run data get storage bs.spline:sample out[5][0] 1000
assert result 43107..43111 run data get storage bs.spline:sample out[5][1] 1000
assert result 47538..47542 run data get storage bs.spline:sample out[6][0] 1000
assert result 6093..6097 run data get storage bs.spline:sample out[6][1] 1000
assert result 60095..60099 run data get storage bs.spline:sample out[7][0] 1000
assert result -29424..-29420 run data get storage bs.spline:sample out[7][1] 1000
assert result 55249..55253 run data get storage bs.spline:sample out[8][0] 1000
assert result -45045..-45041 run data get storage bs.spline:sample out[8][1] 1000
assert result 33018..33022 run data get storage bs.spline:sample out[9][0] 1000
assert result -37705..-37701 run data get storage bs.spline:sample out[9][1] 1000
assert result 9246..9250 run data get storage bs.spline:sample out[10][0] 1000
assert result -21154..-21150 run data get storage bs.spline:sample out[10][1] 1000
assert result -10673..-10669 run data get storage bs.spline:sample out[11][0] 1000
assert result -2217..-2213 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/hermite.in {points:[[73.338, 86.065], [-60.156, 41.997], [-37.66, 13.294], [79.89, 51.796], [16.272, 46.72], [91.285, -87.879], [65.432, -75.614], [92.079, -32.071]],step:.25}
assert result 73336..73340 run data get storage bs.spline:sample out[0][0] 1000
assert result 86063..86067 run data get storage bs.spline:sample out[0][1] 1000
assert result 31710..31714 run data get storage bs.spline:sample out[1][0] 1000
assert result 66691..66695 run data get storage bs.spline:sample out[1][1] 1000
assert result -13543..-13539 run data get storage bs.spline:sample out[2][0] 1000
assert result 39356..39360 run data get storage bs.spline:sample out[2][1] 1000
assert result -43107..-43103 run data get storage bs.spline:sample out[3][0] 1000
assert result 17182..17186 run data get storage bs.spline:sample out[3][1] 1000
assert result -37662..-37658 run data get storage bs.spline:sample out[4][0] 1000
assert result 13292..13296 run data get storage bs.spline:sample out[4][1] 1000
assert result -16221..-16217 run data get storage bs.spline:sample out[5][0] 1000
assert result 30238..30242 run data get storage bs.spline:sample out[5][1] 1000
assert result -5379..-5375 run data get storage bs.spline:sample out[6][0] 1000
assert result 51643..51647 run data get storage bs.spline:sample out[6][1] 1000
assert result 2805..2809 run data get storage bs.spline:sample out[7][0] 1000
assert result 62228..62232 run data get storage bs.spline:sample out[7][1] 1000
assert result 16269..16273 run data get storage bs.spline:sample out[8][0] 1000
assert result 46718..46722 run data get storage bs.spline:sample out[8][1] 1000
assert result 33251..33255 run data get storage bs.spline:sample out[9][0] 1000
assert result 6634..6638 run data get storage bs.spline:sample out[9][1] 1000
assert result 46896..46900 run data get storage bs.spline:sample out[10][0] 1000
assert result -36717..-36713 run data get storage bs.spline:sample out[10][1] 1000
assert result 57518..57522 run data get storage bs.spline:sample out[11][0] 1000
assert result -68934..-68930 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/hermite.in {points:[[9.151, -41.306], [-33.778, -15.11], [51.777, -32.543], [2.366, 45.125], [93.246, -74.537], [-3.944, -35.802], [17.472, -99.919], [-92.82, -97.843]],step:.25}
assert result 9149..9153 run data get storage bs.spline:sample out[0][0] 1000
assert result -41308..-41304 run data get storage bs.spline:sample out[0][1] 1000
assert result 12089..12093 run data get storage bs.spline:sample out[1][0] 1000
assert result -39896..-39892 run data get storage bs.spline:sample out[1][1] 1000
assert result 31272..31276 run data get storage bs.spline:sample out[2][0] 1000
assert result -43360..-43356 run data get storage bs.spline:sample out[2][1] 1000
assert result 50051..50055 run data get storage bs.spline:sample out[3][0] 1000
assert result -43608..-43604 run data get storage bs.spline:sample out[3][1] 1000
assert result 51775..51779 run data get storage bs.spline:sample out[4][0] 1000
assert result -32545..-32541 run data get storage bs.spline:sample out[4][1] 1000
assert result 55862..55866 run data get storage bs.spline:sample out[5][0] 1000
assert result -30000..-29996 run data get storage bs.spline:sample out[5][1] 1000
assert result 78482..78486 run data get storage bs.spline:sample out[6][0] 1000
assert result -48675..-48671 run data get storage bs.spline:sample out[6][1] 1000
assert result 98116..98120 run data get storage bs.spline:sample out[7][0] 1000
assert result -69784..-69780 run data get storage bs.spline:sample out[7][1] 1000
assert result 93244..93248 run data get storage bs.spline:sample out[8][0] 1000
assert result -74539..-74535 run data get storage bs.spline:sample out[8][1] 1000
assert result 72907..72911 run data get storage bs.spline:sample out[9][0] 1000
assert result -73155..-73151 run data get storage bs.spline:sample out[9][1] 1000
assert result 56995..56999 run data get storage bs.spline:sample out[10][0] 1000
assert result -82648..-82644 run data get storage bs.spline:sample out[10][1] 1000
assert result 40264..40268 run data get storage bs.spline:sample out[11][0] 1000
assert result -94431..-94427 run data get storage bs.spline:sample out[11][1] 1000
