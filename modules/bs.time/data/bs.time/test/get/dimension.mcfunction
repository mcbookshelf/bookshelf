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
  {dimension:"minecraft:the_nether"}, \
  {dimension:"minecraft:the_end"} \
]

execute in minecraft:overworld run data modify block -30000000 0 1605 LastOutput set value {text:"[12:34:56] ",extra:["/me <action>"]}
$execute in $(dimension) run assert function #bs.time:get
assert data storage bs.time:get {out:{hours:12,minutes:34,seconds:56}}
