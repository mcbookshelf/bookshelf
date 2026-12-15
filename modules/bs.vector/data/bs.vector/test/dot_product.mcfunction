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
  {in:{a:[2.4,3.5,4.2],b:[3.5,4.2,4.5]},result:"41999..42001"}, \
  {in:{a:[1,0,0],b:[0,1,0]},result:0}, \
  {in:{a:[1,2,3],b:[-4,5,-6]},result:-12000} \
]

$data modify storage bs.vector:dot_product in set value $(in)
$assert result $(result) run compute default float bs.vector:dot_product 1000
