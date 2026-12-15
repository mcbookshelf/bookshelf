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
  {in:{pos:[28656,1203],size:16,seed:5865932},out:"-627..-621"}, \
  {in:{pos:[15589,812],size:8,seed:57678},out:"-288..-282"}, \
  {in:{pos:[1000,-1003],size:1,seed:123456789},out:"-398..-392"}, \
  {in:{pos:[-420,5123],size:32,seed:1},out:"322..328"}, \
  {in:{pos:[-29999984,29999991],size:16,seed:-7},out:"-681..-675"}, \
  {in:{pos:[1000,2000],size:71,seed:5},out:"420..426"}, \
  {in:{pos:[1000,2000],size:71,seed:6},out:"461..467"}, \
  {in:{pos:[1000,2000],size:71,seed:46342},out:"280..286"}, \
  {in:{pos:[4321,-8765],size:24,seed:2147483647},out:"568..574"}, \
  {in:{pos:[4321,-8765],size:24,seed:-2147483648},out:"455..461"}, \
  {in:{pos:[8768,6573],size:71,seed:5},out:"756..762"} \
]

$data modify storage bs.random:simplex_noise in set value $(in)
function #bs.random:simplex_noise/2d
$assert result $(out) run data get storage bs.random:simplex_noise out 1000
