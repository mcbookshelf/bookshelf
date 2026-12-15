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

$data modify storage bs.string: _.cut set string storage bs.string: _.str 0 $(e8)
data modify storage bs.string: _.win set value []
data modify storage bs.string: _.win append string storage bs.string: _.cut 0 -7
data modify storage bs.string: _.win append string storage bs.string: _.cut 1 -6
data modify storage bs.string: _.win append string storage bs.string: _.cut 2 -5
data modify storage bs.string: _.win append string storage bs.string: _.cut 3 -4
data modify storage bs.string: _.win append string storage bs.string: _.cut 4 -3
data modify storage bs.string: _.win append string storage bs.string: _.cut 5 -2
data modify storage bs.string: _.win append string storage bs.string: _.cut 6 -1
data modify storage bs.string: _.win append string storage bs.string: _.cut 7
execute if score #q bs.ctx matches 1 store success score #h bs.ctx run function bs.string:utils/search/hit with storage bs.string: _
execute if score #q bs.ctx matches 0 run scoreboard players set #h bs.ctx 1
execute if score #h bs.ctx matches 1 run function bs.string:utils/search/scan/8
execute if data storage bs.string: _.rel[0] if score #e bs.ctx matches ..-1 run function bs.string:utils/search/found
execute if data storage bs.string: _.rel[0] if score #e bs.ctx matches 0.. run function bs.string:utils/search/found/disjoint
data modify storage bs.string: _.str set string storage bs.string: _.str 8
scoreboard players add #o bs.ctx 8
scoreboard players remove #c bs.ctx 8
