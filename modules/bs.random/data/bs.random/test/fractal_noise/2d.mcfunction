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
  {in:{pos:[28656,1203],size:16,seed:5865932,octaves:4,persistence:0.5,lacunarity:2.0},out:"-116..-110"}, \
  {in:{pos:[15589,812],size:8,seed:57678,octaves:2,persistence:0.7,lacunarity:1.5},out:"-87..-81"}, \
  {in:{pos:[-420,5123],size:32,seed:1,octaves:6,persistence:0.2,lacunarity:2.5},out:"239..245"}, \
  {in:{pos:[1000,-1000],size:64,seed:123456789,octaves:16,persistence:0.5,lacunarity:2.0},out:"-176..-170"}, \
  {in:{pos:[1000,-1000],size:64,seed:123456789,octaves:5,persistence:1.0,lacunarity:2.0},out:"-63..-57"} \
]

$data modify storage bs.random:fractal_noise in set value $(in)
function #bs.random:fractal_noise/2d
$assert result $(out) run data get storage bs.random:fractal_noise out 1000
