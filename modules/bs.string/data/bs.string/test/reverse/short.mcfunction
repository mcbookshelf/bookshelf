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
  {in:{str:"Hello World"},expect:{out:"dlroW olleH"}}, \
  {in:{str:"12345"},expect:{out:"54321"}}, \
  {in:{str:"ab"},expect:{out:"ba"}}, \
  {in:{str:"!@#$%^é★"},expect:{out:"★é^%$#@!"}}, \
  {in:{str:'a"b\'c\\d'},expect:{out:'d\\c\'b"a'}}, \
  {in:{str:""},expect:{out:""}}, \
  {in:{str:"a"},expect:{out:"a"}}, \
  {in:{str:"abc"},expect:{out:"cba"}} \
]

$data modify storage bs.string:reverse in set value $(in)
assert run function #bs.string:reverse
$assert data storage bs.string:reverse $(expect)
$assert data storage bs.string:reverse {in:$(in)}
