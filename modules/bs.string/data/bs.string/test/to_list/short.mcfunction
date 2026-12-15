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
  {in:{str:"le mot"},expect:{out:["l","e"," ","m","o","t"]}}, \
  {in:{str:"é★Ｗ"},expect:{out:["é","★","Ｗ"]}}, \
  {in:{str:"a"},expect:{out:["a"]}}, \
  {in:{str:""},expect:{out:[]}}, \
  {in:{str:'a"\'\\'},expect:{out:["a",'"',"'","\\"]}} \
]

$data modify storage bs.string:to_list in set value $(in)
assert run function #bs.string:to_list
$assert data storage bs.string:to_list $(expect)
$assert data storage bs.string:to_list {in:$(in)}
