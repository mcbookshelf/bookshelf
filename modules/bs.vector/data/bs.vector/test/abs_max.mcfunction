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
  {vector:[52,-48,12],result:52000}, \
  {vector:[-85,48,72],result:-85000}, \
  {vector:[0.5,-0.25,-0.75],result:-750}, \
  {vector:[3,-3,1],result:3000}, \
  {vector:[0,0,-4],result:-4000} \
]

$data modify storage bs.vector:abs_max in set value {vector:$(vector)}
$assert result $(result) run compute default float bs.vector:abs_max 1000
