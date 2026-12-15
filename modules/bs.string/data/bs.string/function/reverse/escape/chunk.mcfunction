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

data modify storage bs.string: _.1 set string storage bs.string: _.str -1
execute if data storage bs.string: _{1:'"'} run data modify storage bs.string: _.1 set value '\\"'
execute if data storage bs.string: _{1:'\\'} run data modify storage bs.string: _.1 set value '\\\\'
data modify storage bs.string: _.2 set string storage bs.string: _.str -2 -1
execute if data storage bs.string: _{2:'"'} run data modify storage bs.string: _.2 set value '\\"'
execute if data storage bs.string: _{2:'\\'} run data modify storage bs.string: _.2 set value '\\\\'
data modify storage bs.string: _.3 set string storage bs.string: _.str -3 -2
execute if data storage bs.string: _{3:'"'} run data modify storage bs.string: _.3 set value '\\"'
execute if data storage bs.string: _{3:'\\'} run data modify storage bs.string: _.3 set value '\\\\'
data modify storage bs.string: _.4 set string storage bs.string: _.str -4 -3
execute if data storage bs.string: _{4:'"'} run data modify storage bs.string: _.4 set value '\\"'
execute if data storage bs.string: _{4:'\\'} run data modify storage bs.string: _.4 set value '\\\\'
data modify storage bs.string: _.5 set string storage bs.string: _.str -5 -4
execute if data storage bs.string: _{5:'"'} run data modify storage bs.string: _.5 set value '\\"'
execute if data storage bs.string: _{5:'\\'} run data modify storage bs.string: _.5 set value '\\\\'
data modify storage bs.string: _.6 set string storage bs.string: _.str -6 -5
execute if data storage bs.string: _{6:'"'} run data modify storage bs.string: _.6 set value '\\"'
execute if data storage bs.string: _{6:'\\'} run data modify storage bs.string: _.6 set value '\\\\'
data modify storage bs.string: _.7 set string storage bs.string: _.str -7 -6
execute if data storage bs.string: _{7:'"'} run data modify storage bs.string: _.7 set value '\\"'
execute if data storage bs.string: _{7:'\\'} run data modify storage bs.string: _.7 set value '\\\\'
data modify storage bs.string: _.8 set string storage bs.string: _.str -8 -7
execute if data storage bs.string: _{8:'"'} run data modify storage bs.string: _.8 set value '\\"'
execute if data storage bs.string: _{8:'\\'} run data modify storage bs.string: _.8 set value '\\\\'
data modify storage bs.string: _.9 set string storage bs.string: _.str -9 -8
execute if data storage bs.string: _{9:'"'} run data modify storage bs.string: _.9 set value '\\"'
execute if data storage bs.string: _{9:'\\'} run data modify storage bs.string: _.9 set value '\\\\'
data modify storage bs.string: _.10 set string storage bs.string: _.str -10 -9
execute if data storage bs.string: _{10:'"'} run data modify storage bs.string: _.10 set value '\\"'
execute if data storage bs.string: _{10:'\\'} run data modify storage bs.string: _.10 set value '\\\\'
data modify storage bs.string: _.11 set string storage bs.string: _.str -11 -10
execute if data storage bs.string: _{11:'"'} run data modify storage bs.string: _.11 set value '\\"'
execute if data storage bs.string: _{11:'\\'} run data modify storage bs.string: _.11 set value '\\\\'
data modify storage bs.string: _.12 set string storage bs.string: _.str -12 -11
execute if data storage bs.string: _{12:'"'} run data modify storage bs.string: _.12 set value '\\"'
execute if data storage bs.string: _{12:'\\'} run data modify storage bs.string: _.12 set value '\\\\'
data modify storage bs.string: _.13 set string storage bs.string: _.str -13 -12
execute if data storage bs.string: _{13:'"'} run data modify storage bs.string: _.13 set value '\\"'
execute if data storage bs.string: _{13:'\\'} run data modify storage bs.string: _.13 set value '\\\\'
data modify storage bs.string: _.14 set string storage bs.string: _.str -14 -13
execute if data storage bs.string: _{14:'"'} run data modify storage bs.string: _.14 set value '\\"'
execute if data storage bs.string: _{14:'\\'} run data modify storage bs.string: _.14 set value '\\\\'
data modify storage bs.string: _.15 set string storage bs.string: _.str -15 -14
execute if data storage bs.string: _{15:'"'} run data modify storage bs.string: _.15 set value '\\"'
execute if data storage bs.string: _{15:'\\'} run data modify storage bs.string: _.15 set value '\\\\'
data modify storage bs.string: _.16 set string storage bs.string: _.str -16 -15
execute if data storage bs.string: _{16:'"'} run data modify storage bs.string: _.16 set value '\\"'
execute if data storage bs.string: _{16:'\\'} run data modify storage bs.string: _.16 set value '\\\\'
data modify storage bs.string: _.17 set string storage bs.string: _.str -17 -16
execute if data storage bs.string: _{17:'"'} run data modify storage bs.string: _.17 set value '\\"'
execute if data storage bs.string: _{17:'\\'} run data modify storage bs.string: _.17 set value '\\\\'
data modify storage bs.string: _.18 set string storage bs.string: _.str -18 -17
execute if data storage bs.string: _{18:'"'} run data modify storage bs.string: _.18 set value '\\"'
execute if data storage bs.string: _{18:'\\'} run data modify storage bs.string: _.18 set value '\\\\'
data modify storage bs.string: _.19 set string storage bs.string: _.str -19 -18
execute if data storage bs.string: _{19:'"'} run data modify storage bs.string: _.19 set value '\\"'
execute if data storage bs.string: _{19:'\\'} run data modify storage bs.string: _.19 set value '\\\\'
data modify storage bs.string: _.20 set string storage bs.string: _.str -20 -19
execute if data storage bs.string: _{20:'"'} run data modify storage bs.string: _.20 set value '\\"'
execute if data storage bs.string: _{20:'\\'} run data modify storage bs.string: _.20 set value '\\\\'
data modify storage bs.string: _.21 set string storage bs.string: _.str -21 -20
execute if data storage bs.string: _{21:'"'} run data modify storage bs.string: _.21 set value '\\"'
execute if data storage bs.string: _{21:'\\'} run data modify storage bs.string: _.21 set value '\\\\'
data modify storage bs.string: _.22 set string storage bs.string: _.str -22 -21
execute if data storage bs.string: _{22:'"'} run data modify storage bs.string: _.22 set value '\\"'
execute if data storage bs.string: _{22:'\\'} run data modify storage bs.string: _.22 set value '\\\\'
data modify storage bs.string: _.23 set string storage bs.string: _.str -23 -22
execute if data storage bs.string: _{23:'"'} run data modify storage bs.string: _.23 set value '\\"'
execute if data storage bs.string: _{23:'\\'} run data modify storage bs.string: _.23 set value '\\\\'
data modify storage bs.string: _.24 set string storage bs.string: _.str -24 -23
execute if data storage bs.string: _{24:'"'} run data modify storage bs.string: _.24 set value '\\"'
execute if data storage bs.string: _{24:'\\'} run data modify storage bs.string: _.24 set value '\\\\'
data modify storage bs.string: _.25 set string storage bs.string: _.str -25 -24
execute if data storage bs.string: _{25:'"'} run data modify storage bs.string: _.25 set value '\\"'
execute if data storage bs.string: _{25:'\\'} run data modify storage bs.string: _.25 set value '\\\\'
data modify storage bs.string: _.26 set string storage bs.string: _.str -26 -25
execute if data storage bs.string: _{26:'"'} run data modify storage bs.string: _.26 set value '\\"'
execute if data storage bs.string: _{26:'\\'} run data modify storage bs.string: _.26 set value '\\\\'
data modify storage bs.string: _.27 set string storage bs.string: _.str -27 -26
execute if data storage bs.string: _{27:'"'} run data modify storage bs.string: _.27 set value '\\"'
execute if data storage bs.string: _{27:'\\'} run data modify storage bs.string: _.27 set value '\\\\'
data modify storage bs.string: _.28 set string storage bs.string: _.str -28 -27
execute if data storage bs.string: _{28:'"'} run data modify storage bs.string: _.28 set value '\\"'
execute if data storage bs.string: _{28:'\\'} run data modify storage bs.string: _.28 set value '\\\\'
data modify storage bs.string: _.29 set string storage bs.string: _.str -29 -28
execute if data storage bs.string: _{29:'"'} run data modify storage bs.string: _.29 set value '\\"'
execute if data storage bs.string: _{29:'\\'} run data modify storage bs.string: _.29 set value '\\\\'
data modify storage bs.string: _.30 set string storage bs.string: _.str -30 -29
execute if data storage bs.string: _{30:'"'} run data modify storage bs.string: _.30 set value '\\"'
execute if data storage bs.string: _{30:'\\'} run data modify storage bs.string: _.30 set value '\\\\'
data modify storage bs.string: _.31 set string storage bs.string: _.str -31 -30
execute if data storage bs.string: _{31:'"'} run data modify storage bs.string: _.31 set value '\\"'
execute if data storage bs.string: _{31:'\\'} run data modify storage bs.string: _.31 set value '\\\\'
data modify storage bs.string: _.32 set string storage bs.string: _.str -32 -31
execute if data storage bs.string: _{32:'"'} run data modify storage bs.string: _.32 set value '\\"'
execute if data storage bs.string: _{32:'\\'} run data modify storage bs.string: _.32 set value '\\\\'
data modify storage bs.string: _.33 set string storage bs.string: _.str -33 -32
execute if data storage bs.string: _{33:'"'} run data modify storage bs.string: _.33 set value '\\"'
execute if data storage bs.string: _{33:'\\'} run data modify storage bs.string: _.33 set value '\\\\'
data modify storage bs.string: _.34 set string storage bs.string: _.str -34 -33
execute if data storage bs.string: _{34:'"'} run data modify storage bs.string: _.34 set value '\\"'
execute if data storage bs.string: _{34:'\\'} run data modify storage bs.string: _.34 set value '\\\\'
data modify storage bs.string: _.35 set string storage bs.string: _.str -35 -34
execute if data storage bs.string: _{35:'"'} run data modify storage bs.string: _.35 set value '\\"'
execute if data storage bs.string: _{35:'\\'} run data modify storage bs.string: _.35 set value '\\\\'
data modify storage bs.string: _.36 set string storage bs.string: _.str -36 -35
execute if data storage bs.string: _{36:'"'} run data modify storage bs.string: _.36 set value '\\"'
execute if data storage bs.string: _{36:'\\'} run data modify storage bs.string: _.36 set value '\\\\'
data modify storage bs.string: _.37 set string storage bs.string: _.str -37 -36
execute if data storage bs.string: _{37:'"'} run data modify storage bs.string: _.37 set value '\\"'
execute if data storage bs.string: _{37:'\\'} run data modify storage bs.string: _.37 set value '\\\\'
data modify storage bs.string: _.38 set string storage bs.string: _.str -38 -37
execute if data storage bs.string: _{38:'"'} run data modify storage bs.string: _.38 set value '\\"'
execute if data storage bs.string: _{38:'\\'} run data modify storage bs.string: _.38 set value '\\\\'
data modify storage bs.string: _.39 set string storage bs.string: _.str -39 -38
execute if data storage bs.string: _{39:'"'} run data modify storage bs.string: _.39 set value '\\"'
execute if data storage bs.string: _{39:'\\'} run data modify storage bs.string: _.39 set value '\\\\'
data modify storage bs.string: _.40 set string storage bs.string: _.str -40 -39
execute if data storage bs.string: _{40:'"'} run data modify storage bs.string: _.40 set value '\\"'
execute if data storage bs.string: _{40:'\\'} run data modify storage bs.string: _.40 set value '\\\\'
data modify storage bs.string: _.41 set string storage bs.string: _.str -41 -40
execute if data storage bs.string: _{41:'"'} run data modify storage bs.string: _.41 set value '\\"'
execute if data storage bs.string: _{41:'\\'} run data modify storage bs.string: _.41 set value '\\\\'
data modify storage bs.string: _.42 set string storage bs.string: _.str -42 -41
execute if data storage bs.string: _{42:'"'} run data modify storage bs.string: _.42 set value '\\"'
execute if data storage bs.string: _{42:'\\'} run data modify storage bs.string: _.42 set value '\\\\'
data modify storage bs.string: _.43 set string storage bs.string: _.str -43 -42
execute if data storage bs.string: _{43:'"'} run data modify storage bs.string: _.43 set value '\\"'
execute if data storage bs.string: _{43:'\\'} run data modify storage bs.string: _.43 set value '\\\\'
data modify storage bs.string: _.44 set string storage bs.string: _.str -44 -43
execute if data storage bs.string: _{44:'"'} run data modify storage bs.string: _.44 set value '\\"'
execute if data storage bs.string: _{44:'\\'} run data modify storage bs.string: _.44 set value '\\\\'
data modify storage bs.string: _.45 set string storage bs.string: _.str -45 -44
execute if data storage bs.string: _{45:'"'} run data modify storage bs.string: _.45 set value '\\"'
execute if data storage bs.string: _{45:'\\'} run data modify storage bs.string: _.45 set value '\\\\'
data modify storage bs.string: _.46 set string storage bs.string: _.str -46 -45
execute if data storage bs.string: _{46:'"'} run data modify storage bs.string: _.46 set value '\\"'
execute if data storage bs.string: _{46:'\\'} run data modify storage bs.string: _.46 set value '\\\\'
data modify storage bs.string: _.47 set string storage bs.string: _.str -47 -46
execute if data storage bs.string: _{47:'"'} run data modify storage bs.string: _.47 set value '\\"'
execute if data storage bs.string: _{47:'\\'} run data modify storage bs.string: _.47 set value '\\\\'
data modify storage bs.string: _.48 set string storage bs.string: _.str -48 -47
execute if data storage bs.string: _{48:'"'} run data modify storage bs.string: _.48 set value '\\"'
execute if data storage bs.string: _{48:'\\'} run data modify storage bs.string: _.48 set value '\\\\'
data modify storage bs.string: _.49 set string storage bs.string: _.str -49 -48
execute if data storage bs.string: _{49:'"'} run data modify storage bs.string: _.49 set value '\\"'
execute if data storage bs.string: _{49:'\\'} run data modify storage bs.string: _.49 set value '\\\\'
data modify storage bs.string: _.50 set string storage bs.string: _.str -50 -49
execute if data storage bs.string: _{50:'"'} run data modify storage bs.string: _.50 set value '\\"'
execute if data storage bs.string: _{50:'\\'} run data modify storage bs.string: _.50 set value '\\\\'
data modify storage bs.string: _.51 set string storage bs.string: _.str -51 -50
execute if data storage bs.string: _{51:'"'} run data modify storage bs.string: _.51 set value '\\"'
execute if data storage bs.string: _{51:'\\'} run data modify storage bs.string: _.51 set value '\\\\'
data modify storage bs.string: _.52 set string storage bs.string: _.str -52 -51
execute if data storage bs.string: _{52:'"'} run data modify storage bs.string: _.52 set value '\\"'
execute if data storage bs.string: _{52:'\\'} run data modify storage bs.string: _.52 set value '\\\\'
data modify storage bs.string: _.53 set string storage bs.string: _.str -53 -52
execute if data storage bs.string: _{53:'"'} run data modify storage bs.string: _.53 set value '\\"'
execute if data storage bs.string: _{53:'\\'} run data modify storage bs.string: _.53 set value '\\\\'
data modify storage bs.string: _.54 set string storage bs.string: _.str -54 -53
execute if data storage bs.string: _{54:'"'} run data modify storage bs.string: _.54 set value '\\"'
execute if data storage bs.string: _{54:'\\'} run data modify storage bs.string: _.54 set value '\\\\'
data modify storage bs.string: _.55 set string storage bs.string: _.str -55 -54
execute if data storage bs.string: _{55:'"'} run data modify storage bs.string: _.55 set value '\\"'
execute if data storage bs.string: _{55:'\\'} run data modify storage bs.string: _.55 set value '\\\\'
data modify storage bs.string: _.56 set string storage bs.string: _.str -56 -55
execute if data storage bs.string: _{56:'"'} run data modify storage bs.string: _.56 set value '\\"'
execute if data storage bs.string: _{56:'\\'} run data modify storage bs.string: _.56 set value '\\\\'
data modify storage bs.string: _.57 set string storage bs.string: _.str -57 -56
execute if data storage bs.string: _{57:'"'} run data modify storage bs.string: _.57 set value '\\"'
execute if data storage bs.string: _{57:'\\'} run data modify storage bs.string: _.57 set value '\\\\'
data modify storage bs.string: _.58 set string storage bs.string: _.str -58 -57
execute if data storage bs.string: _{58:'"'} run data modify storage bs.string: _.58 set value '\\"'
execute if data storage bs.string: _{58:'\\'} run data modify storage bs.string: _.58 set value '\\\\'
data modify storage bs.string: _.59 set string storage bs.string: _.str -59 -58
execute if data storage bs.string: _{59:'"'} run data modify storage bs.string: _.59 set value '\\"'
execute if data storage bs.string: _{59:'\\'} run data modify storage bs.string: _.59 set value '\\\\'
data modify storage bs.string: _.60 set string storage bs.string: _.str -60 -59
execute if data storage bs.string: _{60:'"'} run data modify storage bs.string: _.60 set value '\\"'
execute if data storage bs.string: _{60:'\\'} run data modify storage bs.string: _.60 set value '\\\\'
data modify storage bs.string: _.61 set string storage bs.string: _.str -61 -60
execute if data storage bs.string: _{61:'"'} run data modify storage bs.string: _.61 set value '\\"'
execute if data storage bs.string: _{61:'\\'} run data modify storage bs.string: _.61 set value '\\\\'
data modify storage bs.string: _.62 set string storage bs.string: _.str -62 -61
execute if data storage bs.string: _{62:'"'} run data modify storage bs.string: _.62 set value '\\"'
execute if data storage bs.string: _{62:'\\'} run data modify storage bs.string: _.62 set value '\\\\'
data modify storage bs.string: _.63 set string storage bs.string: _.str -63 -62
execute if data storage bs.string: _{63:'"'} run data modify storage bs.string: _.63 set value '\\"'
execute if data storage bs.string: _{63:'\\'} run data modify storage bs.string: _.63 set value '\\\\'
data modify storage bs.string: _.64 set string storage bs.string: _.str -64 -63
execute if data storage bs.string: _{64:'"'} run data modify storage bs.string: _.64 set value '\\"'
execute if data storage bs.string: _{64:'\\'} run data modify storage bs.string: _.64 set value '\\\\'
scoreboard players remove #c bs.ctx 64
data modify storage bs.string: _.str set string storage bs.string: _.str 0 -64
function bs.string:utils/pack/64 with storage bs.string: _
execute if score #c bs.ctx matches 64.. run function bs.string:reverse/escape/chunk
