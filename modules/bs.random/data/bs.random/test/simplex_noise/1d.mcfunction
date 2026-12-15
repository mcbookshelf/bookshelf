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
  {in:{pos:[28661],size:16,seed:5865932},out:"-521..-515"}, \
  {in:{pos:[1003],size:7,seed:123456789},out:"715..721"}, \
  {in:{pos:[-421],size:32,seed:1},out:"71..77"}, \
  {in:{pos:[-29999977],size:16,seed:-7},out:"-83..-77"}, \
  {in:{pos:[4330],size:24,seed:2147483647},out:"-332..-326"}, \
  {in:{pos:[4330],size:24,seed:-2147483648},out:"-271..-265"} \
]

$data modify storage bs.random:simplex_noise in set value $(in)
function #bs.random:simplex_noise/1d
$assert result $(out) run data get storage bs.random:simplex_noise out 1000
