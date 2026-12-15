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
  {id:"minecraft:area_effect_cloud",nbt:{Radius:3f},box:[-3f,0f,-3f,3f,0.5f,3f,1f]}, \
  {id:"minecraft:armor_stand",nbt:{},box:[-0.25f,0f,-0.25f,0.25f,1.975f,0.25f,1f]}, \
  {id:"minecraft:armor_stand",nbt:{Small:1b,attributes:[{id:"minecraft:scale",base:2d}]},box:[-0.25f,0f,-0.25f,0.25f,1.975f,0.25f,1f]}, \
  {id:"minecraft:camel",nbt:{},box:[-0.85f,0f,-0.85f,0.85f,2.375f,0.85f,1f]}, \
  {id:"minecraft:camel",nbt:{LastPoseTick:-1L},box:[-0.85f,0f,-0.85f,0.85f,0.94500005f,0.85f,1f]}, \
  {id:"minecraft:camel",nbt:{Age:-24000},box:[-0.475f,0f,-0.475f,0.475f,1.4f,0.475f,1f]}, \
  {id:"minecraft:camel_husk",nbt:{Age:-24000},box:[-0.85f,0f,-0.85f,0.85f,2.375f,0.85f,1f]}, \
  {id:"minecraft:goat",nbt:{},box:[-0.45f,0f,-0.45f,0.45f,1.3f,0.45f,1f]}, \
  {id:"minecraft:goat",nbt:{Age:-24000},box:[-0.225f,0f,-0.225f,0.225f,0.65f,0.225f,1f]}, \
  {id:"minecraft:interaction",nbt:{width:2f,height:3f},box:[-1f,0f,-1f,1f,3f,1f,1f]}, \
  {id:"minecraft:item_frame",nbt:{Facing:1b},box:[-0.375f,-0.03125f,-0.375f,0.375f,0.03125f,0.375f,1f]}, \
  {id:"minecraft:glow_item_frame",nbt:{Facing:2b},box:[-0.375f,-0.375f,-0.03125f,0.375f,0.375f,0.03125f,1f]}, \
  {id:"minecraft:item_frame",nbt:{Facing:5b},box:[-0.03125f,-0.375f,-0.375f,0.03125f,0.375f,0.375f,1f]}, \
  {id:"minecraft:mannequin",nbt:{pose:"crouching"},box:[-0.3f,0f,-0.3f,0.3f,1.5f,0.3f,1f]}, \
  {id:"minecraft:mannequin",nbt:{pose:"swimming"},box:[-0.3f,0f,-0.3f,0.3f,0.6f,0.3f,1f]}, \
  {id:"minecraft:painting",nbt:{facing:2b,variant:"minecraft:skeleton"},box:[-2f,-1.5f,-0.03125f,2f,1.5f,0.03125f,1f]}, \
  {id:"minecraft:painting",nbt:{facing:1b,variant:"minecraft:wanderer"},box:[-0.03125f,-1f,-0.5f,0.03125f,1f,0.5f,1f]}, \
  {id:"minecraft:phantom",nbt:{size:4},box:[-0.72f,0f,-0.72f,0.72f,0.8f,0.72f,1f]}, \
  {id:"minecraft:pufferfish",nbt:{PuffState:1},box:[-0.245f,0f,-0.245f,0.245f,0.49f,0.245f,1f]} \
]

$summon $(id) ~ ~ ~ $(nbt)
$execute as @n[type=$(id)] run function #bs.hitbox:get_entity/sized
$assert not run data modify storage bs.hitbox:get_entity out[0] set value $(box)
