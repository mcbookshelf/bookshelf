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
  {in:{color:15886907},expect:{out:"#f26a3b"}}, \
  {in:{color:2803797},expect:{out:"#2ac855"}}, \
  {in:{color:5839296},expect:{out:"#5919c0"}}, \
  {in:{color:-1829606853},expect:{out:"#f26a3b"}} \
]

$function #bs.color:int_to_hex.in $(in)
$assert data storage bs.color:int_to_hex $(expect)
