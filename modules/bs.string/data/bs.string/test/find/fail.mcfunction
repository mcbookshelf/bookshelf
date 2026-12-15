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
  {in:{str:"hello minecraft",substr:"world"}}, \
  {in:{str:"",substr:"test"}}, \
  {in:{str:"test",substr:""}}, \
  {in:{str:"test",substr:"tests"}}, \
  {in:{str:"find find",substr:"find",count:0}}, \
  {in:{str:"hello world",substr:"z",count:-1}}, \
  {in:{str:"",substr:"test",count:-1}}, \
  {in:{str:"test",substr:"",count:-1}} \
]

$data modify storage bs.string:find in set value $(in)
assert not run function #bs.string:find
assert data storage bs.string:find {out:[]}
