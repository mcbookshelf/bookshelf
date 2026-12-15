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
  {in:{str:"ɦello ｗorld! 123"},expect:{out:"ꞪELLO ＷORLD! 123"}}, \
  {in:{str:"straße"},expect:{out:"STRASSE"}}, \
  {in:{str:"a"},expect:{out:"A"}}, \
  {in:{str:"abc"},expect:{out:"ABC"}}, \
  {in:{str:""},expect:{out:""}}, \
  {in:{str:'a"b\'c\\d'},expect:{out:'A"B\'C\\D'}}, \
  {in:{str:'\\\\"a'},expect:{out:'\\\\"A'}}, \
  {in:{str:"c:\\new\\b"},expect:{out:"C:\\NEW\\B"}} \
]

$data modify storage bs.string:upper in set value $(in)
assert run function #bs.string:upper
$assert data storage bs.string:upper $(expect)
$assert data storage bs.string:upper {in:$(in)}
