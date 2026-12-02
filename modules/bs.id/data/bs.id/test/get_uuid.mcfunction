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

# The UUID of an entity is a lowercase hyphenated string
execute as 12345678-9abc-def0-0000-0001fffffffe run function #bs.id:get_uuid
assert data storage bs.id:get_uuid {out:"12345678-9abc-def0-0000-0001fffffffe"}

# The UUID is found from any dimension
data remove storage bs.id:get_uuid out
execute in minecraft:the_nether as 12345678-9abc-def0-0000-0001fffffffe run function #bs.id:get_uuid
assert data storage bs.id:get_uuid {out:"12345678-9abc-def0-0000-0001fffffffe"}

# A non-player call succeeds, also when called again
data remove storage bs.id:get_uuid out
execute as 12345678-9abc-def0-0000-0001fffffffe run assert function #bs.id:get_uuid
execute as 12345678-9abc-def0-0000-0001fffffffe run assert function #bs.id:get_uuid

# The conversion that players use gives the same string, and caches it under the int array
data remove storage bs.id: uuids."[I;305419896,-1698898192,1,-2]"
data remove storage bs.id:get_uuid out
data modify storage bs.id: uuid set value [I;305419896,-1698898192,1,-2]
function bs.id:get_uuid/cache with storage bs.id:
assert data storage bs.id:get_uuid {out:"12345678-9abc-def0-0000-0001fffffffe"}
assert data storage bs.id: uuids{"[I;305419896,-1698898192,1,-2]":"12345678-9abc-def0-0000-0001fffffffe"}

data remove storage bs.id: uuids."[I;-1,0,255,-16777216]"
data remove storage bs.id:get_uuid out
data modify storage bs.id: uuid set value [I;-1,0,255,-16777216]
function bs.id:get_uuid/cache with storage bs.id:
assert data storage bs.id:get_uuid {out:"ffffffff-0000-0000-0000-00ffff000000"}

# A cached UUID is read back without converting again
data modify storage bs.id: uuids."[I;-1,0,255,-16777216]" set value "ward"
data remove storage bs.id:get_uuid out
function bs.id:get_uuid/cache with storage bs.id:
assert data storage bs.id:get_uuid {out:"ward"}
data remove storage bs.id: uuids."[I;-1,0,255,-16777216]"
data remove storage bs.id: uuids."[I;305419896,-1698898192,1,-2]"

# Without an entity, the call fails
assert not function #bs.id:get_uuid

kill 12345678-9abc-def0-0000-0001fffffffe
