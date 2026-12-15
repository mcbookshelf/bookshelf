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

data modify storage bs.string:to_list out append string storage bs.string: _.str 0 1
data modify storage bs.string:to_list out append string storage bs.string: _.str 1 2
data modify storage bs.string:to_list out append string storage bs.string: _.str 2 3
data modify storage bs.string:to_list out append string storage bs.string: _.str 3 4
data modify storage bs.string:to_list out append string storage bs.string: _.str 4 5
data modify storage bs.string:to_list out append string storage bs.string: _.str 5 6
data modify storage bs.string:to_list out append string storage bs.string: _.str 6 7
data modify storage bs.string:to_list out append string storage bs.string: _.str 7 8
data modify storage bs.string:to_list out append string storage bs.string: _.str 8 9
data modify storage bs.string:to_list out append string storage bs.string: _.str 9 10
data modify storage bs.string:to_list out append string storage bs.string: _.str 10 11
data modify storage bs.string:to_list out append string storage bs.string: _.str 11 12
data modify storage bs.string:to_list out append string storage bs.string: _.str 12 13
data modify storage bs.string:to_list out append string storage bs.string: _.str 13 14
data modify storage bs.string:to_list out append string storage bs.string: _.str 14 15
data modify storage bs.string:to_list out append string storage bs.string: _.str 15 16
data modify storage bs.string:to_list out append string storage bs.string: _.str 16 17
data modify storage bs.string:to_list out append string storage bs.string: _.str 17 18
data modify storage bs.string:to_list out append string storage bs.string: _.str 18 19
data modify storage bs.string:to_list out append string storage bs.string: _.str 19 20
data modify storage bs.string:to_list out append string storage bs.string: _.str 20 21
data modify storage bs.string:to_list out append string storage bs.string: _.str 21 22
data modify storage bs.string:to_list out append string storage bs.string: _.str 22 23
data modify storage bs.string:to_list out append string storage bs.string: _.str 23 24
data modify storage bs.string:to_list out append string storage bs.string: _.str 24 25
data modify storage bs.string:to_list out append string storage bs.string: _.str 25 26
data modify storage bs.string:to_list out append string storage bs.string: _.str 26 27
data modify storage bs.string:to_list out append string storage bs.string: _.str 27 28
data modify storage bs.string:to_list out append string storage bs.string: _.str 28 29
data modify storage bs.string:to_list out append string storage bs.string: _.str 29 30
data modify storage bs.string:to_list out append string storage bs.string: _.str 30 31
data modify storage bs.string:to_list out append string storage bs.string: _.str 31 32
data modify storage bs.string:to_list out append string storage bs.string: _.str 32 33
data modify storage bs.string:to_list out append string storage bs.string: _.str 33 34
data modify storage bs.string:to_list out append string storage bs.string: _.str 34 35
data modify storage bs.string:to_list out append string storage bs.string: _.str 35 36
data modify storage bs.string:to_list out append string storage bs.string: _.str 36 37
data modify storage bs.string:to_list out append string storage bs.string: _.str 37 38
data modify storage bs.string:to_list out append string storage bs.string: _.str 38 39
data modify storage bs.string:to_list out append string storage bs.string: _.str 39 40
data modify storage bs.string:to_list out append string storage bs.string: _.str 40 41
data modify storage bs.string:to_list out append string storage bs.string: _.str 41 42
data modify storage bs.string:to_list out append string storage bs.string: _.str 42 43
data modify storage bs.string:to_list out append string storage bs.string: _.str 43 44
data modify storage bs.string:to_list out append string storage bs.string: _.str 44 45
data modify storage bs.string:to_list out append string storage bs.string: _.str 45 46
data modify storage bs.string:to_list out append string storage bs.string: _.str 46 47
data modify storage bs.string:to_list out append string storage bs.string: _.str 47 48
data modify storage bs.string:to_list out append string storage bs.string: _.str 48 49
data modify storage bs.string:to_list out append string storage bs.string: _.str 49 50
data modify storage bs.string:to_list out append string storage bs.string: _.str 50 51
data modify storage bs.string:to_list out append string storage bs.string: _.str 51 52
data modify storage bs.string:to_list out append string storage bs.string: _.str 52 53
data modify storage bs.string:to_list out append string storage bs.string: _.str 53 54
data modify storage bs.string:to_list out append string storage bs.string: _.str 54 55
data modify storage bs.string:to_list out append string storage bs.string: _.str 55 56
data modify storage bs.string:to_list out append string storage bs.string: _.str 56 57
data modify storage bs.string:to_list out append string storage bs.string: _.str 57 58
data modify storage bs.string:to_list out append string storage bs.string: _.str 58 59
data modify storage bs.string:to_list out append string storage bs.string: _.str 59 60
data modify storage bs.string:to_list out append string storage bs.string: _.str 60 61
data modify storage bs.string:to_list out append string storage bs.string: _.str 61 62
data modify storage bs.string:to_list out append string storage bs.string: _.str 62 63
data modify storage bs.string:to_list out append string storage bs.string: _.str 63 64
data modify storage bs.string: _.str set string storage bs.string: _.str 64
scoreboard players remove #c bs.ctx 64
execute if score #c bs.ctx matches 64.. run function bs.string:to_list/chunk
