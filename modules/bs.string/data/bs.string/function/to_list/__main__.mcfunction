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

data modify storage bs.string: _.str set from storage bs.string:to_list in.str
data modify storage bs.string:to_list out set value []
execute store result score #c bs.ctx run data get storage bs.string: _.str
execute if score #c bs.ctx matches 64.. run function bs.string:to_list/chunk
execute if score #c bs.ctx matches 32.. run function bs.string:to_list/tail/32
execute if score #c bs.ctx matches 16.. run function bs.string:to_list/tail/16
execute if score #c bs.ctx matches 8.. run function bs.string:to_list/tail/8
execute if score #c bs.ctx matches 4.. run function bs.string:to_list/tail/4
execute if score #c bs.ctx matches 2.. run function bs.string:to_list/tail/2
execute if score #c bs.ctx matches 1.. run function bs.string:to_list/tail/1
return 1
