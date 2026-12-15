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
  {in:{str:"Hello World",new:" Beautiful ",start:5,end:6},expect:{out:"Hello Beautiful World"}}, \
  {in:{str:"World",new:"Hello ",start:0,end:0},expect:{out:"Hello World"}}, \
  {in:{str:"Hello",new:" World",start:5,end:5},expect:{out:"Hello World"}}, \
  {in:{str:"",new:"test",start:0,end:0},expect:{out:"test"}}, \
  {in:{str:"test",new:"",start:0,end:4},expect:{out:""}}, \
  {in:{str:"éàêë",new:"à",start:1,end:4},expect:{out:"éà"}}, \
  {in:{str:"test",new:"good che",start:-4,end:-2},expect:{out:"good chest"}}, \
  {in:{str:'a"b',new:'\\',start:1,end:2},expect:{out:'a\\b'}}, \
  {in:{str:'it\'s',new:'\'s "',start:2,end:-1},expect:{out:'it\'s "s'}}, \
  {in:{str:'a\\nb',new:'x',start:0,end:1},expect:{out:'x\\nb'}}, \
  {in:{str:'ab',new:'\\u0041\\\\',start:1,end:1},expect:{out:'a\\u0041\\\\b'}} \
]

$data modify storage bs.string:replace_range in set value $(in)
assert run function #bs.string:replace_range
$assert data storage bs.string:replace_range $(expect)
$assert data storage bs.string:replace_range {in:$(in)}
