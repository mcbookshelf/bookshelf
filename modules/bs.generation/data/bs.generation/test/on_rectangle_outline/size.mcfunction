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

# Only the edge of the rectangle is done: its inside is left alone
data modify storage bs.generation:on_rectangle_outline in set value {run:"setblock ~ ~ ~ minecraft:granite",size:[4,3]}
function #bs.generation:on_rectangle_outline/xz
assert block ~ ~ ~ minecraft:granite
assert block ~3 ~ ~ minecraft:granite
assert block ~ ~ ~2 minecraft:granite
assert block ~3 ~ ~2 minecraft:granite
assert block ~1 ~ ~ minecraft:granite
assert block ~ ~ ~1 minecraft:granite
assert block ~3 ~ ~1 minecraft:granite
assert block ~2 ~ ~2 minecraft:granite
assert not block ~1 ~ ~1 minecraft:granite
assert not block ~2 ~ ~1 minecraft:granite
assert not block ~4 ~ ~ minecraft:granite
assert not block ~ ~1 ~ minecraft:granite
