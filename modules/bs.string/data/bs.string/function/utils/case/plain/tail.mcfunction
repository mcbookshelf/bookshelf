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

execute if score #c bs.ctx matches 0 run return 1
data modify storage bs.string: _.1 set string storage bs.string: _.str 0 1
function bs.string:utils/case/lookup/1 with storage bs.string: _
execute if score #c bs.ctx matches 1 run return run function bs.string:utils/pack/1 with storage bs.string: _
data modify storage bs.string: _.2 set string storage bs.string: _.str 1 2
function bs.string:utils/case/lookup/2 with storage bs.string: _
execute if score #c bs.ctx matches 2 run return run function bs.string:utils/pack/2 with storage bs.string: _
data modify storage bs.string: _.3 set string storage bs.string: _.str 2 3
function bs.string:utils/case/lookup/3 with storage bs.string: _
execute if score #c bs.ctx matches 3 run return run function bs.string:utils/pack/3 with storage bs.string: _
data modify storage bs.string: _.4 set string storage bs.string: _.str 3 4
function bs.string:utils/case/lookup/4 with storage bs.string: _
execute if score #c bs.ctx matches 4 run return run function bs.string:utils/pack/4 with storage bs.string: _
data modify storage bs.string: _.5 set string storage bs.string: _.str 4 5
function bs.string:utils/case/lookup/5 with storage bs.string: _
execute if score #c bs.ctx matches 5 run return run function bs.string:utils/pack/5 with storage bs.string: _
data modify storage bs.string: _.6 set string storage bs.string: _.str 5 6
function bs.string:utils/case/lookup/6 with storage bs.string: _
execute if score #c bs.ctx matches 6 run return run function bs.string:utils/pack/6 with storage bs.string: _
data modify storage bs.string: _.7 set string storage bs.string: _.str 6 7
function bs.string:utils/case/lookup/7 with storage bs.string: _
execute if score #c bs.ctx matches 7 run return run function bs.string:utils/pack/7 with storage bs.string: _
data modify storage bs.string: _.8 set string storage bs.string: _.str 7 8
function bs.string:utils/case/lookup/8 with storage bs.string: _
execute if score #c bs.ctx matches 8 run return run function bs.string:utils/pack/8 with storage bs.string: _
data modify storage bs.string: _.9 set string storage bs.string: _.str 8 9
function bs.string:utils/case/lookup/9 with storage bs.string: _
execute if score #c bs.ctx matches 9 run return run function bs.string:utils/pack/9 with storage bs.string: _
data modify storage bs.string: _.10 set string storage bs.string: _.str 9 10
function bs.string:utils/case/lookup/10 with storage bs.string: _
execute if score #c bs.ctx matches 10 run return run function bs.string:utils/pack/10 with storage bs.string: _
data modify storage bs.string: _.11 set string storage bs.string: _.str 10 11
function bs.string:utils/case/lookup/11 with storage bs.string: _
execute if score #c bs.ctx matches 11 run return run function bs.string:utils/pack/11 with storage bs.string: _
data modify storage bs.string: _.12 set string storage bs.string: _.str 11 12
function bs.string:utils/case/lookup/12 with storage bs.string: _
execute if score #c bs.ctx matches 12 run return run function bs.string:utils/pack/12 with storage bs.string: _
data modify storage bs.string: _.13 set string storage bs.string: _.str 12 13
function bs.string:utils/case/lookup/13 with storage bs.string: _
execute if score #c bs.ctx matches 13 run return run function bs.string:utils/pack/13 with storage bs.string: _
data modify storage bs.string: _.14 set string storage bs.string: _.str 13 14
function bs.string:utils/case/lookup/14 with storage bs.string: _
execute if score #c bs.ctx matches 14 run return run function bs.string:utils/pack/14 with storage bs.string: _
data modify storage bs.string: _.15 set string storage bs.string: _.str 14 15
function bs.string:utils/case/lookup/15 with storage bs.string: _
execute if score #c bs.ctx matches 15 run return run function bs.string:utils/pack/15 with storage bs.string: _
data modify storage bs.string: _.16 set string storage bs.string: _.str 15 16
function bs.string:utils/case/lookup/16 with storage bs.string: _
execute if score #c bs.ctx matches 16 run return run function bs.string:utils/pack/16 with storage bs.string: _
data modify storage bs.string: _.17 set string storage bs.string: _.str 16 17
function bs.string:utils/case/lookup/17 with storage bs.string: _
execute if score #c bs.ctx matches 17 run return run function bs.string:utils/pack/17 with storage bs.string: _
data modify storage bs.string: _.18 set string storage bs.string: _.str 17 18
function bs.string:utils/case/lookup/18 with storage bs.string: _
execute if score #c bs.ctx matches 18 run return run function bs.string:utils/pack/18 with storage bs.string: _
data modify storage bs.string: _.19 set string storage bs.string: _.str 18 19
function bs.string:utils/case/lookup/19 with storage bs.string: _
execute if score #c bs.ctx matches 19 run return run function bs.string:utils/pack/19 with storage bs.string: _
data modify storage bs.string: _.20 set string storage bs.string: _.str 19 20
function bs.string:utils/case/lookup/20 with storage bs.string: _
execute if score #c bs.ctx matches 20 run return run function bs.string:utils/pack/20 with storage bs.string: _
data modify storage bs.string: _.21 set string storage bs.string: _.str 20 21
function bs.string:utils/case/lookup/21 with storage bs.string: _
execute if score #c bs.ctx matches 21 run return run function bs.string:utils/pack/21 with storage bs.string: _
data modify storage bs.string: _.22 set string storage bs.string: _.str 21 22
function bs.string:utils/case/lookup/22 with storage bs.string: _
execute if score #c bs.ctx matches 22 run return run function bs.string:utils/pack/22 with storage bs.string: _
data modify storage bs.string: _.23 set string storage bs.string: _.str 22 23
function bs.string:utils/case/lookup/23 with storage bs.string: _
execute if score #c bs.ctx matches 23 run return run function bs.string:utils/pack/23 with storage bs.string: _
data modify storage bs.string: _.24 set string storage bs.string: _.str 23 24
function bs.string:utils/case/lookup/24 with storage bs.string: _
execute if score #c bs.ctx matches 24 run return run function bs.string:utils/pack/24 with storage bs.string: _
data modify storage bs.string: _.25 set string storage bs.string: _.str 24 25
function bs.string:utils/case/lookup/25 with storage bs.string: _
execute if score #c bs.ctx matches 25 run return run function bs.string:utils/pack/25 with storage bs.string: _
data modify storage bs.string: _.26 set string storage bs.string: _.str 25 26
function bs.string:utils/case/lookup/26 with storage bs.string: _
execute if score #c bs.ctx matches 26 run return run function bs.string:utils/pack/26 with storage bs.string: _
data modify storage bs.string: _.27 set string storage bs.string: _.str 26 27
function bs.string:utils/case/lookup/27 with storage bs.string: _
execute if score #c bs.ctx matches 27 run return run function bs.string:utils/pack/27 with storage bs.string: _
data modify storage bs.string: _.28 set string storage bs.string: _.str 27 28
function bs.string:utils/case/lookup/28 with storage bs.string: _
execute if score #c bs.ctx matches 28 run return run function bs.string:utils/pack/28 with storage bs.string: _
data modify storage bs.string: _.29 set string storage bs.string: _.str 28 29
function bs.string:utils/case/lookup/29 with storage bs.string: _
execute if score #c bs.ctx matches 29 run return run function bs.string:utils/pack/29 with storage bs.string: _
data modify storage bs.string: _.30 set string storage bs.string: _.str 29 30
function bs.string:utils/case/lookup/30 with storage bs.string: _
execute if score #c bs.ctx matches 30 run return run function bs.string:utils/pack/30 with storage bs.string: _
data modify storage bs.string: _.31 set string storage bs.string: _.str 30 31
function bs.string:utils/case/lookup/31 with storage bs.string: _
execute if score #c bs.ctx matches 31 run return run function bs.string:utils/pack/31 with storage bs.string: _
data modify storage bs.string: _.32 set string storage bs.string: _.str 31 32
function bs.string:utils/case/lookup/32 with storage bs.string: _
execute if score #c bs.ctx matches 32 run return run function bs.string:utils/pack/32 with storage bs.string: _
data modify storage bs.string: _.33 set string storage bs.string: _.str 32 33
function bs.string:utils/case/lookup/33 with storage bs.string: _
execute if score #c bs.ctx matches 33 run return run function bs.string:utils/pack/33 with storage bs.string: _
data modify storage bs.string: _.34 set string storage bs.string: _.str 33 34
function bs.string:utils/case/lookup/34 with storage bs.string: _
execute if score #c bs.ctx matches 34 run return run function bs.string:utils/pack/34 with storage bs.string: _
data modify storage bs.string: _.35 set string storage bs.string: _.str 34 35
function bs.string:utils/case/lookup/35 with storage bs.string: _
execute if score #c bs.ctx matches 35 run return run function bs.string:utils/pack/35 with storage bs.string: _
data modify storage bs.string: _.36 set string storage bs.string: _.str 35 36
function bs.string:utils/case/lookup/36 with storage bs.string: _
execute if score #c bs.ctx matches 36 run return run function bs.string:utils/pack/36 with storage bs.string: _
data modify storage bs.string: _.37 set string storage bs.string: _.str 36 37
function bs.string:utils/case/lookup/37 with storage bs.string: _
execute if score #c bs.ctx matches 37 run return run function bs.string:utils/pack/37 with storage bs.string: _
data modify storage bs.string: _.38 set string storage bs.string: _.str 37 38
function bs.string:utils/case/lookup/38 with storage bs.string: _
execute if score #c bs.ctx matches 38 run return run function bs.string:utils/pack/38 with storage bs.string: _
data modify storage bs.string: _.39 set string storage bs.string: _.str 38 39
function bs.string:utils/case/lookup/39 with storage bs.string: _
execute if score #c bs.ctx matches 39 run return run function bs.string:utils/pack/39 with storage bs.string: _
data modify storage bs.string: _.40 set string storage bs.string: _.str 39 40
function bs.string:utils/case/lookup/40 with storage bs.string: _
execute if score #c bs.ctx matches 40 run return run function bs.string:utils/pack/40 with storage bs.string: _
data modify storage bs.string: _.41 set string storage bs.string: _.str 40 41
function bs.string:utils/case/lookup/41 with storage bs.string: _
execute if score #c bs.ctx matches 41 run return run function bs.string:utils/pack/41 with storage bs.string: _
data modify storage bs.string: _.42 set string storage bs.string: _.str 41 42
function bs.string:utils/case/lookup/42 with storage bs.string: _
execute if score #c bs.ctx matches 42 run return run function bs.string:utils/pack/42 with storage bs.string: _
data modify storage bs.string: _.43 set string storage bs.string: _.str 42 43
function bs.string:utils/case/lookup/43 with storage bs.string: _
execute if score #c bs.ctx matches 43 run return run function bs.string:utils/pack/43 with storage bs.string: _
data modify storage bs.string: _.44 set string storage bs.string: _.str 43 44
function bs.string:utils/case/lookup/44 with storage bs.string: _
execute if score #c bs.ctx matches 44 run return run function bs.string:utils/pack/44 with storage bs.string: _
data modify storage bs.string: _.45 set string storage bs.string: _.str 44 45
function bs.string:utils/case/lookup/45 with storage bs.string: _
execute if score #c bs.ctx matches 45 run return run function bs.string:utils/pack/45 with storage bs.string: _
data modify storage bs.string: _.46 set string storage bs.string: _.str 45 46
function bs.string:utils/case/lookup/46 with storage bs.string: _
execute if score #c bs.ctx matches 46 run return run function bs.string:utils/pack/46 with storage bs.string: _
data modify storage bs.string: _.47 set string storage bs.string: _.str 46 47
function bs.string:utils/case/lookup/47 with storage bs.string: _
execute if score #c bs.ctx matches 47 run return run function bs.string:utils/pack/47 with storage bs.string: _
data modify storage bs.string: _.48 set string storage bs.string: _.str 47 48
function bs.string:utils/case/lookup/48 with storage bs.string: _
execute if score #c bs.ctx matches 48 run return run function bs.string:utils/pack/48 with storage bs.string: _
data modify storage bs.string: _.49 set string storage bs.string: _.str 48 49
function bs.string:utils/case/lookup/49 with storage bs.string: _
execute if score #c bs.ctx matches 49 run return run function bs.string:utils/pack/49 with storage bs.string: _
data modify storage bs.string: _.50 set string storage bs.string: _.str 49 50
function bs.string:utils/case/lookup/50 with storage bs.string: _
execute if score #c bs.ctx matches 50 run return run function bs.string:utils/pack/50 with storage bs.string: _
data modify storage bs.string: _.51 set string storage bs.string: _.str 50 51
function bs.string:utils/case/lookup/51 with storage bs.string: _
execute if score #c bs.ctx matches 51 run return run function bs.string:utils/pack/51 with storage bs.string: _
data modify storage bs.string: _.52 set string storage bs.string: _.str 51 52
function bs.string:utils/case/lookup/52 with storage bs.string: _
execute if score #c bs.ctx matches 52 run return run function bs.string:utils/pack/52 with storage bs.string: _
data modify storage bs.string: _.53 set string storage bs.string: _.str 52 53
function bs.string:utils/case/lookup/53 with storage bs.string: _
execute if score #c bs.ctx matches 53 run return run function bs.string:utils/pack/53 with storage bs.string: _
data modify storage bs.string: _.54 set string storage bs.string: _.str 53 54
function bs.string:utils/case/lookup/54 with storage bs.string: _
execute if score #c bs.ctx matches 54 run return run function bs.string:utils/pack/54 with storage bs.string: _
data modify storage bs.string: _.55 set string storage bs.string: _.str 54 55
function bs.string:utils/case/lookup/55 with storage bs.string: _
execute if score #c bs.ctx matches 55 run return run function bs.string:utils/pack/55 with storage bs.string: _
data modify storage bs.string: _.56 set string storage bs.string: _.str 55 56
function bs.string:utils/case/lookup/56 with storage bs.string: _
execute if score #c bs.ctx matches 56 run return run function bs.string:utils/pack/56 with storage bs.string: _
data modify storage bs.string: _.57 set string storage bs.string: _.str 56 57
function bs.string:utils/case/lookup/57 with storage bs.string: _
execute if score #c bs.ctx matches 57 run return run function bs.string:utils/pack/57 with storage bs.string: _
data modify storage bs.string: _.58 set string storage bs.string: _.str 57 58
function bs.string:utils/case/lookup/58 with storage bs.string: _
execute if score #c bs.ctx matches 58 run return run function bs.string:utils/pack/58 with storage bs.string: _
data modify storage bs.string: _.59 set string storage bs.string: _.str 58 59
function bs.string:utils/case/lookup/59 with storage bs.string: _
execute if score #c bs.ctx matches 59 run return run function bs.string:utils/pack/59 with storage bs.string: _
data modify storage bs.string: _.60 set string storage bs.string: _.str 59 60
function bs.string:utils/case/lookup/60 with storage bs.string: _
execute if score #c bs.ctx matches 60 run return run function bs.string:utils/pack/60 with storage bs.string: _
data modify storage bs.string: _.61 set string storage bs.string: _.str 60 61
function bs.string:utils/case/lookup/61 with storage bs.string: _
execute if score #c bs.ctx matches 61 run return run function bs.string:utils/pack/61 with storage bs.string: _
data modify storage bs.string: _.62 set string storage bs.string: _.str 61 62
function bs.string:utils/case/lookup/62 with storage bs.string: _
execute if score #c bs.ctx matches 62 run return run function bs.string:utils/pack/62 with storage bs.string: _
data modify storage bs.string: _.63 set string storage bs.string: _.str 62 63
function bs.string:utils/case/lookup/63 with storage bs.string: _
function bs.string:utils/pack/63 with storage bs.string: _
