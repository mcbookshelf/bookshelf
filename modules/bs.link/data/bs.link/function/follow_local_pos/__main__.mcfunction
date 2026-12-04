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

execute store result storage bs.link: x double 0.00006103515625 run scoreboard players get @s bs.link.lx
execute store result storage bs.link: y double 0.00006103515625 run scoreboard players get @s bs.link.ly
execute store result storage bs.link: z double 0.00006103515625 run scoreboard players get @s bs.link.lz
scoreboard players operation #l bs.ctx = @s bs.link.to
execute at @s positioned as @n[predicate=bs.link:_parent,sort=arbitrary] rotated as @n[predicate=bs.link:_parent,sort=arbitrary] run return run function bs.link:follow_local_pos/apply with storage bs.link:
return fail
