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
  {in:{str:"a,b,c,d",separator:","},expect:{out:["a","b","c","d"]}}, \
  {in:{str:"a,,b,,,c",separator:","},expect:{out:["a","","b","","","c"]}}, \
  {in:{str:",start,middle,end,",separator:","},expect:{out:["","start","middle","end",""]}}, \
  {in:{str:"  spaces  between  ",separator:" "},expect:{out:["","","spaces","","between","",""]}}, \
  {in:{str:"word<->split<->by<->arrow",separator:"<->"},expect:{out:["word","split","by","arrow"]}}, \
  {in:{str:"abcabxabcab",separator:"abcab"},expect:{out:["","x",""]}}, \
  {in:{str:"é★à★ê★ë",separator:"★"},expect:{out:["é","à","ê","ë"]}}, \
  {in:{str:"a:b:c:d:e",separator:":",count:2},expect:{out:["a","b","c:d:e"]}}, \
  {in:{str:"a:b:c",separator:":",count:-1},expect:{out:["a","b","c"]}}, \
  {in:{str:"a:b:c",separator:":",count:0},expect:{out:["a:b:c"]}}, \
  {in:{str:"abc",separator:","},expect:{out:["abc"]}}, \
  {in:{str:"abc",separator:"abcd"},expect:{out:["abc"]}}, \
  {in:{str:"abc",separator:""},expect:{out:["a","b","c"]}}, \
  {in:{str:"",separator:","},expect:{out:[""]}}, \
  {in:{str:"aaaaa",separator:"aa"},expect:{out:["","","a"]}}, \
  {in:{str:"aaaaa",separator:"aa",count:1},expect:{out:["","aaa"]}}, \
  {in:{str:'a"b\\c"d',separator:'"'},expect:{out:['a','b\\c','d']}}, \
  {in:{str:'a"b\\c"d',separator:'\\'},expect:{out:['a"b','c"d']}}, \
  {in:{str:'it\'s \'x\' and \'y\'',separator:'\'',count:1},expect:{out:['it','s \'x\' and \'y\'']}} \
]

$data modify storage bs.string:split in set value $(in)
assert run function #bs.string:split
$assert data storage bs.string:split $(expect)
$assert data storage bs.string:split {in:$(in)}
