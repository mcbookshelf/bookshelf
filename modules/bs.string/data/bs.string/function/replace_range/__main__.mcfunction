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

data modify storage bs.string:concat in.list set value []
function bs.string:replace_range/cut with storage bs.string:replace_range in
execute unless data storage bs.string:concat in.list[2] run return fail
execute unless function #bs.string:concat run return fail
data modify storage bs.string:replace_range out set from storage bs.string:concat out
return 1
