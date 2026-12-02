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

# @dummy

scoreboard objectives add ward.id.get_uuid dummy

# Players get their UUID, not their name: a name is never 36 characters long
assert function #bs.id:get_uuid
assert result 36 run data get storage bs.id:get_uuid out
data modify storage ward.id:get_uuid_player first set from storage bs.id:get_uuid out

# A second call reads the same UUID from the cache, and nothing is stored on the player
data remove storage bs.id:get_uuid out
assert function #bs.id:get_uuid
execute store success score #changed ward.id.get_uuid run data modify storage ward.id:get_uuid_player first set from storage bs.id:get_uuid out
assert score #changed ward.id.get_uuid matches 0
assert not items entity @s armor.body *

scoreboard objectives remove ward.id.get_uuid
