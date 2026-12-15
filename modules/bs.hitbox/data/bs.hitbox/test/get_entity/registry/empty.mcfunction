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
  {id:"minecraft:armor_stand",nbt:{Marker:1b}}, \
  {id:"minecraft:interaction",nbt:{width:2f,height:0f}}, \
  {id:"minecraft:interaction",nbt:{width:0f,height:3f}}, \
  {id:"minecraft:area_effect_cloud",nbt:{Radius:0f}} \
]

$summon $(id) ~ ~ ~ $(nbt)
$execute as @n[type=$(id)] run assert result 0 run function #bs.hitbox:get_entity/sized
