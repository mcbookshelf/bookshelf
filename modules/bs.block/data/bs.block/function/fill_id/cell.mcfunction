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

execute if data storage bs.block:fill_id in{mode:"outline"} \
  if score #i bs.ctx matches 1.. if score #j bs.ctx matches 1.. if score #k bs.ctx matches 1.. \
  if score #i bs.ctx < #x bs.ctx if score #j bs.ctx < #y bs.ctx if score #k bs.ctx < #z bs.ctx \
  run return 0
execute if data storage bs.block:fill_id in{mode:"hollow"} \
  if score #i bs.ctx matches 1.. if score #j bs.ctx matches 1.. if score #k bs.ctx matches 1.. \
  if score #i bs.ctx < #x bs.ctx if score #j bs.ctx < #y bs.ctx if score #k bs.ctx < #z bs.ctx \
  run return run setblock ~ ~ ~ minecraft:air
execute if data storage bs.block:fill_id in.filter run return run function bs.block:fill_id/filter with storage bs.block:fill_id in
function bs.block:fill_id/block
