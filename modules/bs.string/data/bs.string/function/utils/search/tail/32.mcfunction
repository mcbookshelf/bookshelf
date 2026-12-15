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

$data modify storage bs.string: _.cut set string storage bs.string: _.str 0 $(e32)
data modify storage bs.string: _.win set value []
data modify storage bs.string: _.win append string storage bs.string: _.cut 0 -31
data modify storage bs.string: _.win append string storage bs.string: _.cut 1 -30
data modify storage bs.string: _.win append string storage bs.string: _.cut 2 -29
data modify storage bs.string: _.win append string storage bs.string: _.cut 3 -28
data modify storage bs.string: _.win append string storage bs.string: _.cut 4 -27
data modify storage bs.string: _.win append string storage bs.string: _.cut 5 -26
data modify storage bs.string: _.win append string storage bs.string: _.cut 6 -25
data modify storage bs.string: _.win append string storage bs.string: _.cut 7 -24
data modify storage bs.string: _.win append string storage bs.string: _.cut 8 -23
data modify storage bs.string: _.win append string storage bs.string: _.cut 9 -22
data modify storage bs.string: _.win append string storage bs.string: _.cut 10 -21
data modify storage bs.string: _.win append string storage bs.string: _.cut 11 -20
data modify storage bs.string: _.win append string storage bs.string: _.cut 12 -19
data modify storage bs.string: _.win append string storage bs.string: _.cut 13 -18
data modify storage bs.string: _.win append string storage bs.string: _.cut 14 -17
data modify storage bs.string: _.win append string storage bs.string: _.cut 15 -16
data modify storage bs.string: _.win append string storage bs.string: _.cut 16 -15
data modify storage bs.string: _.win append string storage bs.string: _.cut 17 -14
data modify storage bs.string: _.win append string storage bs.string: _.cut 18 -13
data modify storage bs.string: _.win append string storage bs.string: _.cut 19 -12
data modify storage bs.string: _.win append string storage bs.string: _.cut 20 -11
data modify storage bs.string: _.win append string storage bs.string: _.cut 21 -10
data modify storage bs.string: _.win append string storage bs.string: _.cut 22 -9
data modify storage bs.string: _.win append string storage bs.string: _.cut 23 -8
data modify storage bs.string: _.win append string storage bs.string: _.cut 24 -7
data modify storage bs.string: _.win append string storage bs.string: _.cut 25 -6
data modify storage bs.string: _.win append string storage bs.string: _.cut 26 -5
data modify storage bs.string: _.win append string storage bs.string: _.cut 27 -4
data modify storage bs.string: _.win append string storage bs.string: _.cut 28 -3
data modify storage bs.string: _.win append string storage bs.string: _.cut 29 -2
data modify storage bs.string: _.win append string storage bs.string: _.cut 30 -1
data modify storage bs.string: _.win append string storage bs.string: _.cut 31
execute if score #q bs.ctx matches 1 store success score #h bs.ctx run function bs.string:utils/search/hit with storage bs.string: _
execute if score #q bs.ctx matches 0 run scoreboard players set #h bs.ctx 1
execute if score #h bs.ctx matches 1 run function bs.string:utils/search/scan/32
execute if data storage bs.string: _.rel[0] if score #e bs.ctx matches ..-1 run function bs.string:utils/search/found
execute if data storage bs.string: _.rel[0] if score #e bs.ctx matches 0.. run function bs.string:utils/search/found/disjoint
data modify storage bs.string: _.str set string storage bs.string: _.str 32
scoreboard players add #o bs.ctx 32
scoreboard players remove #c bs.ctx 32
