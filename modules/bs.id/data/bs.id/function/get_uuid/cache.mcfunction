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

$data modify storage bs.id:get_uuid out set from storage bs.id: uuids."$(UUID)"
execute if data storage bs.id:get_uuid out run return 1
data modify entity B5-0-0-0-2 {} merge from storage bs.id: display
data modify storage bs.id:get_uuid out set from entity B5-0-0-0-2 text.insertion
$data modify storage bs.id: uuids."$(UUID)" set from storage bs.id:get_uuid out
return 1
