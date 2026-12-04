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

tag @s add bs.link.this
execute as @n[tag=!bs.link.this] unless score @s bs.id matches -2147483648.. run function #bs.id:give_id
scoreboard players operation @s bs.link.to = @n[tag=!bs.link.this] bs.id
tag @s remove bs.link.this
return run function bs.link:update_link/__main__
