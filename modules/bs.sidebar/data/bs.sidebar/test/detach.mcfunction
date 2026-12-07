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

scoreboard objectives add ward.sidebar.detach dummy
scoreboard objectives add ward.sidebar.detach.plain dummy
data modify storage ward.sidebar:detach value set value "ward"
function #bs.sidebar:attach.in {objective:"ward.sidebar.detach",contents:[{left:"Top"},{left:"Left",right:{storage:"ward.sidebar:detach",nbt:"value"}},{left:"Bottom"}]}

# The lines and the refresh entry are removed, and the objective is kept
function #bs.sidebar:detach.in {objective:"ward.sidebar.detach"}
assert not score $0 ward.sidebar.detach matches -2147483648..
assert not score $1 ward.sidebar.detach matches -2147483648..
assert not score $2 ward.sidebar.detach matches -2147483648..
assert not data storage bs.sidebar: entries."ward.sidebar.detach"
assert run scoreboard objectives modify ward.sidebar.detach displayname "Ward"

# A detached sidebar has nothing to refresh
function #bs.sidebar:refresh.in {objective:"ward.sidebar.detach"}
assert not score $1 ward.sidebar.detach matches -2147483648..

# The objective can be given in storage, and a sidebar of plain text is detached too
function #bs.sidebar:attach.in {objective:"ward.sidebar.detach.plain",contents:[{left:"Top"}]}
data modify storage bs.sidebar:detach in set value {objective:"ward.sidebar.detach.plain"}
function #bs.sidebar:detach
assert not score $0 ward.sidebar.detach.plain matches -2147483648..

scoreboard objectives remove ward.sidebar.detach
scoreboard objectives remove ward.sidebar.detach.plain
