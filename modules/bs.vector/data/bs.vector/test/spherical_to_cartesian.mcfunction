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
  {vector:[15.25,42,8.525],x:"-1667..-1665",y:"-5705..-5703",z:"6111..6113"}, \
  {vector:[0,0,2],x:0,y:0,z:2000}, \
  {vector:[90,0,1],x:"-1001..-999",y:0,z:"-1..0"}, \
  {vector:[0,-90,3],x:"-1..0",y:"2999..3000",z:"-1..0"} \
]

$data modify storage bs.vector:spherical_to_cartesian in set value {vector:$(vector)}
$assert result $(x) run compute default float bs.vector:spherical_to_cartesian/x 1000
$assert result $(y) run compute default float bs.vector:spherical_to_cartesian/y 1000
$assert result $(z) run compute default float bs.vector:spherical_to_cartesian/z 1000
