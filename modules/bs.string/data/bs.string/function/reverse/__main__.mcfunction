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

execute store result score #c bs.ctx run data get storage bs.string:reverse in.str
execute if score #c bs.ctx matches ..1 run data modify storage bs.string:reverse out set from storage bs.string:reverse in.str
execute if score #c bs.ctx matches ..1 run return 1
execute if score #c bs.ctx matches 32769.. run return fail

data modify storage bs.string: _ set from storage bs.string:reverse in
execute store success score #q bs.ctx run function bs.string:utils/check with storage bs.string: _
data modify storage bs.string: _.out set value ["_"]
execute if score #q bs.ctx matches 1 if score #c bs.ctx matches 64.. run function bs.string:reverse/plain/chunk
execute if score #q bs.ctx matches 1 if score #c bs.ctx matches 1.. run function bs.string:reverse/plain/tail
execute if score #q bs.ctx matches 0 if score #c bs.ctx matches 64.. run function bs.string:reverse/escape/chunk
execute if score #q bs.ctx matches 0 if score #c bs.ctx matches 1.. run function bs.string:reverse/escape/tail

execute if data storage bs.string: _.out[2] run function bs.string:utils/fold
data modify storage bs.string:reverse out set string storage bs.string: _.out[1] 1
return 1
