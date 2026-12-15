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
  {block:"minecraft:water",above:"minecraft:air",out:[[0.,0.,0.,1.,.8888888955116272,1.,2.]]}, \
  {block:"minecraft:water[level=3]",above:"minecraft:air",out:[[0.,0.,0.,1.,.5555555820465088,1.,2.]]}, \
  {block:"minecraft:water[level=9]",above:"minecraft:air",out:[[0.,0.,0.,1.,.8888888955116272,1.,2.]]}, \
  {block:"minecraft:lava[level=6]",above:"minecraft:air",out:[[0.,0.,0.,1.,.2222222238779068,1.,2.]]}, \
  {block:"minecraft:water",above:"minecraft:water",out:2}, \
  {block:"minecraft:lava",above:"minecraft:lava",out:2}, \
  {block:"minecraft:water[level=3]",above:"minecraft:water",out:2}, \
  {block:"minecraft:water",above:"minecraft:lava",out:[[0.,0.,0.,1.,.8888888955116272,1.,2.]]}, \
  {block:"minecraft:lava",above:"minecraft:water",out:[[0.,0.,0.,1.,.8888888955116272,1.,2.]]}, \
  {block:"minecraft:water",above:"minecraft:oak_slab[waterlogged=true]",out:2}, \
  {block:"minecraft:stone_slab[waterlogged=true]",above:"minecraft:air",out:[[0.,0.,0.,1.,.5,1.,1.],[0.,0.,0.,1.,.8888888955116272,1.,2.]]}, \
  {block:"minecraft:stone_slab[waterlogged=true]",above:"minecraft:water",out:[[0.,0.,0.,1.,.5,1.,1.],[0.,0.,0.,1.,1.,1.,2.]]}, \
  {block:"minecraft:stone_slab[waterlogged=true]",above:"minecraft:lava",out:[[0.,0.,0.,1.,.5,1.,1.],[0.,0.,0.,1.,.8888888955116272,1.,2.]]}, \
  {block:"minecraft:oak_leaves[waterlogged=true]",above:"minecraft:air",out:[[0.,0.,0.,1.,1.,1.,1.],[0.,0.,0.,1.,.8888888955116272,1.,2.]]}, \
  {block:"minecraft:oak_leaves[waterlogged=true]",above:"minecraft:water",out:3}, \
  {block:"minecraft:light[level=5,waterlogged=true]",above:"minecraft:air",out:[[0.,0.,0.,1.,.8888888955116272,1.,2.]]} \
]

$setblock ~ ~ ~ $(block) strict
$setblock ~ ~1 ~ $(above) strict
assert result 1 run function #bs.hitbox:get_block/collision_with_fluid
$assert not run data modify storage bs.hitbox:get_block out set value $(out)
assert result 1 run function #bs.hitbox:get_block/outline_with_fluid
$assert not run data modify storage bs.hitbox:get_block out set value $(out)
