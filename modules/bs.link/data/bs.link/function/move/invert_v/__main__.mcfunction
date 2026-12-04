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

execute if score #r bs.ctx matches 0 run return fail
execute store result storage bs.link: move.v float 0.00006103515625 store result score #a bs.ctx run compute default float {type:sub,left:{type:mul,inputs:[{type:sub,left:{type:storage,storage:"bs.link:",path:"c.Rotation[1]"},right:{type:storage,storage:"bs.link:",path:"p.Rotation[1]"}},16384]},right:{type:from_int,input:{type:score,target:"this",score:"bs.link.lv"}}}
scoreboard players operation @s bs.link.lv += #a bs.ctx
scoreboard players operation @s bs.link.lv += #a bs.ctx
