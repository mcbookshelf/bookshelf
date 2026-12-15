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

data modify storage bs.string: _.cur set from storage bs.string: _.pcs[0]
data remove storage bs.string: _.pcs[0]
execute if data storage bs.string: _.cur.text run data modify storage bs.string:concat in.list append from storage bs.string: _.cur.text
execute if data storage bs.string: _.cur.text run data modify storage bs.string:concat in.list append from storage bs.string: _.cur.extra[]
execute if data storage bs.string: _{cur:" "} unless data storage bs.string: _{prev:'"'} unless data storage bs.string: _{prev:"'"} run data modify storage bs.string: _.cur set value ""
execute unless data storage bs.string: _{cur:""} unless data storage bs.string: _.cur.text run data modify storage bs.string:concat in.list append from storage bs.string: _.cur
data modify storage bs.string: _.prev set from storage bs.string: _.cur
execute if data storage bs.string: _.pcs[0] run function bs.string:to_string/strip
