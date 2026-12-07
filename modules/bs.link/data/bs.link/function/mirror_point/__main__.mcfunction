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

scoreboard players operation #l bs.ctx = @s bs.link.to
execute store result storage bs.link: z double -0.00006103515625 as @n[predicate=bs.link:_parent,sort=arbitrary] run function #bs.position:get_distance.in {scale:16384}
execute facing entity @n[predicate=bs.link:_parent,sort=arbitrary] feet run return run function bs.link:mirror_point/apply with storage bs.link:
return fail
