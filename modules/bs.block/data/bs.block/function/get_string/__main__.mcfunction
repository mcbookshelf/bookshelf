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

data modify storage bs.block: args.b set compute block ~ ~ ~ integer bs.block:_block
execute unless block ~ ~ ~ #bs.block:has_state run return run function bs.block:get_string/id with storage bs.block: args
data modify storage bs.block: args.p set compute block ~ ~ ~ integer bs.block:_properties
data modify storage bs.block: args._l set compute block ~ ~ ~ integer bs.block:_get_string
function bs.block:get_string/run with storage bs.block: args
