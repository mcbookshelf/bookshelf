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

setblock ~1 ~ ~ minecraft:stone
setblock ~1 ~1 ~ minecraft:redstone_wire[power=15,north=side,south=side] strict
assert run execute positioned ~1 ~ ~ if predicate bs.block:is_weakly_powered
assert run execute positioned ~ ~ ~ run function #bs.block:is_touching_weak_power
assert run execute positioned ~ ~ ~ run function #bs.block:is_touching_power
assert not run execute positioned ~ ~ ~ run function #bs.block:is_touching_strong_power
