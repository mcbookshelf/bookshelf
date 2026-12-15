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
  {in:{pos:[28656,1203,77],size:16,seed:5865932},out:"-453..-447"}, \
  {in:{pos:[28656,77,1203],size:16,seed:5865932},out:"257..263"}, \
  {in:{pos:[1203,28656,77],size:16,seed:5865932},out:"78..84"}, \
  {in:{pos:[1203,77,28656],size:16,seed:5865932},out:"565..571"}, \
  {in:{pos:[77,28656,1203],size:16,seed:5865932},out:"444..450"}, \
  {in:{pos:[77,1203,28656],size:16,seed:5865932},out:"241..247"}, \
  {in:{pos:[-420,5123,-77],size:32,seed:1},out:"-498..-492"}, \
  {in:{pos:[1000,-1000,500],size:1,seed:123456789},out:"200..206"}, \
  {in:{pos:[-29999984,319,29999984],size:16,seed:-7},out:"776..782"}, \
  {in:{pos:[4321,-8765,99],size:24,seed:2147483647},out:"228..234"}, \
  {in:{pos:[4321,-8765,99],size:24,seed:-2147483648},out:"-372..-366"} \
]

$data modify storage bs.random:simplex_noise in set value $(in)
function #bs.random:simplex_noise/3d
$assert result $(out) run data get storage bs.random:simplex_noise out 1000
