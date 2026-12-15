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
execute unless data storage bs.block: args._l run return fail
execute if data storage bs.block: args{_l:0} run return 0
data modify storage bs.block: args._p merge from storage bs.block:state value.properties
data modify storage bs.block: args merge from storage bs.block:state value.properties
$data modify storage bs.block: args._w set from storage bs.block: properties[$(p)]
function bs.block:merge_properties/dispatch with storage bs.block: args
data modify storage bs.block:state value.properties set from storage bs.block: args._p
