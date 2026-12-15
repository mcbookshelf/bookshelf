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

$data modify storage bs.string: _.cut set string storage bs.string: _.str 0 $(e64)
data modify storage bs.string: _.win set value []
data modify storage bs.string: _.win append string storage bs.string: _.cut 0 -63
data modify storage bs.string: _.win append string storage bs.string: _.cut 1 -62
data modify storage bs.string: _.win append string storage bs.string: _.cut 2 -61
data modify storage bs.string: _.win append string storage bs.string: _.cut 3 -60
data modify storage bs.string: _.win append string storage bs.string: _.cut 4 -59
data modify storage bs.string: _.win append string storage bs.string: _.cut 5 -58
data modify storage bs.string: _.win append string storage bs.string: _.cut 6 -57
data modify storage bs.string: _.win append string storage bs.string: _.cut 7 -56
data modify storage bs.string: _.win append string storage bs.string: _.cut 8 -55
data modify storage bs.string: _.win append string storage bs.string: _.cut 9 -54
data modify storage bs.string: _.win append string storage bs.string: _.cut 10 -53
data modify storage bs.string: _.win append string storage bs.string: _.cut 11 -52
data modify storage bs.string: _.win append string storage bs.string: _.cut 12 -51
data modify storage bs.string: _.win append string storage bs.string: _.cut 13 -50
data modify storage bs.string: _.win append string storage bs.string: _.cut 14 -49
data modify storage bs.string: _.win append string storage bs.string: _.cut 15 -48
data modify storage bs.string: _.win append string storage bs.string: _.cut 16 -47
data modify storage bs.string: _.win append string storage bs.string: _.cut 17 -46
data modify storage bs.string: _.win append string storage bs.string: _.cut 18 -45
data modify storage bs.string: _.win append string storage bs.string: _.cut 19 -44
data modify storage bs.string: _.win append string storage bs.string: _.cut 20 -43
data modify storage bs.string: _.win append string storage bs.string: _.cut 21 -42
data modify storage bs.string: _.win append string storage bs.string: _.cut 22 -41
data modify storage bs.string: _.win append string storage bs.string: _.cut 23 -40
data modify storage bs.string: _.win append string storage bs.string: _.cut 24 -39
data modify storage bs.string: _.win append string storage bs.string: _.cut 25 -38
data modify storage bs.string: _.win append string storage bs.string: _.cut 26 -37
data modify storage bs.string: _.win append string storage bs.string: _.cut 27 -36
data modify storage bs.string: _.win append string storage bs.string: _.cut 28 -35
data modify storage bs.string: _.win append string storage bs.string: _.cut 29 -34
data modify storage bs.string: _.win append string storage bs.string: _.cut 30 -33
data modify storage bs.string: _.win append string storage bs.string: _.cut 31 -32
data modify storage bs.string: _.win append string storage bs.string: _.cut 32 -31
data modify storage bs.string: _.win append string storage bs.string: _.cut 33 -30
data modify storage bs.string: _.win append string storage bs.string: _.cut 34 -29
data modify storage bs.string: _.win append string storage bs.string: _.cut 35 -28
data modify storage bs.string: _.win append string storage bs.string: _.cut 36 -27
data modify storage bs.string: _.win append string storage bs.string: _.cut 37 -26
data modify storage bs.string: _.win append string storage bs.string: _.cut 38 -25
data modify storage bs.string: _.win append string storage bs.string: _.cut 39 -24
data modify storage bs.string: _.win append string storage bs.string: _.cut 40 -23
data modify storage bs.string: _.win append string storage bs.string: _.cut 41 -22
data modify storage bs.string: _.win append string storage bs.string: _.cut 42 -21
data modify storage bs.string: _.win append string storage bs.string: _.cut 43 -20
data modify storage bs.string: _.win append string storage bs.string: _.cut 44 -19
data modify storage bs.string: _.win append string storage bs.string: _.cut 45 -18
data modify storage bs.string: _.win append string storage bs.string: _.cut 46 -17
data modify storage bs.string: _.win append string storage bs.string: _.cut 47 -16
data modify storage bs.string: _.win append string storage bs.string: _.cut 48 -15
data modify storage bs.string: _.win append string storage bs.string: _.cut 49 -14
data modify storage bs.string: _.win append string storage bs.string: _.cut 50 -13
data modify storage bs.string: _.win append string storage bs.string: _.cut 51 -12
data modify storage bs.string: _.win append string storage bs.string: _.cut 52 -11
data modify storage bs.string: _.win append string storage bs.string: _.cut 53 -10
data modify storage bs.string: _.win append string storage bs.string: _.cut 54 -9
data modify storage bs.string: _.win append string storage bs.string: _.cut 55 -8
data modify storage bs.string: _.win append string storage bs.string: _.cut 56 -7
data modify storage bs.string: _.win append string storage bs.string: _.cut 57 -6
data modify storage bs.string: _.win append string storage bs.string: _.cut 58 -5
data modify storage bs.string: _.win append string storage bs.string: _.cut 59 -4
data modify storage bs.string: _.win append string storage bs.string: _.cut 60 -3
data modify storage bs.string: _.win append string storage bs.string: _.cut 61 -2
data modify storage bs.string: _.win append string storage bs.string: _.cut 62 -1
data modify storage bs.string: _.win append string storage bs.string: _.cut 63
execute if score #q bs.ctx matches 1 store success score #h bs.ctx run function bs.string:utils/search/hit with storage bs.string: _
execute if score #q bs.ctx matches 0 run scoreboard players set #h bs.ctx 1
execute if score #h bs.ctx matches 1 run function bs.string:utils/search/scan/64
execute if data storage bs.string: _.rel[0] if score #e bs.ctx matches ..-1 run function bs.string:utils/search/found
execute if data storage bs.string: _.rel[0] if score #e bs.ctx matches 0.. run function bs.string:utils/search/found/disjoint
data modify storage bs.string: _.str set string storage bs.string: _.str 64
scoreboard players add #o bs.ctx 64
scoreboard players remove #c bs.ctx 64
execute if score #c bs.ctx matches 64.. run function bs.string:utils/search/chunk with storage bs.string: _
