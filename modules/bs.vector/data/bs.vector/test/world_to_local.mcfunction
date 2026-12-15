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
  {vector:[0.577,0.577,0.577],rotation:[-45,-35.265],x:"-1..1",y:"-1..1",z:"999..1000"}, \
  {vector:[2,5,10],rotation:[0,0],x:2000,y:5000,z:10000}, \
  {vector:[2,5,10],rotation:[90,0],x:"9999..10000",y:"4999..5000",z:"-2001..-1999"}, \
  {vector:[0,0,1],rotation:[0,90],x:"-1..0",y:"999..1000",z:"-1..0"} \
]

$data modify storage bs.vector:world_to_local in set value {vector:$(vector),rotation:$(rotation)}
$assert result $(x) run compute default float bs.vector:world_to_local/x 1000
$assert result $(y) run compute default float bs.vector:world_to_local/y 1000
$assert result $(z) run compute default float bs.vector:world_to_local/z 1000
