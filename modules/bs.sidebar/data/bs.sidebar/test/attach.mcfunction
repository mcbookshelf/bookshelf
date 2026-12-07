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

scoreboard objectives add ward.sidebar.attach dummy
scoreboard objectives add ward.sidebar.attach.value dummy
scoreboard objectives add ward.sidebar.attach.full dummy
scoreboard objectives add ward.sidebar.attach.sizes dummy
scoreboard objectives add ward.sidebar.attach.fail dummy
scoreboard objectives add ward.sidebar.attach.nether dummy

# Each line gets a score holder, ordered from top to bottom
assert run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach",contents:[{left:{text:"Top",color:"gold"}},{left:{text:"Left"},right:{text:"Right"}},{left:"Bottom"}]}
assert score $0 ward.sidebar.attach matches 0
assert score $1 ward.sidebar.attach matches -1
assert score $2 ward.sidebar.attach matches -2
assert not score $3 ward.sidebar.attach matches -2147483648..

# Lines of plain text are not kept for a refresh
assert not data storage bs.sidebar: entries."ward.sidebar.attach"

# Attaching again with fewer lines clears the lines it no longer has
assert run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach",contents:[{left:"Top"},{left:{text:"Left",color:"gold"},right:"Right"}]}
assert score $1 ward.sidebar.attach matches -1
assert not score $2 ward.sidebar.attach matches -2147483648..
assert not data storage bs.sidebar: entries."ward.sidebar.attach"

# The sides that show a value are kept for a refresh
data modify storage ward.sidebar:attach value set value "ward"
data modify storage bs.sidebar:attach in set value {objective:"ward.sidebar.attach.value",contents:[{left:{text:"Top"}},{left:{storage:"ward.sidebar:attach",nbt:"value"}},{left:{text:"Left"},right:{storage:"ward.sidebar:attach",nbt:"value"}}]}
assert run function #bs.sidebar:attach
assert data storage bs.sidebar: entries."ward.sidebar.attach.value"{n:2,t0:"name $1",f0:"",i0:1,t1:"numberformat $2",f1:"fixed ",i1:5}
assert data storage bs.sidebar: entries."ward.sidebar.attach.value".sides[1].storage
assert data storage bs.sidebar: entries."ward.sidebar.attach.value".sides[5].storage

# The inputs are kept
assert result 3 run execute if data storage bs.sidebar:attach in.contents[]

# Attaching again replaces the lines
assert run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.value",contents:[{left:{storage:"ward.sidebar:attach",nbt:"value"}}]}
assert data storage bs.sidebar: entries."ward.sidebar.attach.value"{n:1,t0:"name $0"}
assert not data storage bs.sidebar: entries."ward.sidebar.attach.value".t1

# Each side is optional: a line keeps its place with a right side alone, or with no side
assert run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.value",contents:[{right:{storage:"ward.sidebar:attach",nbt:"value"}},{},{left:{storage:"ward.sidebar:attach",nbt:"value"}}]}
assert score $1 ward.sidebar.attach.value matches -1
assert data storage bs.sidebar: entries."ward.sidebar.attach.value"{n:2,t0:"name $2",t1:"numberformat $0"}
assert not data storage bs.sidebar: entries."ward.sidebar.attach.value".t2

# A side written as a list is one text component
assert run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.value",contents:[{left:["Value: ",{storage:"ward.sidebar:attach",nbt:"value"}],right:["a","b"]}]}
assert data storage bs.sidebar: entries."ward.sidebar.attach.value"{n:1,t0:"name $0"}
assert data storage bs.sidebar: entries."ward.sidebar.attach.value".sides[0].extra[0].storage

# 15 lines fit
assert run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.full",contents:[{left:"1"},{left:"2"},{left:"3"},{left:"4"},{left:"5"},{left:"6"},{left:"7"},{left:"8"},{left:"9"},{left:"10"},{left:"11"},{left:"12"},{left:"13"},{left:"14"},{left:"15",right:{storage:"ward.sidebar:attach",nbt:"value"}}]}
assert score $14 ward.sidebar.attach.full matches -14
assert not score $15 ward.sidebar.attach.full matches -2147483648..
assert data storage bs.sidebar: entries."ward.sidebar.attach.full"{n:1,t0:"numberformat $14"}

# Every number of lines works: each added line gets its holder, and its two sides are kept for a refresh
data modify storage bs.sidebar:attach in set value {objective:"ward.sidebar.attach.sizes",contents:[]}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $0 ward.sidebar.attach.sizes matches 0
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:2,t0:"name $0",t1:"numberformat $0"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $1 ward.sidebar.attach.sizes matches -1
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:4,t1:"name $1",t3:"numberformat $1"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $2 ward.sidebar.attach.sizes matches -2
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:6,t2:"name $2",t5:"numberformat $2"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $3 ward.sidebar.attach.sizes matches -3
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:8,t3:"name $3",t7:"numberformat $3"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $4 ward.sidebar.attach.sizes matches -4
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:10,t4:"name $4",t9:"numberformat $4"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $5 ward.sidebar.attach.sizes matches -5
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:12,t5:"name $5",t11:"numberformat $5"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $6 ward.sidebar.attach.sizes matches -6
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:14,t6:"name $6",t13:"numberformat $6"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $7 ward.sidebar.attach.sizes matches -7
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:16,t7:"name $7",t15:"numberformat $7"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $8 ward.sidebar.attach.sizes matches -8
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:18,t8:"name $8",t17:"numberformat $8"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $9 ward.sidebar.attach.sizes matches -9
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:20,t9:"name $9",t19:"numberformat $9"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $10 ward.sidebar.attach.sizes matches -10
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:22,t10:"name $10",t21:"numberformat $10"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $11 ward.sidebar.attach.sizes matches -11
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:24,t11:"name $11",t23:"numberformat $11"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $12 ward.sidebar.attach.sizes matches -12
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:26,t12:"name $12",t25:"numberformat $12"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $13 ward.sidebar.attach.sizes matches -13
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:28,t13:"name $13",t27:"numberformat $13"}
data modify storage bs.sidebar:attach in.contents append value {left:{storage:"ward.sidebar:attach",nbt:"value"},right:{storage:"ward.sidebar:attach",nbt:"value"}}
assert run function #bs.sidebar:attach
assert score $14 ward.sidebar.attach.sizes matches -14
assert data storage bs.sidebar: entries."ward.sidebar.attach.sizes"{n:30,t14:"name $14",t29:"numberformat $14"}

# An objective that does not exist fails
assert not run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.none",contents:[{left:"Line"}]}

# No line, or more than 15 lines, fails
assert not run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.fail",contents:[]}
assert not run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.fail",contents:[{left:"1"},{left:"2"},{left:"3"},{left:"4"},{left:"5"},{left:"6"},{left:"7"},{left:"8"},{left:"9"},{left:"10"},{left:"11"},{left:"12"},{left:"13"},{left:"14"},{left:"15"},{left:"16"}]}
assert not score $0 ward.sidebar.attach.fail matches -2147483648..

# A side that is not a text component fails
assert not run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.fail",contents:[{left:"Line"},{left:{ward:1b}}]}
assert not run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.fail",contents:[{left:"Left",right:{ward:1b}}]}
assert not run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.fail",contents:[{left:{ward:1b},right:{ward:1b}}]}
assert not score $0 ward.sidebar.attach.fail matches -2147483648..

# Lines are attached from any dimension
data modify storage ward.sidebar:attach value set value "ward"
assert run execute in minecraft:the_nether run function #bs.sidebar:attach.in {objective:"ward.sidebar.attach.nether",contents:[{left:"Top"},{left:"Left",right:{storage:"ward.sidebar:attach",nbt:"value"}}]}
assert score $1 ward.sidebar.attach.nether matches -1
assert data storage bs.sidebar: entries."ward.sidebar.attach.nether"

scoreboard objectives remove ward.sidebar.attach
scoreboard objectives remove ward.sidebar.attach.value
scoreboard objectives remove ward.sidebar.attach.full
scoreboard objectives remove ward.sidebar.attach.sizes
scoreboard objectives remove ward.sidebar.attach.fail
scoreboard objectives remove ward.sidebar.attach.nether
