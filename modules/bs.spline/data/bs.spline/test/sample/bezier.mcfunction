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

function #bs.spline:sample/bezier.in {points:[[-14.461, -13.174], [-54.593, 30.276], [86.602, -29.258], [57.294, 67.12], [81.546, 97.52], [18.985, 7.416], [9.561, -57.309], [-70.111, 59.96], [-16.667, 85.548], [86.335, 95.975]],step:.25}
assert result -14463..-14459 run data get storage bs.spline:sample out[0][0] 1000
assert result -13176..-13172 run data get storage bs.spline:sample out[0][1] 1000
assert result -16061..-16057 run data get storage bs.spline:sample out[1][0] 1000
assert result 4147..4151 run data get storage bs.spline:sample out[1][1] 1000
assert result 17356..17360 run data get storage bs.spline:sample out[2][0] 1000
assert result 7123..7127 run data get storage bs.spline:sample out[2][1] 1000
assert result 52801..52805 run data get storage bs.spline:sample out[3][0] 1000
assert result 20023..20027 run data get storage bs.spline:sample out[3][1] 1000
assert result 57292..57296 run data get storage bs.spline:sample out[4][0] 1000
assert result 67118..67122 run data get storage bs.spline:sample out[4][1] 1000
assert result 61390..61394 run data get storage bs.spline:sample out[5][0] 1000
assert result 69603..69607 run data get storage bs.spline:sample out[5][1] 1000
assert result 46054..46058 run data get storage bs.spline:sample out[6][0] 1000
assert result 40575..40579 run data get storage bs.spline:sample out[6][1] 1000
assert result 24403..24407 run data get storage bs.spline:sample out[7][0] 1000
assert result -6288..-6284 run data get storage bs.spline:sample out[7][1] 1000
assert result 9559..9563 run data get storage bs.spline:sample out[8][0] 1000
assert result -57311..-57307 run data get storage bs.spline:sample out[8][1] 1000
assert result -26541..-26537 run data get storage bs.spline:sample out[9][0] 1000
assert result 14646..14650 run data get storage bs.spline:sample out[9][1] 1000
assert result -20557..-20553 run data get storage bs.spline:sample out[10][0] 1000
assert result 59397..59401 run data get storage bs.spline:sample out[10][1] 1000
assert result 19679..19683 run data get storage bs.spline:sample out[11][0] 1000
assert result 84114..84118 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/bezier.in {points:[[85.26, 43.269], [-56.108, 10.696], [-84.852, 82.375], [-44.238, 87.916], [-73.061, -86.326], [74.124, -4.274], [32.715, 72.958], [40.028, 14.346], [76.055, 18.302], [44.693, 7.995]],step:.25}
assert result 85258..85262 run data get storage bs.spline:sample out[0][0] 1000
assert result 43267..43271 run data get storage bs.spline:sample out[0][1] 1000
assert result -327..-323 run data get storage bs.spline:sample out[1][0] 1000
assert result 35722..35726 run data get storage bs.spline:sample out[1][1] 1000
assert result -47734..-47730 run data get storage bs.spline:sample out[2][0] 1000
assert result 51298..51302 run data get storage bs.spline:sample out[2][1] 1000
assert result -61020..-61016 run data get storage bs.spline:sample out[3][0] 1000
assert result 74020..74024 run data get storage bs.spline:sample out[3][1] 1000
assert result -44240..-44236 run data get storage bs.spline:sample out[4][0] 1000
assert result 87914..87918 run data get storage bs.spline:sample out[4][1] 1000
assert result -38553..-38549 run data get storage bs.spline:sample out[5][0] 1000
assert result 1208..1212 run data get storage bs.spline:sample out[5][1] 1000
assert result -1044..-1040 run data get storage bs.spline:sample out[6][0] 1000
assert result -13868..-13864 run data get storage bs.spline:sample out[6][1] 1000
assert result 34105..34109 run data get storage bs.spline:sample out[7][0] 1000
assert result 18208..18212 run data get storage bs.spline:sample out[7][1] 1000
assert result 32713..32717 run data get storage bs.spline:sample out[8][0] 1000
assert result 72956..72960 run data get storage bs.spline:sample out[8][1] 1000
assert result 42080..42084 run data get storage bs.spline:sample out[9][0] 1000
assert result 39528..39532 run data get storage bs.spline:sample out[9][1] 1000
assert result 53205..53209 run data get storage bs.spline:sample out[10][0] 1000
assert result 22360..22364 run data get storage bs.spline:sample out[10][1] 1000
assert result 57079..57083 run data get storage bs.spline:sample out[11][0] 1000
assert result 14249..14253 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/bezier.in {points:[[14.279, -33.1], [-74.07, -21.125], [84.903, 91.224], [4.186, -68.547], [-66.224, -50.71], [-1.82, 45.481], [40.532, 77.892], [94.738, -20.052], [96.879, -69.256], [-30.159, 92.736]],step:.25}
assert result 14277..14281 run data get storage bs.spline:sample out[0][0] 1000
assert result -33102..-33098 run data get storage bs.spline:sample out[0][1] 1000
assert result -13221..-13217 run data get storage bs.spline:sample out[1][0] 1000
assert result -11121..-11117 run data get storage bs.spline:sample out[1][1] 1000
assert result 6369..6373 run data get storage bs.spline:sample out[2][0] 1000
assert result 13579..13583 run data get storage bs.spline:sample out[2][1] 1000
assert result 27389..27393 run data get storage bs.spline:sample out[3][0] 1000
assert result 6077..6081 run data get storage bs.spline:sample out[3][1] 1000
assert result 4184..4188 run data get storage bs.spline:sample out[4][0] 1000
assert result -68549..-68545 run data get storage bs.spline:sample out[4][1] 1000
assert result -25797..-25793 run data get storage bs.spline:sample out[5][0] 1000
assert result -42701..-42697 run data get storage bs.spline:sample out[5][1] 1000
assert result -19929..-19925 run data get storage bs.spline:sample out[6][0] 1000
assert result -795..-791 run data get storage bs.spline:sample out[6][1] 1000
assert result 7082..7086 run data get storage bs.spline:sample out[7][0] 1000
assert result 43844..43848 run data get storage bs.spline:sample out[7][1] 1000
assert result 40530..40534 run data get storage bs.spline:sample out[8][0] 1000
assert result 77890..77894 run data get storage bs.spline:sample out[8][1] 1000
assert result 70217..70221 run data get storage bs.spline:sample out[9][0] 1000
assert result 16109..16113 run data get storage bs.spline:sample out[9][1] 1000
assert result 73151..73155 run data get storage bs.spline:sample out[10][0] 1000
assert result -12164..-12160 run data get storage bs.spline:sample out[10][1] 1000
assert result 42101..42105 run data get storage bs.spline:sample out[11][0] 1000
assert result 8301..8305 run data get storage bs.spline:sample out[11][1] 1000

function #bs.spline:sample/bezier.in {points:[[-78.922, -80.188], [-6.821, 15.086], [14.364, -69.504], [17.975, -21.135], [16.262, 39.52], [33.381, 69.728], [40.421, 25.858], [-92.911, -89.658], [31.857, -5.516], [-76.25, 42.618]],step:.25}
assert result -78924..-78920 run data get storage bs.spline:sample out[0][0] 1000
assert result -80190..-80186 run data get storage bs.spline:sample out[0][1] 1000
assert result -33874..-33870 run data get storage bs.spline:sample out[1][0] 1000
assert result -37571..-37567 run data get storage bs.spline:sample out[1][1] 1000
assert result -4792..-4788 run data get storage bs.spline:sample out[2][0] 1000
assert result -33074..-33070 run data get storage bs.spline:sample out[2][1] 1000
assert result 11449..11453 run data get storage bs.spline:sample out[3][0] 1000
assert result -37372..-37368 run data get storage bs.spline:sample out[3][1] 1000
assert result 17973..17977 run data get storage bs.spline:sample out[4][0] 1000
assert result -21137..-21133 run data get storage bs.spline:sample out[4][1] 1000
assert result 19768..19772 run data get storage bs.spline:sample out[5][0] 1000
assert result 17964..17968 run data get storage bs.spline:sample out[5][1] 1000
assert result 25914..25918 run data get storage bs.spline:sample out[6][0] 1000
assert result 41556..41560 run data get storage bs.spline:sample out[6][1] 1000
assert result 33701..33705 run data get storage bs.spline:sample out[7][0] 1000
assert result 45551..45555 run data get storage bs.spline:sample out[7][1] 1000
assert result 40419..40423 run data get storage bs.spline:sample out[8][0] 1000
assert result 25856..25860 run data get storage bs.spline:sample out[8][1] 1000
assert result -18858..-18854 run data get storage bs.spline:sample out[9][0] 1000
assert result -27027..-27023 run data get storage bs.spline:sample out[9][1] 1000
assert result -27376..-27372 run data get storage bs.spline:sample out[10][0] 1000
assert result -27133..-27129 run data get storage bs.spline:sample out[10][1] 1000
assert result -31164..-31160 run data get storage bs.spline:sample out[11][0] 1000
assert result 3446..3450 run data get storage bs.spline:sample out[11][1] 1000
