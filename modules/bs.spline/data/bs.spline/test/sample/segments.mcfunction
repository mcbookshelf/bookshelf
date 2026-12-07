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

function #bs.spline:sample/bezier.in {points:[[64.785],[-71.634],[-23.545],[38.042],[9.349],[-63.984],[73.549]],step:0.5}
assert result 5 run data get storage bs.spline:sample out
assert result -6541..-6537 run data get storage bs.spline:sample out[3][0] 1000
assert result 73547..73551 run data get storage bs.spline:sample out[-1][0] 1000

function #bs.spline:sample/bezier.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889],[9.349,28.978,67.016],[-63.984,-64.11,98.773],[73.549,93.367,-62.082]],step:0.5}
assert result 5 run data get storage bs.spline:sample out
assert result -6541..-6537 run data get storage bs.spline:sample out[3][0] 1000
assert result -12747..-12743 run data get storage bs.spline:sample out[3][1] 1000
assert result 57645..57649 run data get storage bs.spline:sample out[3][2] 1000
assert result 73547..73551 run data get storage bs.spline:sample out[-1][0] 1000
assert result 93365..93369 run data get storage bs.spline:sample out[-1][1] 1000
assert result -62084..-62080 run data get storage bs.spline:sample out[-1][2] 1000

function #bs.spline:sample/bspline.in {points:[[64.785],[-71.634],[-23.545],[38.042],[9.349]],step:0.5}
assert result 5 run data get storage bs.spline:sample out
assert result 5647..5651 run data get storage bs.spline:sample out[3][0] 1000
assert result 22993..22997 run data get storage bs.spline:sample out[-1][0] 1000

function #bs.spline:sample/bspline.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889],[9.349,28.978,67.016]],step:0.5}
assert result 5 run data get storage bs.spline:sample out
assert result 5647..5651 run data get storage bs.spline:sample out[3][0] 1000
assert result -57569..-57565 run data get storage bs.spline:sample out[3][1] 1000
assert result 47932..47936 run data get storage bs.spline:sample out[3][2] 1000
assert result 22993..22997 run data get storage bs.spline:sample out[-1][0] 1000
assert result -60769..-60765 run data get storage bs.spline:sample out[-1][1] 1000
assert result 40278..40282 run data get storage bs.spline:sample out[-1][2] 1000

function #bs.spline:sample/catmull_rom.in {points:[[64.785],[-71.634],[-23.545],[38.042],[9.349]],step:0.5}
assert result 5 run data get storage bs.spline:sample out
assert result 12045..12049 run data get storage bs.spline:sample out[3][0] 1000
assert result 38040..38044 run data get storage bs.spline:sample out[-1][0] 1000

function #bs.spline:sample/catmull_rom.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889],[9.349,28.978,67.016]],step:0.5}
assert result 5 run data get storage bs.spline:sample out
assert result 12045..12049 run data get storage bs.spline:sample out[3][0] 1000
assert result -74900..-74896 run data get storage bs.spline:sample out[3][1] 1000
assert result 50189..50193 run data get storage bs.spline:sample out[3][2] 1000
assert result 38040..38044 run data get storage bs.spline:sample out[-1][0] 1000
assert result -89929..-89925 run data get storage bs.spline:sample out[-1][1] 1000
assert result 25887..25891 run data get storage bs.spline:sample out[-1][2] 1000

function #bs.spline:sample/hermite.in {points:[[64.785],[-71.634],[-23.545],[38.042],[9.349],[-63.984]],step:0.5}
assert result 5 run data get storage bs.spline:sample out
assert result 9765..9769 run data get storage bs.spline:sample out[3][0] 1000
assert result 9347..9351 run data get storage bs.spline:sample out[-1][0] 1000

function #bs.spline:sample/hermite.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889],[9.349,28.978,67.016],[-63.984,-64.11,98.773]],step:0.5}
assert result 5 run data get storage bs.spline:sample out
assert result 9765..9769 run data get storage bs.spline:sample out[3][0] 1000
assert result 2180..2184 run data get storage bs.spline:sample out[3][1] 1000
assert result 59438..59442 run data get storage bs.spline:sample out[3][2] 1000
assert result 9347..9351 run data get storage bs.spline:sample out[-1][0] 1000
assert result 28976..28980 run data get storage bs.spline:sample out[-1][1] 1000
assert result 67014..67018 run data get storage bs.spline:sample out[-1][2] 1000

function #bs.spline:sample/linear.in {points:[[64.785],[-71.634],[-23.545]],step:0.5}
assert result 5 run data get storage bs.spline:sample out
assert result -47592..-47588 run data get storage bs.spline:sample out[3][0] 1000
assert result -23547..-23543 run data get storage bs.spline:sample out[-1][0] 1000

function #bs.spline:sample/linear.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108]],step:0.5}
assert result 5 run data get storage bs.spline:sample out
assert result -47592..-47588 run data get storage bs.spline:sample out[3][0] 1000
assert result 10659..10663 run data get storage bs.spline:sample out[3][1] 1000
assert result 37006..37010 run data get storage bs.spline:sample out[3][2] 1000
assert result -23547..-23543 run data get storage bs.spline:sample out[-1][0] 1000
assert result -33875..-33871 run data get storage bs.spline:sample out[-1][1] 1000
assert result 71106..71110 run data get storage bs.spline:sample out[-1][2] 1000
