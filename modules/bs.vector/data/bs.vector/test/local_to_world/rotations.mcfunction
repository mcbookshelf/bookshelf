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
  {vector:[0,0,1],rotation:[-45,-35.265],x:"576..578",y:"576..578",z:"576..578"}, \
  {vector:[2,5,10],rotation:[0,0],x:2000,y:5000,z:10000}, \
  {vector:[10,5,-2],rotation:[90,0],x:"1999..2001",y:"4999..5000",z:"9999..10000"}, \
  {vector:[0,1,0],rotation:[0,90],x:"-1..0",y:"-1..0",z:"999..1000"} \
]

$data modify storage bs.vector:local_to_world in set value {vector:$(vector),rotation:$(rotation)}
$assert result $(x) run compute default float bs.vector:local_to_world/x 1000
$assert result $(y) run compute default float bs.vector:local_to_world/y 1000
$assert result $(z) run compute default float bs.vector:local_to_world/z 1000
