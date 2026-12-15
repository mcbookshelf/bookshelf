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
  {axes:"x",x:1054,pos:"1054.5 301.25 1001.25",h:"-10.01..-9.99",v:"29.99..30.01"}, \
  {axes:"y",x:1060,pos:"1061.5 300.75 1001.25",h:"69.99..70.01",v:"-10.01..-9.99"}, \
  {axes:"z",x:1066,pos:"1067.5 301.25 1002.75",h:"-10.01..-9.99",v:"29.99..30.01"} \
]

$forceload add $(x) 1000
$await loaded $(x) 300 1000
$summon minecraft:armor_stand $(x).0 300.0 1000.0 {Tags:["ward.link.parent.mirror_plane_$(axes)"],NoGravity:1b,Rotation:[0f,0f]}
$execute positioned $(x).0 300.0 1000.0 run summon minecraft:armor_stand ~1 ~1 ~2 {Tags:["ward.link.child.mirror_plane_$(axes)"],NoGravity:1b,Rotation:[30.0f,10.0f]}
$execute as @n[tag=ward.link.child.mirror_plane_$(axes)] at @n[tag=ward.link.parent.mirror_plane_$(axes)] run function #bs.link:create_link
$tp @n[tag=ward.link.parent.mirror_plane_$(axes)] $(x).5 300.25 999.25 40.0 20.0

$execute as @n[tag=ward.link.child.mirror_plane_$(axes)] run function #bs.link:mirror_plane/$(axes)
$execute positioned $(pos) run assert entity @n[tag=ward.link.child.mirror_plane_$(axes),distance=..0.002,y_rotation=$(h),x_rotation=$(v)]

$execute as @n[tag=ward.link.child.mirror_plane_$(axes)] run function #bs.link:mirror_plane/$(axes)
$execute positioned $(pos) run assert entity @n[tag=ward.link.child.mirror_plane_$(axes),distance=..0.002,y_rotation=$(h),x_rotation=$(v)]

$kill @n[tag=ward.link.parent.mirror_plane_$(axes)]
$kill @n[tag=ward.link.child.mirror_plane_$(axes)]
