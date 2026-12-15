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
  {stone:"~3 ~2 ~2",lever:"~4 ~2 ~2",state:"face=wall,facing=east"}, \
  {stone:"~1 ~2 ~2",lever:"~ ~2 ~2",state:"face=wall,facing=west"}, \
  {stone:"~2 ~2 ~3",lever:"~2 ~2 ~4",state:"face=wall,facing=south"}, \
  {stone:"~2 ~2 ~1",lever:"~2 ~2 ~",state:"face=wall,facing=north"}, \
  {stone:"~2 ~3 ~2",lever:"~2 ~4 ~2",state:"face=floor"}, \
  {stone:"~2 ~1 ~2",lever:"~2 ~ ~2",state:"face=ceiling"} \
]

assert not run execute positioned ~2 ~2 ~2 run function #bs.block:is_touching_strong_power
$setblock $(stone) minecraft:stone
$setblock $(lever) minecraft:lever[$(state),powered=true] strict
assert run execute positioned ~2 ~2 ~2 run function #bs.block:is_touching_strong_power
assert run execute positioned ~2 ~2 ~2 run function #bs.block:is_touching_power
assert not run execute positioned ~2 ~2 ~2 run function #bs.block:is_touching_weak_power
