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

data modify storage bs.string: _.fix set value [["_"]]
scoreboard players operation #b bs.ctx = #c bs.ctx
data modify storage bs.string: _.1 set from storage bs.string: _.parts[0][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[0][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 1 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[1][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[1][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 2 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[2][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[2][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 3 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[3][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[3][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 4 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[4][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[4][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 5 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[5][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[5][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 6 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[6][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[6][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 7 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[7][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[7][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 8 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[8][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[8][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 9 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[9][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[9][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 10 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[10][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[10][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 11 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[11][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[11][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 12 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[12][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[12][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 13 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[13][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[13][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 14 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[14][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[14][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 15 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[15][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[15][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 16 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[16][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[16][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 17 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[17][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[17][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 18 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[18][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[18][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 19 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[19][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[19][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 20 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[20][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[20][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 21 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[21][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[21][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 22 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[22][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[22][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 23 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[23][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[23][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 24 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[24][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[24][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 25 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[25][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[25][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 26 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[26][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[26][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 27 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[27][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[27][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 28 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[28][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[28][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 29 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[29][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[29][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 30 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[30][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[30][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 31 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[31][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[31][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 32 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[32][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[32][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 33 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[33][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[33][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 34 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[34][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[34][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 35 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[35][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[35][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 36 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[36][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[36][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 37 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[37][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[37][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 38 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[38][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[38][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 39 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[39][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[39][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 40 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[40][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[40][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 41 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[41][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[41][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 42 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[42][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[42][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 43 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[43][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[43][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 44 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[44][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[44][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 45 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[45][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[45][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 46 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[46][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[46][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 47 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[47][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[47][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 48 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[48][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[48][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 49 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[49][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[49][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 50 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[50][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[50][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 51 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[51][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[51][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 52 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[52][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[52][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 53 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[53][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[53][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 54 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[54][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[54][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 55 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[55][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[55][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 56 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[56][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[56][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 57 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[57][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[57][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 58 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[58][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[58][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 59 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[59][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[59][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 60 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[60][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[60][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 61 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[61][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[61][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
execute if score #c bs.ctx matches 62 run return run function bs.string:concat/fix/read
data modify storage bs.string: _.1 set from storage bs.string: _.parts[62][1]
data modify storage bs.string: _.q1 set from storage bs.string: _.parts[62][0]
function bs.string:concat/fix/quote/tail with storage bs.string: _
function bs.string:concat/fix/read
