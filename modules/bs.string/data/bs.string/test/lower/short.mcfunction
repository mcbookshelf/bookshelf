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
  {in:{str:"ꞪELLO ＷORLD! 123"},expect:{out:"ɦello ｗorld! 123"}}, \
  {in:{str:"ǅ"},expect:{out:"ǆ"}}, \
  {in:{str:"A"},expect:{out:"a"}}, \
  {in:{str:"ABC"},expect:{out:"abc"}}, \
  {in:{str:""},expect:{out:""}}, \
  {in:{str:'A"B\'C\\D'},expect:{out:'a"b\'c\\d'}}, \
  {in:{str:'\\\\"A'},expect:{out:'\\\\"a'}}, \
  {in:{str:"C:\\NEW\\B"},expect:{out:"c:\\new\\b"}} \
]

$data modify storage bs.string:lower in set value $(in)
assert run function #bs.string:lower
$assert data storage bs.string:lower $(expect)
$assert data storage bs.string:lower {in:$(in)}
