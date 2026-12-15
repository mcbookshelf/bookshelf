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
  {fn:"collision",block:"minecraft:water"}, \
  {fn:"collision",block:"minecraft:lava"}, \
  {fn:"collision",block:"minecraft:light"}, \
  {fn:"collision",block:"minecraft:structure_void"}, \
  {fn:"collision",block:"minecraft:pale_moss_carpet[bottom=false,east=low]"}, \
  {fn:"collision",block:"minecraft:short_grass"}, \
  {fn:"collision",block:"minecraft:oak_fence_gate[facing=north,open=true]"}, \
  {fn:"collision_with_fluid",block:"minecraft:air"}, \
  {fn:"outline",block:"minecraft:air"}, \
  {fn:"outline",block:"minecraft:water"}, \
  {fn:"outline",block:"minecraft:lava"}, \
  {fn:"outline",block:"minecraft:light"}, \
  {fn:"outline_with_fluid",block:"minecraft:air"} \
]

$setblock ~ ~ ~ $(block) strict
$assert result 0 run function #bs.hitbox:get_block/$(fn)
