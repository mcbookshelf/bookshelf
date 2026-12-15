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
  {fn:"collision",block:"minecraft:cactus",out:[[.0625,0.,.0625,.9375,.9375,.9375,1.]]}, \
  {fn:"collision",block:"minecraft:stone_slab[type=top,waterlogged=true]",out:[[0.,.5,0.,1.,1.,1.,1.]]}, \
  {fn:"collision",block:"minecraft:snow[layers=3]",out:[[0.,0.,0.,1.,.25,1.,1.]]}, \
  {fn:"collision",block:"minecraft:oak_stairs[facing=north,half=bottom,shape=straight]",out:[[0.,0.,0.,1.,.5,1.,1.],[0.,.5,0.,1.,1.,.5,1.]]}, \
  {fn:"collision",block:"minecraft:oak_fence_gate[facing=north,open=false]",out:[[0.,0.,.375,1.,1.5,.625,1.]]}, \
  {fn:"collision",block:"minecraft:pale_moss_carpet[bottom=true]",out:[[0.,0.,0.,1.,.0625,1.,1.]]}, \
  {fn:"collision_with_fluid",block:"minecraft:stone",out:1}, \
  {fn:"collision_with_fluid",block:"minecraft:cactus",out:[[.0625,0.,.0625,.9375,.9375,.9375,1.]]}, \
  {fn:"outline",block:"minecraft:stone",out:1}, \
  {fn:"outline",block:"minecraft:structure_void",out:[[.3125,.3125,.3125,.6875,.6875,.6875,1.]]}, \
  {fn:"outline",block:"minecraft:cactus",out:[[.0625,0.,.0625,.9375,1.,.9375,1.]]}, \
  {fn:"outline",block:"minecraft:stone_slab[type=top,waterlogged=true]",out:[[0.,.5,0.,1.,1.,1.,1.]]}, \
  {fn:"outline",block:"minecraft:snow[layers=3]",out:[[0.,0.,0.,1.,.375,1.,1.]]}, \
  {fn:"outline",block:"minecraft:oak_stairs[facing=north,half=bottom,shape=straight]",out:[[0.,0.,0.,1.,.5,1.,1.],[0.,.5,0.,1.,1.,.5,1.]]}, \
  {fn:"outline",block:"minecraft:oak_fence_gate[facing=north,open=false]",out:[[0.,0.,.375,1.,1.,.625,1.]]}, \
  {fn:"outline",block:"minecraft:pale_moss_carpet[bottom=true]",out:[[0.,0.,0.,1.,.0625,1.,1.]]}, \
  {fn:"outline",block:"minecraft:pale_moss_carpet[bottom=false,east=low]",out:[[.9375,0.,0.,1.,.625,1.,1.]]}, \
  {fn:"outline_with_fluid",block:"minecraft:stone",out:1}, \
  {fn:"outline_with_fluid",block:"minecraft:cactus",out:[[.0625,0.,.0625,.9375,1.,.9375,1.]]}, \
  {fn:"outline_with_fluid",block:"minecraft:kelp",out:[[0.,0.,0.,1.,.5625,1.,1.],[0.,0.,0.,1.,.8888888955116272,1.,2.]]} \
]

$setblock ~ ~ ~ $(block) strict
$assert result 1 run function #bs.hitbox:get_block/$(fn)
$assert not run data modify storage bs.hitbox:get_block out set value $(out)
