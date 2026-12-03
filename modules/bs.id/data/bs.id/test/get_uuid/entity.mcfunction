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

summon minecraft:marker ~.5 ~.5 ~.5 {UUID:[I;305419896,-1698898192,1,-2]}

execute as 12345678-9abc-def0-0000-0001fffffffe run function #bs.id:get_uuid
assert data storage bs.id:get_uuid {out:"12345678-9abc-def0-0000-0001fffffffe"}

# The UUID is found from any dimension
data remove storage bs.id:get_uuid out
execute in minecraft:the_nether as 12345678-9abc-def0-0000-0001fffffffe run function #bs.id:get_uuid
assert data storage bs.id:get_uuid {out:"12345678-9abc-def0-0000-0001fffffffe"}

# A non-player call succeeds
data remove storage bs.id:get_uuid out
execute as 12345678-9abc-def0-0000-0001fffffffe run assert function #bs.id:get_uuid
execute as 12345678-9abc-def0-0000-0001fffffffe run assert function #bs.id:get_uuid

# Without an entity, the call fails
assert not function #bs.id:get_uuid

kill 12345678-9abc-def0-0000-0001fffffffe
