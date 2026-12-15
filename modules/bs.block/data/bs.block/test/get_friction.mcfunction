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

# @cases [ \
  {block:"minecraft:stone",out:"0.6d"}, \
  {block:"minecraft:ice",out:"0.98d"}, \
  {block:"minecraft:slime_block",out:"0.8d"}, \
  {block:"minecraft:blue_ice",out:"0.989d"} \
]

$setblock ~ ~ ~ $(block) strict
function #bs.block:get_friction
$assert data storage bs.block:get_friction {out:$(out)}
