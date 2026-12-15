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
  {vector:[37216,3383,19172],x:"885..887",y:"79..81",z:"455..457"}, \
  {vector:[0,-3,0],x:0,y:"-1000..-999",z:0}, \
  {vector:[0.001,0,0],x:"999..1000",y:0,z:0}, \
  {vector:[0,0,0],x:0,y:0,z:0} \
]

$data modify storage bs.vector:normalize in set value {vector:$(vector)}
$assert result $(x) run compute default float bs.vector:normalize/x 1000
$assert result $(y) run compute default float bs.vector:normalize/y 1000
$assert result $(z) run compute default float bs.vector:normalize/z 1000
