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
# @dummy

execute at @s positioned ^ ^ ^7.5 store result score #r bs.ctx run function #bs.position:get_distance.in {scale:10}
assert score #r bs.ctx matches 74..76

data modify storage bs.position:get_distance in set value {scale:10}
execute at @s positioned ~3 ~4 ~12 store result score #r bs.ctx run function #bs.position:get_distance
assert score #r bs.ctx matches 130
