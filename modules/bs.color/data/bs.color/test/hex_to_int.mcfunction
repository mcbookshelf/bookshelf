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
  {in:{color:"#F26A3B"},result:15886907}, \
  {in:{color:"#2AC855"},result:2803797}, \
  {in:{color:"#5919C0"},result:5839296}, \
  {in:{color:"#F26A3B92"},result:-1829606853}, \
  {in:{color:"#2ac8553a"},result:975882325}, \
  {in:{color:"#Ff00aB"},result:16711851} \
]

$assert result $(result) run function #bs.color:hex_to_int.in $(in)
$assert data storage bs.color:hex_to_int {out:$(result)}
$data modify storage bs.color:hex_to_int in set value $(in)
$assert result $(result) run function #bs.color:hex_to_int
