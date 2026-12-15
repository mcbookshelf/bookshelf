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

data modify storage bs.string:find out set value []
data modify storage bs.string: _ set from storage bs.string:find in
execute store result score #c bs.ctx run data get storage bs.string: _.str
execute store result score #m bs.ctx run data get storage bs.string: _.substr
execute if score #m bs.ctx matches 0 run return fail
scoreboard players operation #c bs.ctx -= #m bs.ctx
execute if score #c bs.ctx matches ..-1 run return fail
scoreboard players add #c bs.ctx 1

execute store success score #r bs.ctx unless data storage bs.string: _.count
execute if score #r bs.ctx matches 0 store result score #r bs.ctx run data get storage bs.string: _.count
execute if score #r bs.ctx matches 0 run return fail
scoreboard players set #e bs.ctx -1
function bs.string:utils/search
data modify storage bs.string:find out set from storage bs.string: _.abs
return run data get storage bs.string: _.abs[0]
