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

data modify storage bs.string:split out set value []
data modify storage bs.string: _ set from storage bs.string:split in
data modify storage bs.string: _.substr set from storage bs.string: _.separator
execute store result score #c bs.ctx run data get storage bs.string: _.str
execute store result score #m bs.ctx run data get storage bs.string: _.substr

execute if score #m bs.ctx matches 0 if score #c bs.ctx matches 1.. run data modify storage bs.string:to_list in.str set from storage bs.string: _.str
execute if score #m bs.ctx matches 0 if score #c bs.ctx matches 1.. run function #bs.string:to_list
execute if score #m bs.ctx matches 0 if score #c bs.ctx matches 1.. run return run data modify storage bs.string:split out set from storage bs.string:to_list out
execute if score #m bs.ctx matches 0 run scoreboard players set #c bs.ctx -1

scoreboard players operation #c bs.ctx -= #m bs.ctx
scoreboard players add #c bs.ctx 1
execute store result score #r bs.ctx run data get storage bs.string: _.count
execute if score #r bs.ctx matches 0 if data storage bs.string: _.count run scoreboard players set #c bs.ctx 0
scoreboard players set #e bs.ctx 0
execute if score #c bs.ctx matches 1.. run function bs.string:utils/search
execute if data storage bs.string: _.abs[0] run function bs.string:split/next
execute store result storage bs.string: _.p int 1 run scoreboard players get #e bs.ctx
return run function bs.string:split/rest with storage bs.string: _
