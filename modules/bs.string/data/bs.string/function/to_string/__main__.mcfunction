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

data remove storage bs.string:to_string out
execute store success score #s bs.ctx run data modify storage bs.string:to_string out set string storage bs.string:to_string in.value
execute if score #s bs.ctx matches 1 run return 1

execute store success score #s bs.ctx run function bs.string:to_string/quote with storage bs.string:to_string in
execute if score #s bs.ctx matches 1 store success score #s bs.ctx run function bs.string:to_string/check with storage bs.string:to_string
execute if score #s bs.ctx matches 1 run return 1

execute unless data storage bs.string:to_string in.value run return fail
execute in minecraft:overworld as B5-0-0-0-1 run loot replace block -30000000 0 1606 container.0 loot {pools:[{rolls:1,entries:[{type:"item",name:"egg",modifier:[{type:"set_name",target:"item_name",entity:"this",name:{storage:"bs.string:to_string",nbt:"in.value",plain:true}}]}]}]}
execute in minecraft:overworld run data modify storage bs.string: _.pcs set from block -30000000 0 1606 item.components."minecraft:item_name".extra
data modify storage bs.string: _.prev set value ""
data modify storage bs.string:concat in.list set value []
function bs.string:to_string/strip
execute unless function #bs.string:concat run return fail
data modify storage bs.string:to_string out set from storage bs.string:concat out
return 1
