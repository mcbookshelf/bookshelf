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

execute store result score #i bs.ctx run data get storage bs.string: _.rel[0]
data remove storage bs.string: _.rel[0]
scoreboard players operation #i bs.ctx += #o bs.ctx
execute if score #i bs.ctx < #e bs.ctx run return run execute if data storage bs.string: _.rel[0] run function bs.string:utils/search/found/disjoint
data modify storage bs.string: _.abs append value {}
execute store result storage bs.string: _.abs[-1].p int 1 run scoreboard players get #e bs.ctx
execute store result storage bs.string: _.abs[-1].i int 1 run scoreboard players get #i bs.ctx
scoreboard players operation #e bs.ctx = #i bs.ctx
scoreboard players operation #e bs.ctx += #m bs.ctx
scoreboard players remove #r bs.ctx 1
execute if score #r bs.ctx matches 0 run return run scoreboard players set #c bs.ctx 0
execute if data storage bs.string: _.rel[0] run function bs.string:utils/search/found/disjoint
