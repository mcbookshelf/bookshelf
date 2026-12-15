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
  {in:{str:"hello world",substr:"world"},result:6,expect:{out:[6]}}, \
  {in:{str:"abcabc",substr:"cab"},result:2,expect:{out:[2]}}, \
  {in:{str:"baaaa",substr:"aa"},result:1,expect:{out:[1]}}, \
  {in:{str:"aaaab",substr:"aab"},result:2,expect:{out:[2]}}, \
  {in:{str:"ababcabcab",substr:"abcab"},result:2,expect:{out:[2]}}, \
  {in:{str:"abcxdx",substr:"x"},result:3,expect:{out:[3]}}, \
  {in:{str:"hello world",substr:"d"},result:10,expect:{out:[10]}}, \
  {in:{str:"same",substr:"same"},result:0,expect:{out:[0]}}, \
  {in:{str:"éàêëàéêë",substr:"êë"},result:2,expect:{out:[2]}}, \
  {in:{str:"Test TEST test",substr:"test"},result:10,expect:{out:[10]}}, \
  {in:{str:"test test test",substr:" "},result:4,expect:{out:[4]}}, \
  {in:{str:'say "hi"',substr:'"hi"'},result:4,expect:{out:[4]}}, \
  {in:{str:'C:\\new\\x',substr:'\\x'},result:6,expect:{out:[6]}}, \
  {in:{str:'it\'s \'a\'',substr:'\'a\''},result:5,expect:{out:[5]}}, \
  {in:{str:'a\\"b',substr:'\\"'},result:1,expect:{out:[1]}}, \
  {in:{str:"test test test",substr:"test",count:-1},result:0,expect:{out:[0,5,10]}}, \
  {in:{str:"aaaaa",substr:"aa",count:-1},result:0,expect:{out:[0,1,2,3]}}, \
  {in:{str:"abcabcabxabcab",substr:"abcab",count:-1},result:0,expect:{out:[0,3,9]}}, \
  {in:{str:"find find find find",substr:"find",count:2},result:0,expect:{out:[0,5]}}, \
  {in:{str:"find find find find",substr:"find",count:-1},result:0,expect:{out:[0,5,10,15]}}, \
  {in:{str:"éàêëàéêë",substr:"êë",count:-1},result:2,expect:{out:[2,6]}}, \
  {in:{str:"Test TEST test",substr:"test",count:-1},result:10,expect:{out:[10]}} \
]

$data modify storage bs.string:find in set value $(in)
execute store success storage ward.string:find ok byte 1 store result storage ward.string:find result int 1 run function #bs.string:find
$assert data storage ward.string:find {ok:1b,result:$(result)}
$assert data storage bs.string:find $(expect)
$assert data storage bs.string:find {in:$(in)}
