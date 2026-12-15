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
  {mode:"hollow",edge:"minecraft:oak_planks",center:"minecraft:air"}, \
  {mode:"outline",edge:"minecraft:oak_planks",center:"minecraft:dirt"}, \
  {mode:"keep",edge:"minecraft:oak_planks",center:"minecraft:dirt"}, \
  {mode:"replace",edge:"minecraft:oak_planks",center:"minecraft:oak_planks"} \
]

setblock ~1 ~1 ~1 minecraft:dirt
$function #bs.block:fill_id.in {id:"minecraft:oak_planks",from:"~2 ~2 ~2",to:"~ ~ ~",with:{mode:"$(mode)"}}
$assert block ~ ~ ~ $(edge)
$assert block ~2 ~1 ~2 $(edge)
$assert block ~1 ~1 ~1 $(center)
