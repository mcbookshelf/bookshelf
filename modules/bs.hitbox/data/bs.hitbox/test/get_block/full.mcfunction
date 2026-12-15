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

# Empty blocks leave the storage alone, full ones store their flag, even twice in a row
setblock ~ ~ ~ minecraft:air strict
assert result 0 run function #bs.hitbox:get_block/collision
execute if function #bs.hitbox:get_block/collision run fail "an empty block passed if function"
setblock ~ ~ ~ minecraft:stone strict
assert result 1 run function #bs.hitbox:get_block/collision
assert data storage bs.hitbox:get_block {out:1}
assert result 1 run function #bs.hitbox:get_block/collision
assert data storage bs.hitbox:get_block {out:1}
execute unless function #bs.hitbox:get_block/collision run fail "a full block failed if function"
