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

# 1D: Two neighbouring blocks stay close on each side of the origin
data modify storage bs.random:simplex_noise in set value {pos:[-1],size:64,seed:5}
function #bs.random:simplex_noise/1d
execute store result score #f bs.ctx run data get storage bs.random:simplex_noise out 1000
data modify storage bs.random:simplex_noise in set value {pos:[0],size:64,seed:5}
function #bs.random:simplex_noise/1d
execute store result score #s bs.ctx run data get storage bs.random:simplex_noise out 1000
scoreboard players operation #f bs.ctx -= #s bs.ctx
assert score #f bs.ctx matches -60..60

# 2D: Two neighbouring blocks stay close on each side of the origin, on each axis
data modify storage bs.random:simplex_noise in set value {pos:[-1,1000],size:64,seed:5}
function #bs.random:simplex_noise/2d
execute store result score #f bs.ctx run data get storage bs.random:simplex_noise out 1000
data modify storage bs.random:simplex_noise in set value {pos:[0,1000],size:64,seed:5}
function #bs.random:simplex_noise/2d
execute store result score #s bs.ctx run data get storage bs.random:simplex_noise out 1000
scoreboard players operation #f bs.ctx -= #s bs.ctx
assert score #f bs.ctx matches -60..60
data modify storage bs.random:simplex_noise in set value {pos:[1000,-1],size:64,seed:5}
function #bs.random:simplex_noise/2d
execute store result score #f bs.ctx run data get storage bs.random:simplex_noise out 1000
data modify storage bs.random:simplex_noise in set value {pos:[1000,0],size:64,seed:5}
function #bs.random:simplex_noise/2d
execute store result score #s bs.ctx run data get storage bs.random:simplex_noise out 1000
scoreboard players operation #f bs.ctx -= #s bs.ctx
assert score #f bs.ctx matches -60..60

# 3D: Two neighbouring blocks stay close on each side of the origin, on each axis
data modify storage bs.random:simplex_noise in set value {pos:[-1,1000,37],size:256,seed:5}
function #bs.random:simplex_noise/3d
execute store result score #f bs.ctx run data get storage bs.random:simplex_noise out 1000
data modify storage bs.random:simplex_noise in set value {pos:[0,1000,37],size:256,seed:5}
function #bs.random:simplex_noise/3d
execute store result score #s bs.ctx run data get storage bs.random:simplex_noise out 1000
scoreboard players operation #f bs.ctx -= #s bs.ctx
assert score #f bs.ctx matches -60..60
data modify storage bs.random:simplex_noise in set value {pos:[1000,-1,37],size:256,seed:5}
function #bs.random:simplex_noise/3d
execute store result score #f bs.ctx run data get storage bs.random:simplex_noise out 1000
data modify storage bs.random:simplex_noise in set value {pos:[1000,0,37],size:256,seed:5}
function #bs.random:simplex_noise/3d
execute store result score #s bs.ctx run data get storage bs.random:simplex_noise out 1000
scoreboard players operation #f bs.ctx -= #s bs.ctx
assert score #f bs.ctx matches -60..60
data modify storage bs.random:simplex_noise in set value {pos:[1000,37,-1],size:256,seed:5}
function #bs.random:simplex_noise/3d
execute store result score #f bs.ctx run data get storage bs.random:simplex_noise out 1000
data modify storage bs.random:simplex_noise in set value {pos:[1000,37,0],size:256,seed:5}
function #bs.random:simplex_noise/3d
execute store result score #s bs.ctx run data get storage bs.random:simplex_noise out 1000
scoreboard players operation #f bs.ctx -= #s bs.ctx
assert score #f bs.ctx matches -60..60
