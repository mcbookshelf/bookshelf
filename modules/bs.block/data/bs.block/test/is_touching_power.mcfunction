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
  {block:"~3 ~2 ~2"}, \
  {block:"~1 ~2 ~2"}, \
  {block:"~2 ~2 ~3"}, \
  {block:"~2 ~2 ~1"}, \
  {block:"~2 ~3 ~2"}, \
  {block:"~2 ~1 ~2"} \
]

assert not run execute positioned ~2 ~2 ~2 run function #bs.block:is_touching_power
$setblock $(block) minecraft:redstone_block
assert run execute positioned ~2 ~2 ~2 run function #bs.block:is_touching_power
