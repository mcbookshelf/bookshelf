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

data modify storage bs.string: _.1 set string storage bs.string: _.parts[-64][1] 1
data modify storage bs.string: _.2 set string storage bs.string: _.parts[-63][1] 1
data modify storage bs.string: _.3 set string storage bs.string: _.parts[-62][1] 1
data modify storage bs.string: _.4 set string storage bs.string: _.parts[-61][1] 1
data modify storage bs.string: _.5 set string storage bs.string: _.parts[-60][1] 1
data modify storage bs.string: _.6 set string storage bs.string: _.parts[-59][1] 1
data modify storage bs.string: _.7 set string storage bs.string: _.parts[-58][1] 1
data modify storage bs.string: _.8 set string storage bs.string: _.parts[-57][1] 1
data modify storage bs.string: _.9 set string storage bs.string: _.parts[-56][1] 1
data modify storage bs.string: _.10 set string storage bs.string: _.parts[-55][1] 1
data modify storage bs.string: _.11 set string storage bs.string: _.parts[-54][1] 1
data modify storage bs.string: _.12 set string storage bs.string: _.parts[-53][1] 1
data modify storage bs.string: _.13 set string storage bs.string: _.parts[-52][1] 1
data modify storage bs.string: _.14 set string storage bs.string: _.parts[-51][1] 1
data modify storage bs.string: _.15 set string storage bs.string: _.parts[-50][1] 1
data modify storage bs.string: _.16 set string storage bs.string: _.parts[-49][1] 1
data modify storage bs.string: _.17 set string storage bs.string: _.parts[-48][1] 1
data modify storage bs.string: _.18 set string storage bs.string: _.parts[-47][1] 1
data modify storage bs.string: _.19 set string storage bs.string: _.parts[-46][1] 1
data modify storage bs.string: _.20 set string storage bs.string: _.parts[-45][1] 1
data modify storage bs.string: _.21 set string storage bs.string: _.parts[-44][1] 1
data modify storage bs.string: _.22 set string storage bs.string: _.parts[-43][1] 1
data modify storage bs.string: _.23 set string storage bs.string: _.parts[-42][1] 1
data modify storage bs.string: _.24 set string storage bs.string: _.parts[-41][1] 1
data modify storage bs.string: _.25 set string storage bs.string: _.parts[-40][1] 1
data modify storage bs.string: _.26 set string storage bs.string: _.parts[-39][1] 1
data modify storage bs.string: _.27 set string storage bs.string: _.parts[-38][1] 1
data modify storage bs.string: _.28 set string storage bs.string: _.parts[-37][1] 1
data modify storage bs.string: _.29 set string storage bs.string: _.parts[-36][1] 1
data modify storage bs.string: _.30 set string storage bs.string: _.parts[-35][1] 1
data modify storage bs.string: _.31 set string storage bs.string: _.parts[-34][1] 1
data modify storage bs.string: _.32 set string storage bs.string: _.parts[-33][1] 1
data modify storage bs.string: _.33 set string storage bs.string: _.parts[-32][1] 1
data modify storage bs.string: _.34 set string storage bs.string: _.parts[-31][1] 1
data modify storage bs.string: _.35 set string storage bs.string: _.parts[-30][1] 1
data modify storage bs.string: _.36 set string storage bs.string: _.parts[-29][1] 1
data modify storage bs.string: _.37 set string storage bs.string: _.parts[-28][1] 1
data modify storage bs.string: _.38 set string storage bs.string: _.parts[-27][1] 1
data modify storage bs.string: _.39 set string storage bs.string: _.parts[-26][1] 1
data modify storage bs.string: _.40 set string storage bs.string: _.parts[-25][1] 1
data modify storage bs.string: _.41 set string storage bs.string: _.parts[-24][1] 1
data modify storage bs.string: _.42 set string storage bs.string: _.parts[-23][1] 1
data modify storage bs.string: _.43 set string storage bs.string: _.parts[-22][1] 1
data modify storage bs.string: _.44 set string storage bs.string: _.parts[-21][1] 1
data modify storage bs.string: _.45 set string storage bs.string: _.parts[-20][1] 1
data modify storage bs.string: _.46 set string storage bs.string: _.parts[-19][1] 1
data modify storage bs.string: _.47 set string storage bs.string: _.parts[-18][1] 1
data modify storage bs.string: _.48 set string storage bs.string: _.parts[-17][1] 1
data modify storage bs.string: _.49 set string storage bs.string: _.parts[-16][1] 1
data modify storage bs.string: _.50 set string storage bs.string: _.parts[-15][1] 1
data modify storage bs.string: _.51 set string storage bs.string: _.parts[-14][1] 1
data modify storage bs.string: _.52 set string storage bs.string: _.parts[-13][1] 1
data modify storage bs.string: _.53 set string storage bs.string: _.parts[-12][1] 1
data modify storage bs.string: _.54 set string storage bs.string: _.parts[-11][1] 1
data modify storage bs.string: _.55 set string storage bs.string: _.parts[-10][1] 1
data modify storage bs.string: _.56 set string storage bs.string: _.parts[-9][1] 1
data modify storage bs.string: _.57 set string storage bs.string: _.parts[-8][1] 1
data modify storage bs.string: _.58 set string storage bs.string: _.parts[-7][1] 1
data modify storage bs.string: _.59 set string storage bs.string: _.parts[-6][1] 1
data modify storage bs.string: _.60 set string storage bs.string: _.parts[-5][1] 1
data modify storage bs.string: _.61 set string storage bs.string: _.parts[-4][1] 1
data modify storage bs.string: _.62 set string storage bs.string: _.parts[-3][1] 1
data modify storage bs.string: _.63 set string storage bs.string: _.parts[-2][1] 1
data modify storage bs.string: _.64 set string storage bs.string: _.parts[-1][1] 1
function bs.string:utils/pack/64 with storage bs.string: _
function bs.string:utils/pop
execute if score #c bs.ctx matches 64.. run function bs.string:utils/fold/chunk
