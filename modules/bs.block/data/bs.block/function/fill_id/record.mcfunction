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

$data modify storage bs.block: args set from storage bs.block: blocks."$(id)".args
$data modify storage bs.block: args merge from storage bs.block: properties[$(p)]
data modify storage bs.block: args._mode set value "replace"
execute if data storage bs.block:fill_id in{mode:"destroy"} run data modify storage bs.block: args._mode set value "destroy"
execute if data storage bs.block:fill_id in{mode:"keep"} run data modify storage bs.block: args._mode set value "keep"
execute if data storage bs.block:fill_id in{mode:"strict"} run data modify storage bs.block: args._mode set value "strict"
function bs.block:fill_id/dispatch with storage bs.block: args
