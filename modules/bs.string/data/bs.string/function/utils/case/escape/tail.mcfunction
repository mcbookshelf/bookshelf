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

execute if score #c bs.ctx matches 0 run return 1
data modify storage bs.string: _.1 set string storage bs.string: _.str 0 1
execute if data storage bs.string: _{1:'"'} run data modify storage bs.string: _.1 set value '\\"'
execute if data storage bs.string: _{1:'\\'} run data modify storage bs.string: _.1 set value '\\\\'
function bs.string:utils/case/lookup/1 with storage bs.string: _
execute if score #c bs.ctx matches 1 run return run function bs.string:utils/pack/1 with storage bs.string: _
data modify storage bs.string: _.2 set string storage bs.string: _.str 1 2
execute if data storage bs.string: _{2:'"'} run data modify storage bs.string: _.2 set value '\\"'
execute if data storage bs.string: _{2:'\\'} run data modify storage bs.string: _.2 set value '\\\\'
function bs.string:utils/case/lookup/2 with storage bs.string: _
execute if score #c bs.ctx matches 2 run return run function bs.string:utils/pack/2 with storage bs.string: _
data modify storage bs.string: _.3 set string storage bs.string: _.str 2 3
execute if data storage bs.string: _{3:'"'} run data modify storage bs.string: _.3 set value '\\"'
execute if data storage bs.string: _{3:'\\'} run data modify storage bs.string: _.3 set value '\\\\'
function bs.string:utils/case/lookup/3 with storage bs.string: _
execute if score #c bs.ctx matches 3 run return run function bs.string:utils/pack/3 with storage bs.string: _
data modify storage bs.string: _.4 set string storage bs.string: _.str 3 4
execute if data storage bs.string: _{4:'"'} run data modify storage bs.string: _.4 set value '\\"'
execute if data storage bs.string: _{4:'\\'} run data modify storage bs.string: _.4 set value '\\\\'
function bs.string:utils/case/lookup/4 with storage bs.string: _
execute if score #c bs.ctx matches 4 run return run function bs.string:utils/pack/4 with storage bs.string: _
data modify storage bs.string: _.5 set string storage bs.string: _.str 4 5
execute if data storage bs.string: _{5:'"'} run data modify storage bs.string: _.5 set value '\\"'
execute if data storage bs.string: _{5:'\\'} run data modify storage bs.string: _.5 set value '\\\\'
function bs.string:utils/case/lookup/5 with storage bs.string: _
execute if score #c bs.ctx matches 5 run return run function bs.string:utils/pack/5 with storage bs.string: _
data modify storage bs.string: _.6 set string storage bs.string: _.str 5 6
execute if data storage bs.string: _{6:'"'} run data modify storage bs.string: _.6 set value '\\"'
execute if data storage bs.string: _{6:'\\'} run data modify storage bs.string: _.6 set value '\\\\'
function bs.string:utils/case/lookup/6 with storage bs.string: _
execute if score #c bs.ctx matches 6 run return run function bs.string:utils/pack/6 with storage bs.string: _
data modify storage bs.string: _.7 set string storage bs.string: _.str 6 7
execute if data storage bs.string: _{7:'"'} run data modify storage bs.string: _.7 set value '\\"'
execute if data storage bs.string: _{7:'\\'} run data modify storage bs.string: _.7 set value '\\\\'
function bs.string:utils/case/lookup/7 with storage bs.string: _
execute if score #c bs.ctx matches 7 run return run function bs.string:utils/pack/7 with storage bs.string: _
data modify storage bs.string: _.8 set string storage bs.string: _.str 7 8
execute if data storage bs.string: _{8:'"'} run data modify storage bs.string: _.8 set value '\\"'
execute if data storage bs.string: _{8:'\\'} run data modify storage bs.string: _.8 set value '\\\\'
function bs.string:utils/case/lookup/8 with storage bs.string: _
execute if score #c bs.ctx matches 8 run return run function bs.string:utils/pack/8 with storage bs.string: _
data modify storage bs.string: _.9 set string storage bs.string: _.str 8 9
execute if data storage bs.string: _{9:'"'} run data modify storage bs.string: _.9 set value '\\"'
execute if data storage bs.string: _{9:'\\'} run data modify storage bs.string: _.9 set value '\\\\'
function bs.string:utils/case/lookup/9 with storage bs.string: _
execute if score #c bs.ctx matches 9 run return run function bs.string:utils/pack/9 with storage bs.string: _
data modify storage bs.string: _.10 set string storage bs.string: _.str 9 10
execute if data storage bs.string: _{10:'"'} run data modify storage bs.string: _.10 set value '\\"'
execute if data storage bs.string: _{10:'\\'} run data modify storage bs.string: _.10 set value '\\\\'
function bs.string:utils/case/lookup/10 with storage bs.string: _
execute if score #c bs.ctx matches 10 run return run function bs.string:utils/pack/10 with storage bs.string: _
data modify storage bs.string: _.11 set string storage bs.string: _.str 10 11
execute if data storage bs.string: _{11:'"'} run data modify storage bs.string: _.11 set value '\\"'
execute if data storage bs.string: _{11:'\\'} run data modify storage bs.string: _.11 set value '\\\\'
function bs.string:utils/case/lookup/11 with storage bs.string: _
execute if score #c bs.ctx matches 11 run return run function bs.string:utils/pack/11 with storage bs.string: _
data modify storage bs.string: _.12 set string storage bs.string: _.str 11 12
execute if data storage bs.string: _{12:'"'} run data modify storage bs.string: _.12 set value '\\"'
execute if data storage bs.string: _{12:'\\'} run data modify storage bs.string: _.12 set value '\\\\'
function bs.string:utils/case/lookup/12 with storage bs.string: _
execute if score #c bs.ctx matches 12 run return run function bs.string:utils/pack/12 with storage bs.string: _
data modify storage bs.string: _.13 set string storage bs.string: _.str 12 13
execute if data storage bs.string: _{13:'"'} run data modify storage bs.string: _.13 set value '\\"'
execute if data storage bs.string: _{13:'\\'} run data modify storage bs.string: _.13 set value '\\\\'
function bs.string:utils/case/lookup/13 with storage bs.string: _
execute if score #c bs.ctx matches 13 run return run function bs.string:utils/pack/13 with storage bs.string: _
data modify storage bs.string: _.14 set string storage bs.string: _.str 13 14
execute if data storage bs.string: _{14:'"'} run data modify storage bs.string: _.14 set value '\\"'
execute if data storage bs.string: _{14:'\\'} run data modify storage bs.string: _.14 set value '\\\\'
function bs.string:utils/case/lookup/14 with storage bs.string: _
execute if score #c bs.ctx matches 14 run return run function bs.string:utils/pack/14 with storage bs.string: _
data modify storage bs.string: _.15 set string storage bs.string: _.str 14 15
execute if data storage bs.string: _{15:'"'} run data modify storage bs.string: _.15 set value '\\"'
execute if data storage bs.string: _{15:'\\'} run data modify storage bs.string: _.15 set value '\\\\'
function bs.string:utils/case/lookup/15 with storage bs.string: _
execute if score #c bs.ctx matches 15 run return run function bs.string:utils/pack/15 with storage bs.string: _
data modify storage bs.string: _.16 set string storage bs.string: _.str 15 16
execute if data storage bs.string: _{16:'"'} run data modify storage bs.string: _.16 set value '\\"'
execute if data storage bs.string: _{16:'\\'} run data modify storage bs.string: _.16 set value '\\\\'
function bs.string:utils/case/lookup/16 with storage bs.string: _
execute if score #c bs.ctx matches 16 run return run function bs.string:utils/pack/16 with storage bs.string: _
data modify storage bs.string: _.17 set string storage bs.string: _.str 16 17
execute if data storage bs.string: _{17:'"'} run data modify storage bs.string: _.17 set value '\\"'
execute if data storage bs.string: _{17:'\\'} run data modify storage bs.string: _.17 set value '\\\\'
function bs.string:utils/case/lookup/17 with storage bs.string: _
execute if score #c bs.ctx matches 17 run return run function bs.string:utils/pack/17 with storage bs.string: _
data modify storage bs.string: _.18 set string storage bs.string: _.str 17 18
execute if data storage bs.string: _{18:'"'} run data modify storage bs.string: _.18 set value '\\"'
execute if data storage bs.string: _{18:'\\'} run data modify storage bs.string: _.18 set value '\\\\'
function bs.string:utils/case/lookup/18 with storage bs.string: _
execute if score #c bs.ctx matches 18 run return run function bs.string:utils/pack/18 with storage bs.string: _
data modify storage bs.string: _.19 set string storage bs.string: _.str 18 19
execute if data storage bs.string: _{19:'"'} run data modify storage bs.string: _.19 set value '\\"'
execute if data storage bs.string: _{19:'\\'} run data modify storage bs.string: _.19 set value '\\\\'
function bs.string:utils/case/lookup/19 with storage bs.string: _
execute if score #c bs.ctx matches 19 run return run function bs.string:utils/pack/19 with storage bs.string: _
data modify storage bs.string: _.20 set string storage bs.string: _.str 19 20
execute if data storage bs.string: _{20:'"'} run data modify storage bs.string: _.20 set value '\\"'
execute if data storage bs.string: _{20:'\\'} run data modify storage bs.string: _.20 set value '\\\\'
function bs.string:utils/case/lookup/20 with storage bs.string: _
execute if score #c bs.ctx matches 20 run return run function bs.string:utils/pack/20 with storage bs.string: _
data modify storage bs.string: _.21 set string storage bs.string: _.str 20 21
execute if data storage bs.string: _{21:'"'} run data modify storage bs.string: _.21 set value '\\"'
execute if data storage bs.string: _{21:'\\'} run data modify storage bs.string: _.21 set value '\\\\'
function bs.string:utils/case/lookup/21 with storage bs.string: _
execute if score #c bs.ctx matches 21 run return run function bs.string:utils/pack/21 with storage bs.string: _
data modify storage bs.string: _.22 set string storage bs.string: _.str 21 22
execute if data storage bs.string: _{22:'"'} run data modify storage bs.string: _.22 set value '\\"'
execute if data storage bs.string: _{22:'\\'} run data modify storage bs.string: _.22 set value '\\\\'
function bs.string:utils/case/lookup/22 with storage bs.string: _
execute if score #c bs.ctx matches 22 run return run function bs.string:utils/pack/22 with storage bs.string: _
data modify storage bs.string: _.23 set string storage bs.string: _.str 22 23
execute if data storage bs.string: _{23:'"'} run data modify storage bs.string: _.23 set value '\\"'
execute if data storage bs.string: _{23:'\\'} run data modify storage bs.string: _.23 set value '\\\\'
function bs.string:utils/case/lookup/23 with storage bs.string: _
execute if score #c bs.ctx matches 23 run return run function bs.string:utils/pack/23 with storage bs.string: _
data modify storage bs.string: _.24 set string storage bs.string: _.str 23 24
execute if data storage bs.string: _{24:'"'} run data modify storage bs.string: _.24 set value '\\"'
execute if data storage bs.string: _{24:'\\'} run data modify storage bs.string: _.24 set value '\\\\'
function bs.string:utils/case/lookup/24 with storage bs.string: _
execute if score #c bs.ctx matches 24 run return run function bs.string:utils/pack/24 with storage bs.string: _
data modify storage bs.string: _.25 set string storage bs.string: _.str 24 25
execute if data storage bs.string: _{25:'"'} run data modify storage bs.string: _.25 set value '\\"'
execute if data storage bs.string: _{25:'\\'} run data modify storage bs.string: _.25 set value '\\\\'
function bs.string:utils/case/lookup/25 with storage bs.string: _
execute if score #c bs.ctx matches 25 run return run function bs.string:utils/pack/25 with storage bs.string: _
data modify storage bs.string: _.26 set string storage bs.string: _.str 25 26
execute if data storage bs.string: _{26:'"'} run data modify storage bs.string: _.26 set value '\\"'
execute if data storage bs.string: _{26:'\\'} run data modify storage bs.string: _.26 set value '\\\\'
function bs.string:utils/case/lookup/26 with storage bs.string: _
execute if score #c bs.ctx matches 26 run return run function bs.string:utils/pack/26 with storage bs.string: _
data modify storage bs.string: _.27 set string storage bs.string: _.str 26 27
execute if data storage bs.string: _{27:'"'} run data modify storage bs.string: _.27 set value '\\"'
execute if data storage bs.string: _{27:'\\'} run data modify storage bs.string: _.27 set value '\\\\'
function bs.string:utils/case/lookup/27 with storage bs.string: _
execute if score #c bs.ctx matches 27 run return run function bs.string:utils/pack/27 with storage bs.string: _
data modify storage bs.string: _.28 set string storage bs.string: _.str 27 28
execute if data storage bs.string: _{28:'"'} run data modify storage bs.string: _.28 set value '\\"'
execute if data storage bs.string: _{28:'\\'} run data modify storage bs.string: _.28 set value '\\\\'
function bs.string:utils/case/lookup/28 with storage bs.string: _
execute if score #c bs.ctx matches 28 run return run function bs.string:utils/pack/28 with storage bs.string: _
data modify storage bs.string: _.29 set string storage bs.string: _.str 28 29
execute if data storage bs.string: _{29:'"'} run data modify storage bs.string: _.29 set value '\\"'
execute if data storage bs.string: _{29:'\\'} run data modify storage bs.string: _.29 set value '\\\\'
function bs.string:utils/case/lookup/29 with storage bs.string: _
execute if score #c bs.ctx matches 29 run return run function bs.string:utils/pack/29 with storage bs.string: _
data modify storage bs.string: _.30 set string storage bs.string: _.str 29 30
execute if data storage bs.string: _{30:'"'} run data modify storage bs.string: _.30 set value '\\"'
execute if data storage bs.string: _{30:'\\'} run data modify storage bs.string: _.30 set value '\\\\'
function bs.string:utils/case/lookup/30 with storage bs.string: _
execute if score #c bs.ctx matches 30 run return run function bs.string:utils/pack/30 with storage bs.string: _
data modify storage bs.string: _.31 set string storage bs.string: _.str 30 31
execute if data storage bs.string: _{31:'"'} run data modify storage bs.string: _.31 set value '\\"'
execute if data storage bs.string: _{31:'\\'} run data modify storage bs.string: _.31 set value '\\\\'
function bs.string:utils/case/lookup/31 with storage bs.string: _
execute if score #c bs.ctx matches 31 run return run function bs.string:utils/pack/31 with storage bs.string: _
data modify storage bs.string: _.32 set string storage bs.string: _.str 31 32
execute if data storage bs.string: _{32:'"'} run data modify storage bs.string: _.32 set value '\\"'
execute if data storage bs.string: _{32:'\\'} run data modify storage bs.string: _.32 set value '\\\\'
function bs.string:utils/case/lookup/32 with storage bs.string: _
execute if score #c bs.ctx matches 32 run return run function bs.string:utils/pack/32 with storage bs.string: _
data modify storage bs.string: _.33 set string storage bs.string: _.str 32 33
execute if data storage bs.string: _{33:'"'} run data modify storage bs.string: _.33 set value '\\"'
execute if data storage bs.string: _{33:'\\'} run data modify storage bs.string: _.33 set value '\\\\'
function bs.string:utils/case/lookup/33 with storage bs.string: _
execute if score #c bs.ctx matches 33 run return run function bs.string:utils/pack/33 with storage bs.string: _
data modify storage bs.string: _.34 set string storage bs.string: _.str 33 34
execute if data storage bs.string: _{34:'"'} run data modify storage bs.string: _.34 set value '\\"'
execute if data storage bs.string: _{34:'\\'} run data modify storage bs.string: _.34 set value '\\\\'
function bs.string:utils/case/lookup/34 with storage bs.string: _
execute if score #c bs.ctx matches 34 run return run function bs.string:utils/pack/34 with storage bs.string: _
data modify storage bs.string: _.35 set string storage bs.string: _.str 34 35
execute if data storage bs.string: _{35:'"'} run data modify storage bs.string: _.35 set value '\\"'
execute if data storage bs.string: _{35:'\\'} run data modify storage bs.string: _.35 set value '\\\\'
function bs.string:utils/case/lookup/35 with storage bs.string: _
execute if score #c bs.ctx matches 35 run return run function bs.string:utils/pack/35 with storage bs.string: _
data modify storage bs.string: _.36 set string storage bs.string: _.str 35 36
execute if data storage bs.string: _{36:'"'} run data modify storage bs.string: _.36 set value '\\"'
execute if data storage bs.string: _{36:'\\'} run data modify storage bs.string: _.36 set value '\\\\'
function bs.string:utils/case/lookup/36 with storage bs.string: _
execute if score #c bs.ctx matches 36 run return run function bs.string:utils/pack/36 with storage bs.string: _
data modify storage bs.string: _.37 set string storage bs.string: _.str 36 37
execute if data storage bs.string: _{37:'"'} run data modify storage bs.string: _.37 set value '\\"'
execute if data storage bs.string: _{37:'\\'} run data modify storage bs.string: _.37 set value '\\\\'
function bs.string:utils/case/lookup/37 with storage bs.string: _
execute if score #c bs.ctx matches 37 run return run function bs.string:utils/pack/37 with storage bs.string: _
data modify storage bs.string: _.38 set string storage bs.string: _.str 37 38
execute if data storage bs.string: _{38:'"'} run data modify storage bs.string: _.38 set value '\\"'
execute if data storage bs.string: _{38:'\\'} run data modify storage bs.string: _.38 set value '\\\\'
function bs.string:utils/case/lookup/38 with storage bs.string: _
execute if score #c bs.ctx matches 38 run return run function bs.string:utils/pack/38 with storage bs.string: _
data modify storage bs.string: _.39 set string storage bs.string: _.str 38 39
execute if data storage bs.string: _{39:'"'} run data modify storage bs.string: _.39 set value '\\"'
execute if data storage bs.string: _{39:'\\'} run data modify storage bs.string: _.39 set value '\\\\'
function bs.string:utils/case/lookup/39 with storage bs.string: _
execute if score #c bs.ctx matches 39 run return run function bs.string:utils/pack/39 with storage bs.string: _
data modify storage bs.string: _.40 set string storage bs.string: _.str 39 40
execute if data storage bs.string: _{40:'"'} run data modify storage bs.string: _.40 set value '\\"'
execute if data storage bs.string: _{40:'\\'} run data modify storage bs.string: _.40 set value '\\\\'
function bs.string:utils/case/lookup/40 with storage bs.string: _
execute if score #c bs.ctx matches 40 run return run function bs.string:utils/pack/40 with storage bs.string: _
data modify storage bs.string: _.41 set string storage bs.string: _.str 40 41
execute if data storage bs.string: _{41:'"'} run data modify storage bs.string: _.41 set value '\\"'
execute if data storage bs.string: _{41:'\\'} run data modify storage bs.string: _.41 set value '\\\\'
function bs.string:utils/case/lookup/41 with storage bs.string: _
execute if score #c bs.ctx matches 41 run return run function bs.string:utils/pack/41 with storage bs.string: _
data modify storage bs.string: _.42 set string storage bs.string: _.str 41 42
execute if data storage bs.string: _{42:'"'} run data modify storage bs.string: _.42 set value '\\"'
execute if data storage bs.string: _{42:'\\'} run data modify storage bs.string: _.42 set value '\\\\'
function bs.string:utils/case/lookup/42 with storage bs.string: _
execute if score #c bs.ctx matches 42 run return run function bs.string:utils/pack/42 with storage bs.string: _
data modify storage bs.string: _.43 set string storage bs.string: _.str 42 43
execute if data storage bs.string: _{43:'"'} run data modify storage bs.string: _.43 set value '\\"'
execute if data storage bs.string: _{43:'\\'} run data modify storage bs.string: _.43 set value '\\\\'
function bs.string:utils/case/lookup/43 with storage bs.string: _
execute if score #c bs.ctx matches 43 run return run function bs.string:utils/pack/43 with storage bs.string: _
data modify storage bs.string: _.44 set string storage bs.string: _.str 43 44
execute if data storage bs.string: _{44:'"'} run data modify storage bs.string: _.44 set value '\\"'
execute if data storage bs.string: _{44:'\\'} run data modify storage bs.string: _.44 set value '\\\\'
function bs.string:utils/case/lookup/44 with storage bs.string: _
execute if score #c bs.ctx matches 44 run return run function bs.string:utils/pack/44 with storage bs.string: _
data modify storage bs.string: _.45 set string storage bs.string: _.str 44 45
execute if data storage bs.string: _{45:'"'} run data modify storage bs.string: _.45 set value '\\"'
execute if data storage bs.string: _{45:'\\'} run data modify storage bs.string: _.45 set value '\\\\'
function bs.string:utils/case/lookup/45 with storage bs.string: _
execute if score #c bs.ctx matches 45 run return run function bs.string:utils/pack/45 with storage bs.string: _
data modify storage bs.string: _.46 set string storage bs.string: _.str 45 46
execute if data storage bs.string: _{46:'"'} run data modify storage bs.string: _.46 set value '\\"'
execute if data storage bs.string: _{46:'\\'} run data modify storage bs.string: _.46 set value '\\\\'
function bs.string:utils/case/lookup/46 with storage bs.string: _
execute if score #c bs.ctx matches 46 run return run function bs.string:utils/pack/46 with storage bs.string: _
data modify storage bs.string: _.47 set string storage bs.string: _.str 46 47
execute if data storage bs.string: _{47:'"'} run data modify storage bs.string: _.47 set value '\\"'
execute if data storage bs.string: _{47:'\\'} run data modify storage bs.string: _.47 set value '\\\\'
function bs.string:utils/case/lookup/47 with storage bs.string: _
execute if score #c bs.ctx matches 47 run return run function bs.string:utils/pack/47 with storage bs.string: _
data modify storage bs.string: _.48 set string storage bs.string: _.str 47 48
execute if data storage bs.string: _{48:'"'} run data modify storage bs.string: _.48 set value '\\"'
execute if data storage bs.string: _{48:'\\'} run data modify storage bs.string: _.48 set value '\\\\'
function bs.string:utils/case/lookup/48 with storage bs.string: _
execute if score #c bs.ctx matches 48 run return run function bs.string:utils/pack/48 with storage bs.string: _
data modify storage bs.string: _.49 set string storage bs.string: _.str 48 49
execute if data storage bs.string: _{49:'"'} run data modify storage bs.string: _.49 set value '\\"'
execute if data storage bs.string: _{49:'\\'} run data modify storage bs.string: _.49 set value '\\\\'
function bs.string:utils/case/lookup/49 with storage bs.string: _
execute if score #c bs.ctx matches 49 run return run function bs.string:utils/pack/49 with storage bs.string: _
data modify storage bs.string: _.50 set string storage bs.string: _.str 49 50
execute if data storage bs.string: _{50:'"'} run data modify storage bs.string: _.50 set value '\\"'
execute if data storage bs.string: _{50:'\\'} run data modify storage bs.string: _.50 set value '\\\\'
function bs.string:utils/case/lookup/50 with storage bs.string: _
execute if score #c bs.ctx matches 50 run return run function bs.string:utils/pack/50 with storage bs.string: _
data modify storage bs.string: _.51 set string storage bs.string: _.str 50 51
execute if data storage bs.string: _{51:'"'} run data modify storage bs.string: _.51 set value '\\"'
execute if data storage bs.string: _{51:'\\'} run data modify storage bs.string: _.51 set value '\\\\'
function bs.string:utils/case/lookup/51 with storage bs.string: _
execute if score #c bs.ctx matches 51 run return run function bs.string:utils/pack/51 with storage bs.string: _
data modify storage bs.string: _.52 set string storage bs.string: _.str 51 52
execute if data storage bs.string: _{52:'"'} run data modify storage bs.string: _.52 set value '\\"'
execute if data storage bs.string: _{52:'\\'} run data modify storage bs.string: _.52 set value '\\\\'
function bs.string:utils/case/lookup/52 with storage bs.string: _
execute if score #c bs.ctx matches 52 run return run function bs.string:utils/pack/52 with storage bs.string: _
data modify storage bs.string: _.53 set string storage bs.string: _.str 52 53
execute if data storage bs.string: _{53:'"'} run data modify storage bs.string: _.53 set value '\\"'
execute if data storage bs.string: _{53:'\\'} run data modify storage bs.string: _.53 set value '\\\\'
function bs.string:utils/case/lookup/53 with storage bs.string: _
execute if score #c bs.ctx matches 53 run return run function bs.string:utils/pack/53 with storage bs.string: _
data modify storage bs.string: _.54 set string storage bs.string: _.str 53 54
execute if data storage bs.string: _{54:'"'} run data modify storage bs.string: _.54 set value '\\"'
execute if data storage bs.string: _{54:'\\'} run data modify storage bs.string: _.54 set value '\\\\'
function bs.string:utils/case/lookup/54 with storage bs.string: _
execute if score #c bs.ctx matches 54 run return run function bs.string:utils/pack/54 with storage bs.string: _
data modify storage bs.string: _.55 set string storage bs.string: _.str 54 55
execute if data storage bs.string: _{55:'"'} run data modify storage bs.string: _.55 set value '\\"'
execute if data storage bs.string: _{55:'\\'} run data modify storage bs.string: _.55 set value '\\\\'
function bs.string:utils/case/lookup/55 with storage bs.string: _
execute if score #c bs.ctx matches 55 run return run function bs.string:utils/pack/55 with storage bs.string: _
data modify storage bs.string: _.56 set string storage bs.string: _.str 55 56
execute if data storage bs.string: _{56:'"'} run data modify storage bs.string: _.56 set value '\\"'
execute if data storage bs.string: _{56:'\\'} run data modify storage bs.string: _.56 set value '\\\\'
function bs.string:utils/case/lookup/56 with storage bs.string: _
execute if score #c bs.ctx matches 56 run return run function bs.string:utils/pack/56 with storage bs.string: _
data modify storage bs.string: _.57 set string storage bs.string: _.str 56 57
execute if data storage bs.string: _{57:'"'} run data modify storage bs.string: _.57 set value '\\"'
execute if data storage bs.string: _{57:'\\'} run data modify storage bs.string: _.57 set value '\\\\'
function bs.string:utils/case/lookup/57 with storage bs.string: _
execute if score #c bs.ctx matches 57 run return run function bs.string:utils/pack/57 with storage bs.string: _
data modify storage bs.string: _.58 set string storage bs.string: _.str 57 58
execute if data storage bs.string: _{58:'"'} run data modify storage bs.string: _.58 set value '\\"'
execute if data storage bs.string: _{58:'\\'} run data modify storage bs.string: _.58 set value '\\\\'
function bs.string:utils/case/lookup/58 with storage bs.string: _
execute if score #c bs.ctx matches 58 run return run function bs.string:utils/pack/58 with storage bs.string: _
data modify storage bs.string: _.59 set string storage bs.string: _.str 58 59
execute if data storage bs.string: _{59:'"'} run data modify storage bs.string: _.59 set value '\\"'
execute if data storage bs.string: _{59:'\\'} run data modify storage bs.string: _.59 set value '\\\\'
function bs.string:utils/case/lookup/59 with storage bs.string: _
execute if score #c bs.ctx matches 59 run return run function bs.string:utils/pack/59 with storage bs.string: _
data modify storage bs.string: _.60 set string storage bs.string: _.str 59 60
execute if data storage bs.string: _{60:'"'} run data modify storage bs.string: _.60 set value '\\"'
execute if data storage bs.string: _{60:'\\'} run data modify storage bs.string: _.60 set value '\\\\'
function bs.string:utils/case/lookup/60 with storage bs.string: _
execute if score #c bs.ctx matches 60 run return run function bs.string:utils/pack/60 with storage bs.string: _
data modify storage bs.string: _.61 set string storage bs.string: _.str 60 61
execute if data storage bs.string: _{61:'"'} run data modify storage bs.string: _.61 set value '\\"'
execute if data storage bs.string: _{61:'\\'} run data modify storage bs.string: _.61 set value '\\\\'
function bs.string:utils/case/lookup/61 with storage bs.string: _
execute if score #c bs.ctx matches 61 run return run function bs.string:utils/pack/61 with storage bs.string: _
data modify storage bs.string: _.62 set string storage bs.string: _.str 61 62
execute if data storage bs.string: _{62:'"'} run data modify storage bs.string: _.62 set value '\\"'
execute if data storage bs.string: _{62:'\\'} run data modify storage bs.string: _.62 set value '\\\\'
function bs.string:utils/case/lookup/62 with storage bs.string: _
execute if score #c bs.ctx matches 62 run return run function bs.string:utils/pack/62 with storage bs.string: _
data modify storage bs.string: _.63 set string storage bs.string: _.str 62 63
execute if data storage bs.string: _{63:'"'} run data modify storage bs.string: _.63 set value '\\"'
execute if data storage bs.string: _{63:'\\'} run data modify storage bs.string: _.63 set value '\\\\'
function bs.string:utils/case/lookup/63 with storage bs.string: _
function bs.string:utils/pack/63 with storage bs.string: _
