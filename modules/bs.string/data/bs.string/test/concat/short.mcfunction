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
  {in:{list:["Hello ","World"]},expect:{out:"Hello World"}}, \
  {in:{list:[]},expect:{out:""}}, \
  {in:{list:["solo"]},expect:{out:"solo"}}, \
  {in:{list:["","a","","b",""]},expect:{out:"ab"}}, \
  {in:{list:["é","★","ꞪＷ"]},expect:{out:"é★ꞪＷ"}}, \
  {in:{list:['say "hi" ',"it's ","a\\b",'"',"'","\\"]},expect:{out:'say "hi" it\'s a\\b"\'\\'}}, \
  {in:{list:['"']},expect:{out:'"'}}, \
  {in:{list:["\\n","\\u0041"]},expect:{out:"\\n\\u0041"}}, \
  {in:{list:['x"y\'z',"-",'x"y\'z']},expect:{out:'x"y\'z-x"y\'z'}}, \
  {in:{list:['x"y\'z',"-"]},expect:{out:'x"y\'z-'}}, \
  {in:{list:["a","b"]},expect:{out:"ab"}} \
]

$data modify storage bs.string:concat in set value $(in)
assert run function #bs.string:concat
assert run function #bs.string:concat
$assert data storage bs.string:concat $(expect)
$assert data storage bs.string:concat {in:$(in)}
