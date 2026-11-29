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

execute store result score #n bs.ctx run data get storage bs.random:weighted_choice in.weights
execute unless score #n bs.ctx matches 1.. run return fail
# the best key stays under 256 when no weight is above 0
execute store result score #k bs.ctx run compute default integer bs.random:_weighted_choice/key
execute if score #k bs.ctx matches ..255 run return fail
execute store result storage bs.random: i int 1 run compute default integer bs.random:_weighted_choice/index
return run function bs.random:weighted_choice/get with storage bs.random:
