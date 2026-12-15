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
  {vector:[37.216,3.383,19.172],result:"41999..42001"}, \
  {vector:[3,4,0],result:"4999..5000"}, \
  {vector:[-2,-3,-6],result:"6999..7000"}, \
  {vector:[0,0,0],result:0} \
]

$data modify storage bs.vector:length in set value {vector:$(vector)}
$assert result $(result) run compute default float bs.vector:length 1000
