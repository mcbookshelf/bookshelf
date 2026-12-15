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
  {block:"minecraft:stone_stairs[facing=east]",match:"run"}, \
  {block:"#minecraft:stairs",match:"run"}, \
  {block:"minecraft:stone_stairs[facing=west]",match:"not run"}, \
  {block:"minecraft:stone",match:"not run"} \
]

setblock ~ ~ ~ minecraft:stone_stairs[facing=east] strict
$data modify storage bs.block:match in set value {block:"$(block)"}
$assert $(match) function #bs.block:match
