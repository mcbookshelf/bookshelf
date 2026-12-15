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
  {clock:"[08:05:09] ",out:{hours:8,minutes:5,seconds:9}}, \
  {clock:"[00:00:00] ",out:{hours:0,minutes:0,seconds:0}}, \
  {clock:"[23:59:59] ",out:{hours:23,minutes:59,seconds:59}}, \
  {clock:"[16:32:54] ",out:{hours:16,minutes:32,seconds:54}} \
]

$execute in minecraft:overworld run data modify block -30000000 0 1605 LastOutput set value {text:"$(clock)",extra:["/me <action>"]}
assert function #bs.time:get
$assert data storage bs.time:get {out:$(out)}
