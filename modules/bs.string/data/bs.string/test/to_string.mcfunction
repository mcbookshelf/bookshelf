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
  {in:{value:42},expect:{out:"42"}}, \
  {in:{value:1.5f},expect:{out:"1.5f"}}, \
  {in:{value:3b},expect:{out:"3b"}}, \
  {in:{value:[1,2]},expect:{out:"[1,2]"}}, \
  {in:{value:{a:1b}},expect:{out:"{a:1b}"}}, \
  {in:{value:[I;1,2]},expect:{out:"[I;1,2]"}}, \
  {in:{value:[]},expect:{out:"[]"}}, \
  {in:{value:{a:"x",b:[" ","a, b: c"]}},expect:{out:'{a:"x",b:[" ","a, b: c"]}'}}, \
  {in:{value:"hello"},expect:{out:"hello"}}, \
  {in:{value:'say "hi", it\'s \\'},expect:{out:'say "hi", it\'s \\'}}, \
  {in:{value:{a:"it's"}},expect:{out:'{a:"it\'s"}'}}, \
  {in:{value:{a:'say "hi"'}},expect:{out:"{a:'say \"hi\"'}"}}, \
  {in:{value:{a:"x\\y"}},expect:{out:'{a:"x\\\\y"}'}}, \
  {in:{value:["it's"," ","a, b: c",[I;1,2],{}]},expect:{out:'["it\'s"," ","a, b: c",[I;1,2],{}]'}}, \
  {in:{value:{"c d":{e:["it's"]}}},expect:{out:'{"c d":{e:["it\'s"]}}'}} \
]

$data modify storage bs.string:to_string in set value $(in)
assert run function #bs.string:to_string
assert run function #bs.string:to_string
$assert data storage bs.string:to_string $(expect)
$assert data storage bs.string:to_string {in:$(in)}
