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

data remove storage bs.time:get out
execute in minecraft:overworld run data modify storage bs.time:get out.hours set string block -30000000 0 1605 LastOutput.text 1 9
execute unless data storage bs.time:get out run return fail

data modify storage bs.time:get out.minutes set string storage bs.time:get out.hours 3 5
data modify storage bs.time:get out.seconds set string storage bs.time:get out.hours 6 8
data modify storage bs.time:get out.hours set string storage bs.time:get out.hours 0 2
return run function bs.time:get/parse with storage bs.time:get out
