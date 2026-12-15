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

assert run function #bs.string:concat.in {list:["a","b"]}
assert data storage bs.string:concat {out:"ab"}
assert result 2 run function #bs.string:find.in {str:"abc",substr:"c",with:{}}
assert data storage bs.string:find {out:[2]}
assert run function #bs.string:lower.in {str:"AB"}
assert data storage bs.string:lower {out:"ab"}
assert run function #bs.string:parse.in {str:"42"}
assert data storage bs.string:parse {out:42}
assert run function #bs.string:replace.in {str:"a.b",old:".",new:"-",with:{}}
assert data storage bs.string:replace {out:"a-b"}
assert run function #bs.string:replace_range.in {str:"abc",new:"-",start:1,end:2}
assert data storage bs.string:replace_range {out:"a-c"}
assert run function #bs.string:reverse.in {str:"ab"}
assert data storage bs.string:reverse {out:"ba"}
assert run function #bs.string:split.in {str:"a b",separator:" ",with:{}}
assert data storage bs.string:split {out:["a","b"]}
assert run function #bs.string:to_list.in {str:"ab"}
assert data storage bs.string:to_list {out:["a","b"]}
assert run function #bs.string:to_string.in {value:{a:"x"}}
assert run function #bs.string:to_string.in {value:{a:"x"}}
assert data storage bs.string:to_string {out:'{a:"x"}'}
assert run function #bs.string:upper.in {str:"ab"}
assert data storage bs.string:upper {out:"AB"}
