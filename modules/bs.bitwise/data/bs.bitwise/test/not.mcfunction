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
  {in:{n:123456},result:-123457}, \
  {in:{n:-197364158},result:197364157}, \
  {in:{n:0},result:-1}, \
  {in:{n:-2147483648},result:2147483647}, \
  {in:{n:2147483647},result:-2147483648} \
]

$data modify storage bs.bitwise:not in set value $(in)
$assert result $(result) run compute default integer bs.bitwise:not
