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

execute in minecraft:overworld as B5-0-0-0-1 run loot replace block -30000000 0 1606 container.0 loot {pools:[{rolls:1,entries:[{type:"item",name:"egg",modifier:[{type:"set_name",target:"item_name",entity:"this",name:{storage:"bs.string:",nbt:"_.fix[][]",plain:true,separator:""}}]}]}]}
data modify storage bs.string: _.fix set value []
execute in minecraft:overworld run data modify storage bs.string: _.fix append from block -30000000 0 1606 item.components."minecraft:item_name".extra[].extra[1]
data modify storage bs.string: _.1 set string storage bs.string: _.fix[0] 1
execute if score #b bs.ctx matches 1 run return run function bs.string:utils/pack/1 with storage bs.string: _
data modify storage bs.string: _.2 set string storage bs.string: _.fix[1] 1
execute if score #b bs.ctx matches 2 run return run function bs.string:utils/pack/2 with storage bs.string: _
data modify storage bs.string: _.3 set string storage bs.string: _.fix[2] 1
execute if score #b bs.ctx matches 3 run return run function bs.string:utils/pack/3 with storage bs.string: _
data modify storage bs.string: _.4 set string storage bs.string: _.fix[3] 1
execute if score #b bs.ctx matches 4 run return run function bs.string:utils/pack/4 with storage bs.string: _
data modify storage bs.string: _.5 set string storage bs.string: _.fix[4] 1
execute if score #b bs.ctx matches 5 run return run function bs.string:utils/pack/5 with storage bs.string: _
data modify storage bs.string: _.6 set string storage bs.string: _.fix[5] 1
execute if score #b bs.ctx matches 6 run return run function bs.string:utils/pack/6 with storage bs.string: _
data modify storage bs.string: _.7 set string storage bs.string: _.fix[6] 1
execute if score #b bs.ctx matches 7 run return run function bs.string:utils/pack/7 with storage bs.string: _
data modify storage bs.string: _.8 set string storage bs.string: _.fix[7] 1
execute if score #b bs.ctx matches 8 run return run function bs.string:utils/pack/8 with storage bs.string: _
data modify storage bs.string: _.9 set string storage bs.string: _.fix[8] 1
execute if score #b bs.ctx matches 9 run return run function bs.string:utils/pack/9 with storage bs.string: _
data modify storage bs.string: _.10 set string storage bs.string: _.fix[9] 1
execute if score #b bs.ctx matches 10 run return run function bs.string:utils/pack/10 with storage bs.string: _
data modify storage bs.string: _.11 set string storage bs.string: _.fix[10] 1
execute if score #b bs.ctx matches 11 run return run function bs.string:utils/pack/11 with storage bs.string: _
data modify storage bs.string: _.12 set string storage bs.string: _.fix[11] 1
execute if score #b bs.ctx matches 12 run return run function bs.string:utils/pack/12 with storage bs.string: _
data modify storage bs.string: _.13 set string storage bs.string: _.fix[12] 1
execute if score #b bs.ctx matches 13 run return run function bs.string:utils/pack/13 with storage bs.string: _
data modify storage bs.string: _.14 set string storage bs.string: _.fix[13] 1
execute if score #b bs.ctx matches 14 run return run function bs.string:utils/pack/14 with storage bs.string: _
data modify storage bs.string: _.15 set string storage bs.string: _.fix[14] 1
execute if score #b bs.ctx matches 15 run return run function bs.string:utils/pack/15 with storage bs.string: _
data modify storage bs.string: _.16 set string storage bs.string: _.fix[15] 1
execute if score #b bs.ctx matches 16 run return run function bs.string:utils/pack/16 with storage bs.string: _
data modify storage bs.string: _.17 set string storage bs.string: _.fix[16] 1
execute if score #b bs.ctx matches 17 run return run function bs.string:utils/pack/17 with storage bs.string: _
data modify storage bs.string: _.18 set string storage bs.string: _.fix[17] 1
execute if score #b bs.ctx matches 18 run return run function bs.string:utils/pack/18 with storage bs.string: _
data modify storage bs.string: _.19 set string storage bs.string: _.fix[18] 1
execute if score #b bs.ctx matches 19 run return run function bs.string:utils/pack/19 with storage bs.string: _
data modify storage bs.string: _.20 set string storage bs.string: _.fix[19] 1
execute if score #b bs.ctx matches 20 run return run function bs.string:utils/pack/20 with storage bs.string: _
data modify storage bs.string: _.21 set string storage bs.string: _.fix[20] 1
execute if score #b bs.ctx matches 21 run return run function bs.string:utils/pack/21 with storage bs.string: _
data modify storage bs.string: _.22 set string storage bs.string: _.fix[21] 1
execute if score #b bs.ctx matches 22 run return run function bs.string:utils/pack/22 with storage bs.string: _
data modify storage bs.string: _.23 set string storage bs.string: _.fix[22] 1
execute if score #b bs.ctx matches 23 run return run function bs.string:utils/pack/23 with storage bs.string: _
data modify storage bs.string: _.24 set string storage bs.string: _.fix[23] 1
execute if score #b bs.ctx matches 24 run return run function bs.string:utils/pack/24 with storage bs.string: _
data modify storage bs.string: _.25 set string storage bs.string: _.fix[24] 1
execute if score #b bs.ctx matches 25 run return run function bs.string:utils/pack/25 with storage bs.string: _
data modify storage bs.string: _.26 set string storage bs.string: _.fix[25] 1
execute if score #b bs.ctx matches 26 run return run function bs.string:utils/pack/26 with storage bs.string: _
data modify storage bs.string: _.27 set string storage bs.string: _.fix[26] 1
execute if score #b bs.ctx matches 27 run return run function bs.string:utils/pack/27 with storage bs.string: _
data modify storage bs.string: _.28 set string storage bs.string: _.fix[27] 1
execute if score #b bs.ctx matches 28 run return run function bs.string:utils/pack/28 with storage bs.string: _
data modify storage bs.string: _.29 set string storage bs.string: _.fix[28] 1
execute if score #b bs.ctx matches 29 run return run function bs.string:utils/pack/29 with storage bs.string: _
data modify storage bs.string: _.30 set string storage bs.string: _.fix[29] 1
execute if score #b bs.ctx matches 30 run return run function bs.string:utils/pack/30 with storage bs.string: _
data modify storage bs.string: _.31 set string storage bs.string: _.fix[30] 1
execute if score #b bs.ctx matches 31 run return run function bs.string:utils/pack/31 with storage bs.string: _
data modify storage bs.string: _.32 set string storage bs.string: _.fix[31] 1
execute if score #b bs.ctx matches 32 run return run function bs.string:utils/pack/32 with storage bs.string: _
data modify storage bs.string: _.33 set string storage bs.string: _.fix[32] 1
execute if score #b bs.ctx matches 33 run return run function bs.string:utils/pack/33 with storage bs.string: _
data modify storage bs.string: _.34 set string storage bs.string: _.fix[33] 1
execute if score #b bs.ctx matches 34 run return run function bs.string:utils/pack/34 with storage bs.string: _
data modify storage bs.string: _.35 set string storage bs.string: _.fix[34] 1
execute if score #b bs.ctx matches 35 run return run function bs.string:utils/pack/35 with storage bs.string: _
data modify storage bs.string: _.36 set string storage bs.string: _.fix[35] 1
execute if score #b bs.ctx matches 36 run return run function bs.string:utils/pack/36 with storage bs.string: _
data modify storage bs.string: _.37 set string storage bs.string: _.fix[36] 1
execute if score #b bs.ctx matches 37 run return run function bs.string:utils/pack/37 with storage bs.string: _
data modify storage bs.string: _.38 set string storage bs.string: _.fix[37] 1
execute if score #b bs.ctx matches 38 run return run function bs.string:utils/pack/38 with storage bs.string: _
data modify storage bs.string: _.39 set string storage bs.string: _.fix[38] 1
execute if score #b bs.ctx matches 39 run return run function bs.string:utils/pack/39 with storage bs.string: _
data modify storage bs.string: _.40 set string storage bs.string: _.fix[39] 1
execute if score #b bs.ctx matches 40 run return run function bs.string:utils/pack/40 with storage bs.string: _
data modify storage bs.string: _.41 set string storage bs.string: _.fix[40] 1
execute if score #b bs.ctx matches 41 run return run function bs.string:utils/pack/41 with storage bs.string: _
data modify storage bs.string: _.42 set string storage bs.string: _.fix[41] 1
execute if score #b bs.ctx matches 42 run return run function bs.string:utils/pack/42 with storage bs.string: _
data modify storage bs.string: _.43 set string storage bs.string: _.fix[42] 1
execute if score #b bs.ctx matches 43 run return run function bs.string:utils/pack/43 with storage bs.string: _
data modify storage bs.string: _.44 set string storage bs.string: _.fix[43] 1
execute if score #b bs.ctx matches 44 run return run function bs.string:utils/pack/44 with storage bs.string: _
data modify storage bs.string: _.45 set string storage bs.string: _.fix[44] 1
execute if score #b bs.ctx matches 45 run return run function bs.string:utils/pack/45 with storage bs.string: _
data modify storage bs.string: _.46 set string storage bs.string: _.fix[45] 1
execute if score #b bs.ctx matches 46 run return run function bs.string:utils/pack/46 with storage bs.string: _
data modify storage bs.string: _.47 set string storage bs.string: _.fix[46] 1
execute if score #b bs.ctx matches 47 run return run function bs.string:utils/pack/47 with storage bs.string: _
data modify storage bs.string: _.48 set string storage bs.string: _.fix[47] 1
execute if score #b bs.ctx matches 48 run return run function bs.string:utils/pack/48 with storage bs.string: _
data modify storage bs.string: _.49 set string storage bs.string: _.fix[48] 1
execute if score #b bs.ctx matches 49 run return run function bs.string:utils/pack/49 with storage bs.string: _
data modify storage bs.string: _.50 set string storage bs.string: _.fix[49] 1
execute if score #b bs.ctx matches 50 run return run function bs.string:utils/pack/50 with storage bs.string: _
data modify storage bs.string: _.51 set string storage bs.string: _.fix[50] 1
execute if score #b bs.ctx matches 51 run return run function bs.string:utils/pack/51 with storage bs.string: _
data modify storage bs.string: _.52 set string storage bs.string: _.fix[51] 1
execute if score #b bs.ctx matches 52 run return run function bs.string:utils/pack/52 with storage bs.string: _
data modify storage bs.string: _.53 set string storage bs.string: _.fix[52] 1
execute if score #b bs.ctx matches 53 run return run function bs.string:utils/pack/53 with storage bs.string: _
data modify storage bs.string: _.54 set string storage bs.string: _.fix[53] 1
execute if score #b bs.ctx matches 54 run return run function bs.string:utils/pack/54 with storage bs.string: _
data modify storage bs.string: _.55 set string storage bs.string: _.fix[54] 1
execute if score #b bs.ctx matches 55 run return run function bs.string:utils/pack/55 with storage bs.string: _
data modify storage bs.string: _.56 set string storage bs.string: _.fix[55] 1
execute if score #b bs.ctx matches 56 run return run function bs.string:utils/pack/56 with storage bs.string: _
data modify storage bs.string: _.57 set string storage bs.string: _.fix[56] 1
execute if score #b bs.ctx matches 57 run return run function bs.string:utils/pack/57 with storage bs.string: _
data modify storage bs.string: _.58 set string storage bs.string: _.fix[57] 1
execute if score #b bs.ctx matches 58 run return run function bs.string:utils/pack/58 with storage bs.string: _
data modify storage bs.string: _.59 set string storage bs.string: _.fix[58] 1
execute if score #b bs.ctx matches 59 run return run function bs.string:utils/pack/59 with storage bs.string: _
data modify storage bs.string: _.60 set string storage bs.string: _.fix[59] 1
execute if score #b bs.ctx matches 60 run return run function bs.string:utils/pack/60 with storage bs.string: _
data modify storage bs.string: _.61 set string storage bs.string: _.fix[60] 1
execute if score #b bs.ctx matches 61 run return run function bs.string:utils/pack/61 with storage bs.string: _
data modify storage bs.string: _.62 set string storage bs.string: _.fix[61] 1
execute if score #b bs.ctx matches 62 run return run function bs.string:utils/pack/62 with storage bs.string: _
data modify storage bs.string: _.63 set string storage bs.string: _.fix[62] 1
execute if score #b bs.ctx matches 63 run return run function bs.string:utils/pack/63 with storage bs.string: _
data modify storage bs.string: _.64 set string storage bs.string: _.fix[63] 1
function bs.string:utils/pack/64 with storage bs.string: _
