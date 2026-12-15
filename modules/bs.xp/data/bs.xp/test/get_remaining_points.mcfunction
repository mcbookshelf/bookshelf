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

# @dummy
# @cases [ \
  {levels:5,points:5,result:12}, \
  {levels:21,points:12,result:55}, \
  {levels:42,points:18,result:202} \
]

$xp set @s $(levels) levels
$xp set @s $(points) points
$assert result $(result) run function #bs.xp:get_remaining_points
$assert result $(result) run data get storage bs.xp:get_remaining_points out
