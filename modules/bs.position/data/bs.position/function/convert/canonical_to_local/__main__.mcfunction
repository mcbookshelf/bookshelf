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

rotate B5-0-0-0-1 ~ ~
data modify storage bs.position: rotation set from entity B5-0-0-0-1 Rotation

execute store result score #z bs.ctx run compute default float bs.position:_convert/canonical_to_local/z
execute store result score @s bs.pos.y run compute default float bs.position:_convert/canonical_to_local/y
execute store result score @s bs.pos.x run compute default float bs.position:_convert/canonical_to_local/x
scoreboard players operation @s bs.pos.z = #z bs.ctx
