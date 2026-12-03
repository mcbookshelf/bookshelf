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

$execute store result score #i bs.ctx run tag $(executor) add bs.interaction.this
execute if score #i bs.ctx matches 0 run return run data remove storage bs.interaction: event.executor
execute in minecraft:overworld run loot replace block -30000000 0 1606 container.0 loot {pools:[{rolls:1,entries:[{type:"item",name:"stone",modifier:[{type:"set_name",entity:"this",name:{"selector":"@n[tag=bs.interaction.this]"}}]}]}]}
execute in minecraft:overworld run data modify storage bs.interaction: event.executor set from block -30000000 0 1606 item.components.minecraft:custom_name.insertion
tag @e[tag=bs.interaction.this] remove bs.interaction.this
