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

scoreboard objectives remove bs.ctx

scoreboard objectives remove bs.link.rx
scoreboard objectives remove bs.link.ry
scoreboard objectives remove bs.link.rz
scoreboard objectives remove bs.link.lx
scoreboard objectives remove bs.link.ly
scoreboard objectives remove bs.link.lz
scoreboard objectives remove bs.link.lh
scoreboard objectives remove bs.link.lv
scoreboard objectives remove bs.link.to

data remove storage bs.link: x
data remove storage bs.link: y
data remove storage bs.link: z
data remove storage bs.link: move
data remove storage bs.link: p
data remove storage bs.link: c
