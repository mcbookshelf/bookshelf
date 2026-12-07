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

kill B5-0-0-0-1
forceload remove -30000000 1600

scoreboard objectives remove bs.ctx

scoreboard objectives remove bs.pos.x
scoreboard objectives remove bs.pos.y
scoreboard objectives remove bs.pos.z
scoreboard objectives remove bs.rot.h
scoreboard objectives remove bs.rot.v

data remove storage bs.position: x
data remove storage bs.position: y
data remove storage bs.position: z
data remove storage bs.position: h
data remove storage bs.position: v
data remove storage bs.position: pos
data remove storage bs.position: rel
data remove storage bs.position: rotation
