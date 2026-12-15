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
# @cases [ \
  {rot:"-45 -35.265",x:577,y:577,z:577,out_x:"-1..1",out_y:"-1..1",out_z:"999..1001"}, \
  {rot:"35 -18",x:2810,y:975,z:-2270,out_x:"999..1001",out_y:"1999..2001",out_z:"-3001..-2999"} \
]

$scoreboard players set @s bs.pos.x $(x)
$scoreboard players set @s bs.pos.y $(y)
$scoreboard players set @s bs.pos.z $(z)
$execute rotated $(rot) run function #bs.position:world_to_local
$assert score @s bs.pos.x matches $(out_x)
$assert score @s bs.pos.y matches $(out_y)
$assert score @s bs.pos.z matches $(out_z)
