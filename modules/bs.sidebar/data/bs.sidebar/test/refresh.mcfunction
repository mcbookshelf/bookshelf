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

scoreboard objectives add ward.sidebar.refresh dummy
scoreboard objectives add ward.sidebar.refresh.plain dummy
scoreboard objectives add ward.sidebar.refresh.sizes dummy
scoreboard objectives add ward.sidebar.refresh.none dummy
data modify storage ward.sidebar:refresh value set value "ward"
function #bs.sidebar:attach.in {objective:"ward.sidebar.refresh",contents:[{left:{text:"Top"}},{left:{text:"Left"},right:{storage:"ward.sidebar:refresh",nbt:"value"}},{left:{storage:"ward.sidebar:refresh",nbt:"value"}}]}
function #bs.sidebar:attach.in {objective:"ward.sidebar.refresh.plain",contents:[{left:{text:"Top"}}]}

# Only the lines that show a value are set again: setting the text of a line that was reset gives it a score
scoreboard players reset * ward.sidebar.refresh
data modify storage bs.sidebar:refresh in set value {objective:"ward.sidebar.refresh"}
function #bs.sidebar:refresh
assert not score $0 ward.sidebar.refresh matches -2147483648..
assert score $1 ward.sidebar.refresh matches 0
assert score $2 ward.sidebar.refresh matches 0
assert not score $3 ward.sidebar.refresh matches -2147483648..

# The objective can be given as an argument
scoreboard players reset * ward.sidebar.refresh
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh"}
assert score $1 ward.sidebar.refresh matches 0
assert score $2 ward.sidebar.refresh matches 0

# A sidebar of plain text, or an objective that is not a sidebar, has nothing to refresh
scoreboard players reset * ward.sidebar.refresh.plain
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.plain"}
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.none"}
assert not score $0 ward.sidebar.refresh.plain matches -2147483648..

# Every number of sides that show a value works: each step adds one, resets the lines, and sets them again
data modify storage bs.sidebar:attach in set value {objective:"ward.sidebar.refresh.sizes",contents:[]}
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $0 ward.sidebar.refresh.sizes matches 0
assert not score $1 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $0 ward.sidebar.refresh.sizes matches 0
assert not score $1 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $1 ward.sidebar.refresh.sizes matches 0
assert not score $2 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $1 ward.sidebar.refresh.sizes matches 0
assert not score $2 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $2 ward.sidebar.refresh.sizes matches 0
assert not score $3 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $2 ward.sidebar.refresh.sizes matches 0
assert not score $3 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $3 ward.sidebar.refresh.sizes matches 0
assert not score $4 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $3 ward.sidebar.refresh.sizes matches 0
assert not score $4 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $4 ward.sidebar.refresh.sizes matches 0
assert not score $5 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $4 ward.sidebar.refresh.sizes matches 0
assert not score $5 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $5 ward.sidebar.refresh.sizes matches 0
assert not score $6 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $5 ward.sidebar.refresh.sizes matches 0
assert not score $6 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $6 ward.sidebar.refresh.sizes matches 0
assert not score $7 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $6 ward.sidebar.refresh.sizes matches 0
assert not score $7 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $7 ward.sidebar.refresh.sizes matches 0
assert not score $8 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $7 ward.sidebar.refresh.sizes matches 0
assert not score $8 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $8 ward.sidebar.refresh.sizes matches 0
assert not score $9 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $8 ward.sidebar.refresh.sizes matches 0
assert not score $9 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $9 ward.sidebar.refresh.sizes matches 0
assert not score $10 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $9 ward.sidebar.refresh.sizes matches 0
assert not score $10 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $10 ward.sidebar.refresh.sizes matches 0
assert not score $11 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $10 ward.sidebar.refresh.sizes matches 0
assert not score $11 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $11 ward.sidebar.refresh.sizes matches 0
assert not score $12 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $11 ward.sidebar.refresh.sizes matches 0
assert not score $12 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $12 ward.sidebar.refresh.sizes matches 0
assert not score $13 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $12 ward.sidebar.refresh.sizes matches 0
assert not score $13 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $13 ward.sidebar.refresh.sizes matches 0
assert not score $14 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $13 ward.sidebar.refresh.sizes matches 0
assert not score $14 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents append value {left:"Left",right:{storage:"ward.sidebar:refresh",nbt:"value"}}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $14 ward.sidebar.refresh.sizes matches 0
assert not score $15 ward.sidebar.refresh.sizes matches -2147483648..
data modify storage bs.sidebar:attach in.contents[-1].left set value {storage:"ward.sidebar:refresh",nbt:"value"}
function #bs.sidebar:attach
scoreboard players reset * ward.sidebar.refresh.sizes
function #bs.sidebar:refresh.in {objective:"ward.sidebar.refresh.sizes"}
assert score $14 ward.sidebar.refresh.sizes matches 0
assert not score $15 ward.sidebar.refresh.sizes matches -2147483648..

scoreboard objectives remove ward.sidebar.refresh
scoreboard objectives remove ward.sidebar.refresh.sizes
scoreboard objectives remove ward.sidebar.refresh.plain
scoreboard objectives remove ward.sidebar.refresh.none
