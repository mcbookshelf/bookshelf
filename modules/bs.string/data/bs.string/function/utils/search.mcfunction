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

scoreboard players set #o bs.ctx 0
execute store success score #q bs.ctx run function bs.string:utils/search/check with storage bs.string: _
execute store result storage bs.string: _.e1 int 1 run scoreboard players get #m bs.ctx
execute store result storage bs.string: _.e2 int 1 run scoreboard players add #m bs.ctx 1
execute store result storage bs.string: _.e4 int 1 run scoreboard players add #m bs.ctx 2
execute store result storage bs.string: _.e8 int 1 run scoreboard players add #m bs.ctx 4
execute store result storage bs.string: _.e16 int 1 run scoreboard players add #m bs.ctx 8
execute store result storage bs.string: _.e32 int 1 run scoreboard players add #m bs.ctx 16
execute store result storage bs.string: _.e64 int 1 run scoreboard players add #m bs.ctx 32
scoreboard players remove #m bs.ctx 63
execute if score #c bs.ctx matches 64.. run function bs.string:utils/search/chunk with storage bs.string: _
execute if score #c bs.ctx matches 32.. run function bs.string:utils/search/tail/32 with storage bs.string: _
execute if score #c bs.ctx matches 16.. run function bs.string:utils/search/tail/16 with storage bs.string: _
execute if score #c bs.ctx matches 8.. run function bs.string:utils/search/tail/8 with storage bs.string: _
execute if score #c bs.ctx matches 4.. run function bs.string:utils/search/tail/4 with storage bs.string: _
execute if score #c bs.ctx matches 2.. run function bs.string:utils/search/tail/2 with storage bs.string: _
execute if score #c bs.ctx matches 1.. run function bs.string:utils/search/tail/1 with storage bs.string: _
