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

$data modify storage bs.block: args._r.id set from storage bs.block: traits.$(set)."$(material),$(color),$(form),$(mineral),$(condition),$(oxidation),$(waxed)"
execute if data storage bs.block: args._r run return run function bs.block:utils/replace_id with storage bs.block: args._r
$data modify storage bs.block: args._c set from storage bs.block: sets.$(set)
data modify storage bs.block: args._n set from storage bs.block: args._t[0]
execute if data storage bs.block: args._n store result storage bs.block: args._f byte 1 run function bs.block:utils/traits/filter with storage bs.block: args
execute if data storage bs.block: args{_f:0b} run return fail
function bs.block:utils/traits/next
function bs.block:utils/traits/filter/material with storage bs.block: args
function bs.block:utils/traits/filter/color with storage bs.block: args
function bs.block:utils/traits/filter/form with storage bs.block: args
function bs.block:utils/traits/filter/mineral with storage bs.block: args
function bs.block:utils/traits/filter/condition with storage bs.block: args
function bs.block:utils/traits/filter/oxidation with storage bs.block: args
function bs.block:utils/traits/filter/waxed with storage bs.block: args
return run function bs.block:utils/replace_id with storage bs.block: args._c[0]
