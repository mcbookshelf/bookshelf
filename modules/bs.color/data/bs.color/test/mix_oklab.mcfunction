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
  {in:{from:16711680,to:255,ratio:0.5f},result:9196450}, \
  {in:{from:16711680,to:65280,ratio:0.5f},result:13674496}, \
  {in:{from:0,to:16777215,ratio:0.5f},result:6513507}, \
  {in:{from:15886907,to:2803797,ratio:0.25f},result:14059842}, \
  {in:{from:15886907,to:2803797,ratio:0f},result:15886907}, \
  {in:{from:15886907,to:2803797,ratio:1f},result:2803797}, \
  {in:{from:330243,to:524800,ratio:0f},result:330243}, \
  {in:{from:15886907,to:2803797,ratio:2f},result:2803797}, \
  {in:{from:-2130771968,to:-16776961,ratio:0.5f},result:-1064545374} \
]

$data modify storage bs.color:mix_oklab in set value $(in)
$assert result $(result) run compute default integer bs.color:mix_oklab
