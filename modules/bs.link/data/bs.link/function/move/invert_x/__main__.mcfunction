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
execute store result score #a bs.ctx run data get storage bs.link: c.Pos[0] 16384
execute store result storage bs.link: move.x double 0.00006103515625 run scoreboard players operation #a bs.ctx -= @s bs.link.rx
scoreboard players operation @s bs.link.rx += #a bs.ctx
scoreboard players operation @s bs.link.rx += #a bs.ctx
