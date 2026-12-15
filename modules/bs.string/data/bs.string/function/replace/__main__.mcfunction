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

data modify storage bs.string: _ set from storage bs.string:replace in
data modify storage bs.string: _.substr set from storage bs.string: _.old
execute store result score #c bs.ctx run data get storage bs.string: _.str
execute store result score #m bs.ctx run data get storage bs.string: _.substr
execute if score #m bs.ctx matches 0 run return fail
scoreboard players operation #c bs.ctx -= #m bs.ctx
scoreboard players add #c bs.ctx 1
execute store result score #r bs.ctx run data get storage bs.string: _.count
execute if score #r bs.ctx matches 0 if data storage bs.string: _.count run scoreboard players set #c bs.ctx 0
scoreboard players set #e bs.ctx 0
execute if score #c bs.ctx matches 1.. run function bs.string:utils/search
execute unless data storage bs.string: _.abs[0] run return run data modify storage bs.string:replace out set from storage bs.string:replace in.str

data modify storage bs.string:concat in.list set value []
function bs.string:replace/next
execute store result storage bs.string: _.p int 1 run scoreboard players get #e bs.ctx
function bs.string:replace/rest with storage bs.string: _
execute unless function #bs.string:concat run return fail
data modify storage bs.string:replace out set from storage bs.string:concat out
return 1
