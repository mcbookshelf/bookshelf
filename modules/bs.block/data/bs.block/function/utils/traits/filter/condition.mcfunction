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

data modify storage bs.block: args._k set value []
$data modify storage bs.block: args._k append from storage bs.block: args._c[{condition:"$(condition)"}]
execute if data storage bs.block: args._k[0] run data modify storage bs.block: args._c set from storage bs.block: args._k
execute if data storage bs.block: args._k[0] run return 1
data modify storage bs.block: args._k append from storage bs.block: args._c[{condition:""}]
execute if data storage bs.block: args._k[0] run data modify storage bs.block: args._c set from storage bs.block: args._k
return fail
