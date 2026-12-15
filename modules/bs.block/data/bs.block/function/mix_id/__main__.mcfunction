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

data modify storage bs.block: args set value {}
function bs.block:utils/traits/current with storage bs.block:state value
execute unless data storage bs.block: args.set run return fail
function bs.block:utils/traits/given with storage bs.block:mix_id in
execute unless data storage bs.block: args._g run return fail
execute if data storage bs.block:mix_id in{traits:["material"]} if data storage bs.block: args{material:""} run data modify storage bs.block: args.material set from storage bs.block: args._g.material
execute if data storage bs.block:mix_id in{traits:["color"]} if data storage bs.block: args{color:""} run data modify storage bs.block: args.color set from storage bs.block: args._g.color
execute if data storage bs.block:mix_id in{traits:["form"]} if data storage bs.block: args{form:""} run data modify storage bs.block: args.form set from storage bs.block: args._g.form
execute if data storage bs.block:mix_id in{traits:["mineral"]} if data storage bs.block: args{mineral:""} run data modify storage bs.block: args.mineral set from storage bs.block: args._g.mineral
execute if data storage bs.block:mix_id in{traits:["condition"]} if data storage bs.block: args{condition:""} run data modify storage bs.block: args.condition set from storage bs.block: args._g.condition
execute if data storage bs.block:mix_id in{traits:["oxidation"]} if data storage bs.block: args{oxidation:""} run data modify storage bs.block: args.oxidation set from storage bs.block: args._g.oxidation
execute if data storage bs.block:mix_id in{traits:["waxed"]} if data storage bs.block: args{waxed:""} run data modify storage bs.block: args.waxed set from storage bs.block: args._g.waxed
data modify storage bs.block: args._t set from storage bs.block:mix_id in.traits
return run function bs.block:utils/traits/find with storage bs.block: args
