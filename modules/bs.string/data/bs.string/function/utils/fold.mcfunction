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

execute in minecraft:overworld as B5-0-0-0-1 run loot replace block -30000000 0 1606 container.0 loot {pools:[{rolls:1,entries:[{type:"item",name:"egg",modifier:[{type:"set_name",target:"item_name",entity:"this",name:{storage:"bs.string:",nbt:"_.out[]",plain:true,separator:""}}]}]}]}
data modify storage bs.string: _.parts set value []
execute in minecraft:overworld run data modify storage bs.string: _.parts append from block -30000000 0 1606 item.components."minecraft:item_name".extra[].extra
execute store result score #c bs.ctx run data get storage bs.string: _.parts
data modify storage bs.string: _.out set value ["_"]
execute if score #c bs.ctx matches 64.. run function bs.string:utils/fold/chunk
execute if score #c bs.ctx matches 1.. run function bs.string:utils/fold/tail
execute if score #c bs.ctx matches 1.. run data modify storage bs.string: _.out insert 1 from storage bs.string: _.out[-1]
execute if score #c bs.ctx matches 1.. run data remove storage bs.string: _.out[-1]
execute if data storage bs.string: _.out[2] run function bs.string:utils/fold
