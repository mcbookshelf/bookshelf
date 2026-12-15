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
  {in:{str:"42"},expect:{out:42}}, \
  {in:{str:"1.5d"},expect:{out:1.5d}}, \
  {in:{str:"true"},expect:{out:1b}}, \
  {in:{str:"[1b,2b]"},expect:{out:[1b,2b]}}, \
  {in:{str:"{a:1,b:[2]}"},expect:{out:{a:1,b:[2]}}}, \
  {in:{str:"hello"},expect:{out:"hello"}} \
]

$data modify storage bs.string:parse in set value $(in)
assert run function #bs.string:parse
assert run function #bs.string:parse
$assert data storage bs.string:parse $(expect)
$assert data storage bs.string:parse {in:$(in)}
