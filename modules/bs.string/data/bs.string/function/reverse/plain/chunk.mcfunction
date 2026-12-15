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
data modify storage bs.string: _.2 set string storage bs.string: _.str -2 -1
data modify storage bs.string: _.3 set string storage bs.string: _.str -3 -2
data modify storage bs.string: _.4 set string storage bs.string: _.str -4 -3
data modify storage bs.string: _.5 set string storage bs.string: _.str -5 -4
data modify storage bs.string: _.6 set string storage bs.string: _.str -6 -5
data modify storage bs.string: _.7 set string storage bs.string: _.str -7 -6
data modify storage bs.string: _.8 set string storage bs.string: _.str -8 -7
data modify storage bs.string: _.9 set string storage bs.string: _.str -9 -8
data modify storage bs.string: _.10 set string storage bs.string: _.str -10 -9
data modify storage bs.string: _.11 set string storage bs.string: _.str -11 -10
data modify storage bs.string: _.12 set string storage bs.string: _.str -12 -11
data modify storage bs.string: _.13 set string storage bs.string: _.str -13 -12
data modify storage bs.string: _.14 set string storage bs.string: _.str -14 -13
data modify storage bs.string: _.15 set string storage bs.string: _.str -15 -14
data modify storage bs.string: _.16 set string storage bs.string: _.str -16 -15
data modify storage bs.string: _.17 set string storage bs.string: _.str -17 -16
data modify storage bs.string: _.18 set string storage bs.string: _.str -18 -17
data modify storage bs.string: _.19 set string storage bs.string: _.str -19 -18
data modify storage bs.string: _.20 set string storage bs.string: _.str -20 -19
data modify storage bs.string: _.21 set string storage bs.string: _.str -21 -20
data modify storage bs.string: _.22 set string storage bs.string: _.str -22 -21
data modify storage bs.string: _.23 set string storage bs.string: _.str -23 -22
data modify storage bs.string: _.24 set string storage bs.string: _.str -24 -23
data modify storage bs.string: _.25 set string storage bs.string: _.str -25 -24
data modify storage bs.string: _.26 set string storage bs.string: _.str -26 -25
data modify storage bs.string: _.27 set string storage bs.string: _.str -27 -26
data modify storage bs.string: _.28 set string storage bs.string: _.str -28 -27
data modify storage bs.string: _.29 set string storage bs.string: _.str -29 -28
data modify storage bs.string: _.30 set string storage bs.string: _.str -30 -29
data modify storage bs.string: _.31 set string storage bs.string: _.str -31 -30
data modify storage bs.string: _.32 set string storage bs.string: _.str -32 -31
data modify storage bs.string: _.33 set string storage bs.string: _.str -33 -32
data modify storage bs.string: _.34 set string storage bs.string: _.str -34 -33
data modify storage bs.string: _.35 set string storage bs.string: _.str -35 -34
data modify storage bs.string: _.36 set string storage bs.string: _.str -36 -35
data modify storage bs.string: _.37 set string storage bs.string: _.str -37 -36
data modify storage bs.string: _.38 set string storage bs.string: _.str -38 -37
data modify storage bs.string: _.39 set string storage bs.string: _.str -39 -38
data modify storage bs.string: _.40 set string storage bs.string: _.str -40 -39
data modify storage bs.string: _.41 set string storage bs.string: _.str -41 -40
data modify storage bs.string: _.42 set string storage bs.string: _.str -42 -41
data modify storage bs.string: _.43 set string storage bs.string: _.str -43 -42
data modify storage bs.string: _.44 set string storage bs.string: _.str -44 -43
data modify storage bs.string: _.45 set string storage bs.string: _.str -45 -44
data modify storage bs.string: _.46 set string storage bs.string: _.str -46 -45
data modify storage bs.string: _.47 set string storage bs.string: _.str -47 -46
data modify storage bs.string: _.48 set string storage bs.string: _.str -48 -47
data modify storage bs.string: _.49 set string storage bs.string: _.str -49 -48
data modify storage bs.string: _.50 set string storage bs.string: _.str -50 -49
data modify storage bs.string: _.51 set string storage bs.string: _.str -51 -50
data modify storage bs.string: _.52 set string storage bs.string: _.str -52 -51
data modify storage bs.string: _.53 set string storage bs.string: _.str -53 -52
data modify storage bs.string: _.54 set string storage bs.string: _.str -54 -53
data modify storage bs.string: _.55 set string storage bs.string: _.str -55 -54
data modify storage bs.string: _.56 set string storage bs.string: _.str -56 -55
data modify storage bs.string: _.57 set string storage bs.string: _.str -57 -56
data modify storage bs.string: _.58 set string storage bs.string: _.str -58 -57
data modify storage bs.string: _.59 set string storage bs.string: _.str -59 -58
data modify storage bs.string: _.60 set string storage bs.string: _.str -60 -59
data modify storage bs.string: _.61 set string storage bs.string: _.str -61 -60
data modify storage bs.string: _.62 set string storage bs.string: _.str -62 -61
data modify storage bs.string: _.63 set string storage bs.string: _.str -63 -62
data modify storage bs.string: _.64 set string storage bs.string: _.str -64 -63
scoreboard players remove #c bs.ctx 64
data modify storage bs.string: _.str set string storage bs.string: _.str 0 -64
function bs.string:utils/pack/64 with storage bs.string: _
execute if score #c bs.ctx matches 64.. run function bs.string:reverse/plain/chunk
