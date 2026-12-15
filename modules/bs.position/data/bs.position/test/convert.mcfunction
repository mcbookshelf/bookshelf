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
  {to:"canonical_to_local",rot:"-45 -35.265",x:577,y:577,z:577,out_x:"-1..1",out_y:"-1..1",out_z:"999..1001"}, \
  {to:"canonical_to_local",rot:"35 -18",x:2810,y:975,z:-2270,out_x:"999..1001",out_y:"1999..2001",out_z:"-3001..-2999"}, \
  {to:"local_to_canonical",rot:"-45 -35.265",x:0,y:0,z:1000,out_x:"576..578",out_y:"576..578",out_z:"576..578"}, \
  {to:"local_to_canonical",rot:"35 -18",x:1000,y:2000,z:-3000,out_x:"2809..2811",out_y:"974..976",out_z:"-2271..-2269"} \
]

$scoreboard players set @s bs.pos.x $(x)
$scoreboard players set @s bs.pos.y $(y)
$scoreboard players set @s bs.pos.z $(z)
$execute rotated $(rot) run function #bs.position:convert/$(to)
$assert score @s bs.pos.x matches $(out_x)
$assert score @s bs.pos.y matches $(out_y)
$assert score @s bs.pos.z matches $(out_z)
