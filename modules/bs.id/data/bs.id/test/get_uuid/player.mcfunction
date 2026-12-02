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

# Players get their UUID
assert function #bs.id:get_uuid
assert result 36 run data get storage bs.id:get_uuid out
data modify storage ward.id:get_uuid player set from storage bs.id:get_uuid out

# A second call reads the same UUID from the cache
data remove storage bs.id:get_uuid out
assert function #bs.id:get_uuid
assert not run data modify storage ward.id:get_uuid player set from storage bs.id:get_uuid out
