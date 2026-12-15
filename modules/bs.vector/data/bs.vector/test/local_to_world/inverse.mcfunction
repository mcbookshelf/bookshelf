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

# A vector converted to local axes and back is unchanged
data modify storage bs.vector:world_to_local in set value {vector:[1,2,3],rotation:[30,60]}
data modify storage bs.vector:local_to_world in set value {vector:[0f,0f,0f],rotation:[30,60]}
data modify storage bs.vector:local_to_world in.vector[0] set compute default float bs.vector:world_to_local/x
data modify storage bs.vector:local_to_world in.vector[1] set compute default float bs.vector:world_to_local/y
data modify storage bs.vector:local_to_world in.vector[2] set compute default float bs.vector:world_to_local/z
assert result 999..1001 run compute default float bs.vector:local_to_world/x 1000
assert result 1999..2001 run compute default float bs.vector:local_to_world/y 1000
assert result 2999..3001 run compute default float bs.vector:local_to_world/z 1000
