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
  {in:{str:"hello world",old:"world",new:"minecraft"},expect:{out:"hello minecraft"}}, \
  {in:{str:"a a a a",old:"a",new:"b"},expect:{out:"b b b b"}}, \
  {in:{str:"short",old:"short",new:"very long replacement"},expect:{out:"very long replacement"}}, \
  {in:{str:"very long original",old:"very long",new:"short"},expect:{out:"short original"}}, \
  {in:{str:"remove this",old:"this",new:""},expect:{out:"remove "}}, \
  {in:{str:"aaaaa",old:"aa",new:"b"},expect:{out:"bba"}}, \
  {in:{str:"aaaaaaa",old:"aa",new:"b",count:2},expect:{out:"bbaaa"}}, \
  {in:{str:"abcabcabxabcab",old:"abcab",new:"-"},expect:{out:"-cabx-"}}, \
  {in:{str:"Test test TEST",old:"test",new:"replaced"},expect:{out:"Test replaced TEST"}}, \
  {in:{str:"éàêë",old:"ê",new:"e"},expect:{out:"éàeë"}}, \
  {in:{str:"replace replace replace replace",old:"replace",new:"changed",count:2},expect:{out:"changed changed replace replace"}}, \
  {in:{str:"test test test",old:"test",new:"done",count:1},expect:{out:"done test test"}}, \
  {in:{str:"test test",old:"test",new:"done",count:-1},expect:{out:"done done"}}, \
  {in:{str:"test test",old:"test",new:"done",count:0},expect:{out:"test test"}}, \
  {in:{str:"hello world",old:"z",new:"y"},expect:{out:"hello world"}}, \
  {in:{str:"hello",old:"hello world",new:"y"},expect:{out:"hello"}}, \
  {in:{str:"",old:"test",new:"replace"},expect:{out:""}}, \
  {in:{str:'say "hi"',old:"hi",new:"it's \\o/"},expect:{out:'say "it\'s \\o/"'}}, \
  {in:{str:'it\'s "x" or "x"',old:'"x"',new:'y'},expect:{out:'it\'s y or y'}}, \
  {in:{str:'C:\\a\\b',old:'\\',new:'/'},expect:{out:'C:/a/b'}}, \
  {in:{str:'a.b.c',old:'.',new:'\'"\\',count:1},expect:{out:'a\'"\\b.c'}} \
]

$data modify storage bs.string:replace in set value $(in)
assert run function #bs.string:replace
$assert data storage bs.string:replace $(expect)
$assert data storage bs.string:replace {in:$(in)}
