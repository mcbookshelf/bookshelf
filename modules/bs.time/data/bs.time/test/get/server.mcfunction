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

execute in minecraft:overworld run data remove block -30000000 0 1605 LastOutput
await delay 1t

assert function #bs.time:get
assert result 0..23 run data get storage bs.time:get out.hours
assert result 0..59 run data get storage bs.time:get out.minutes
assert result 0..59 run data get storage bs.time:get out.seconds
