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
  {axes:"x",x:1114,pos:"1114.5 301.0 1002.0",h:"29.99..30.01",v:"9.99..10.01"}, \
  {axes:"y",x:1120,pos:"1121.0 300.75 1002.0",h:"29.99..30.01",v:"9.99..10.01"}, \
  {axes:"z",x:1126,pos:"1127.0 301.0 1002.75",h:"29.99..30.01",v:"9.99..10.01"}, \
  {axes:"xyz",x:1024,pos:"1024.5 300.75 1002.75",h:"29.99..30.01",v:"9.99..10.01"} \
]

$forceload add $(x) 1000
$await loaded $(x) 300 1000
$summon minecraft:armor_stand $(x).0 300.0 1000.0 {Tags:["ward.link.parent.invert_pos_$(axes)"],NoGravity:1b,Rotation:[0f,0f]}
$execute positioned $(x).0 300.0 1000.0 run summon minecraft:armor_stand ~1 ~1 ~2 {Tags:["ward.link.child.invert_pos_$(axes)"],NoGravity:1b,Rotation:[30.0f,10.0f]}
$execute as @n[tag=ward.link.child.invert_pos_$(axes)] at @n[tag=ward.link.parent.invert_pos_$(axes)] run function #bs.link:create_link
$tp @n[tag=ward.link.parent.invert_pos_$(axes)] $(x).5 300.25 999.25 40.0 20.0

$execute as @n[tag=ward.link.child.invert_pos_$(axes)] run function #bs.link:invert_pos/$(axes)
$execute positioned $(pos) run assert entity @n[tag=ward.link.child.invert_pos_$(axes),distance=..0.002,y_rotation=$(h),x_rotation=$(v)]

$execute as @n[tag=ward.link.child.invert_pos_$(axes)] run function #bs.link:invert_pos/$(axes)
$execute positioned $(pos) run assert entity @n[tag=ward.link.child.invert_pos_$(axes),distance=..0.002,y_rotation=$(h),x_rotation=$(v)]

$kill @n[tag=ward.link.parent.invert_pos_$(axes)]
$kill @n[tag=ward.link.child.invert_pos_$(axes)]
