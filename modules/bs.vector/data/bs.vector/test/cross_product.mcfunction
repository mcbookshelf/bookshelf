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
  {in:{a:[4,2,5],b:[1,3,9]},x:3000,y:-31000,z:10000}, \
  {in:{a:[1,0,0],b:[0,1,0]},x:0,y:0,z:1000}, \
  {in:{a:[0.5,0,0],b:[0,0,2]},x:0,y:-1000,z:0} \
]

$data modify storage bs.vector:cross_product in set value $(in)
$assert result $(x) run compute default float bs.vector:cross_product/x 1000
$assert result $(y) run compute default float bs.vector:cross_product/y 1000
$assert result $(z) run compute default float bs.vector:cross_product/z 1000
