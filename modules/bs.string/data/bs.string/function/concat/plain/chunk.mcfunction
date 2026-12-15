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

data modify storage bs.string: _.1 set from storage bs.string: _.parts[-64][1]
data modify storage bs.string: _.2 set from storage bs.string: _.parts[-63][1]
data modify storage bs.string: _.3 set from storage bs.string: _.parts[-62][1]
data modify storage bs.string: _.4 set from storage bs.string: _.parts[-61][1]
data modify storage bs.string: _.5 set from storage bs.string: _.parts[-60][1]
data modify storage bs.string: _.6 set from storage bs.string: _.parts[-59][1]
data modify storage bs.string: _.7 set from storage bs.string: _.parts[-58][1]
data modify storage bs.string: _.8 set from storage bs.string: _.parts[-57][1]
data modify storage bs.string: _.9 set from storage bs.string: _.parts[-56][1]
data modify storage bs.string: _.10 set from storage bs.string: _.parts[-55][1]
data modify storage bs.string: _.11 set from storage bs.string: _.parts[-54][1]
data modify storage bs.string: _.12 set from storage bs.string: _.parts[-53][1]
data modify storage bs.string: _.13 set from storage bs.string: _.parts[-52][1]
data modify storage bs.string: _.14 set from storage bs.string: _.parts[-51][1]
data modify storage bs.string: _.15 set from storage bs.string: _.parts[-50][1]
data modify storage bs.string: _.16 set from storage bs.string: _.parts[-49][1]
data modify storage bs.string: _.17 set from storage bs.string: _.parts[-48][1]
data modify storage bs.string: _.18 set from storage bs.string: _.parts[-47][1]
data modify storage bs.string: _.19 set from storage bs.string: _.parts[-46][1]
data modify storage bs.string: _.20 set from storage bs.string: _.parts[-45][1]
data modify storage bs.string: _.21 set from storage bs.string: _.parts[-44][1]
data modify storage bs.string: _.22 set from storage bs.string: _.parts[-43][1]
data modify storage bs.string: _.23 set from storage bs.string: _.parts[-42][1]
data modify storage bs.string: _.24 set from storage bs.string: _.parts[-41][1]
data modify storage bs.string: _.25 set from storage bs.string: _.parts[-40][1]
data modify storage bs.string: _.26 set from storage bs.string: _.parts[-39][1]
data modify storage bs.string: _.27 set from storage bs.string: _.parts[-38][1]
data modify storage bs.string: _.28 set from storage bs.string: _.parts[-37][1]
data modify storage bs.string: _.29 set from storage bs.string: _.parts[-36][1]
data modify storage bs.string: _.30 set from storage bs.string: _.parts[-35][1]
data modify storage bs.string: _.31 set from storage bs.string: _.parts[-34][1]
data modify storage bs.string: _.32 set from storage bs.string: _.parts[-33][1]
data modify storage bs.string: _.33 set from storage bs.string: _.parts[-32][1]
data modify storage bs.string: _.34 set from storage bs.string: _.parts[-31][1]
data modify storage bs.string: _.35 set from storage bs.string: _.parts[-30][1]
data modify storage bs.string: _.36 set from storage bs.string: _.parts[-29][1]
data modify storage bs.string: _.37 set from storage bs.string: _.parts[-28][1]
data modify storage bs.string: _.38 set from storage bs.string: _.parts[-27][1]
data modify storage bs.string: _.39 set from storage bs.string: _.parts[-26][1]
data modify storage bs.string: _.40 set from storage bs.string: _.parts[-25][1]
data modify storage bs.string: _.41 set from storage bs.string: _.parts[-24][1]
data modify storage bs.string: _.42 set from storage bs.string: _.parts[-23][1]
data modify storage bs.string: _.43 set from storage bs.string: _.parts[-22][1]
data modify storage bs.string: _.44 set from storage bs.string: _.parts[-21][1]
data modify storage bs.string: _.45 set from storage bs.string: _.parts[-20][1]
data modify storage bs.string: _.46 set from storage bs.string: _.parts[-19][1]
data modify storage bs.string: _.47 set from storage bs.string: _.parts[-18][1]
data modify storage bs.string: _.48 set from storage bs.string: _.parts[-17][1]
data modify storage bs.string: _.49 set from storage bs.string: _.parts[-16][1]
data modify storage bs.string: _.50 set from storage bs.string: _.parts[-15][1]
data modify storage bs.string: _.51 set from storage bs.string: _.parts[-14][1]
data modify storage bs.string: _.52 set from storage bs.string: _.parts[-13][1]
data modify storage bs.string: _.53 set from storage bs.string: _.parts[-12][1]
data modify storage bs.string: _.54 set from storage bs.string: _.parts[-11][1]
data modify storage bs.string: _.55 set from storage bs.string: _.parts[-10][1]
data modify storage bs.string: _.56 set from storage bs.string: _.parts[-9][1]
data modify storage bs.string: _.57 set from storage bs.string: _.parts[-8][1]
data modify storage bs.string: _.58 set from storage bs.string: _.parts[-7][1]
data modify storage bs.string: _.59 set from storage bs.string: _.parts[-6][1]
data modify storage bs.string: _.60 set from storage bs.string: _.parts[-5][1]
data modify storage bs.string: _.61 set from storage bs.string: _.parts[-4][1]
data modify storage bs.string: _.62 set from storage bs.string: _.parts[-3][1]
data modify storage bs.string: _.63 set from storage bs.string: _.parts[-2][1]
data modify storage bs.string: _.64 set from storage bs.string: _.parts[-1][1]
function bs.string:utils/pack/64 with storage bs.string: _
function bs.string:utils/pop
execute if score #c bs.ctx matches 64.. run function bs.string:concat/plain/chunk
