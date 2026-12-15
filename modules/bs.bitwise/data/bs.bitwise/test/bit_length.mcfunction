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
  {in:{n:1568},result:11}, \
  {in:{n:174653179},result:28}, \
  {in:{n:0},result:0}, \
  {in:{n:1},result:1}, \
  {in:{n:2147483647},result:31}, \
  {in:{n:-1},result:32} \
]

$data modify storage bs.bitwise:bit_length in set value $(in)
$assert result $(result) run compute default integer bs.bitwise:bit_length
