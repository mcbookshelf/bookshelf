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

setblock ~ ~ ~ minecraft:dirt
data modify storage bs.block:state value set value {id:"minecraft:stone"}
assert not run function #bs.block:set_state.in {with:{mode:"keep"}}
assert block ~ ~ ~ minecraft:dirt
assert run function #bs.block:set_state.in {with:{mode:"replace"}}
assert block ~ ~ ~ minecraft:stone
