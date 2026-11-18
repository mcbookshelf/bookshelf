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

function #bs.spline:sample/bezier.in {points:[[64.785],[-71.634],[-23.545],[38.042]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -22841..-22837 run data get storage bs.spline:sample out[1][0] 1000
function #bs.spline:sample/bezier.in {points:[[64.785,4.705],[-71.634,55.195],[-23.545,-33.873],[38.042,-89.927]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -22841..-22837 run data get storage bs.spline:sample out[1][0] 1000
assert result -2659..-2655 run data get storage bs.spline:sample out[1][1] 1000
function #bs.spline:sample/bezier.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -22841..-22837 run data get storage bs.spline:sample out[1][0] 1000
assert result -2659..-2655 run data get storage bs.spline:sample out[1][1] 1000
assert result 37313..37317 run data get storage bs.spline:sample out[1][2] 1000
function #bs.spline:sample/bspline.in {points:[[64.785],[-71.634],[-23.545],[38.042]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -43466..-43462 run data get storage bs.spline:sample out[1][0] 1000
function #bs.spline:sample/bspline.in {points:[[64.785,4.705],[-71.634,55.195],[-23.545,-33.873],[38.042,-89.927]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -43466..-43462 run data get storage bs.spline:sample out[1][0] 1000
assert result 8439..8443 run data get storage bs.spline:sample out[1][1] 1000
function #bs.spline:sample/bspline.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -43466..-43462 run data get storage bs.spline:sample out[1][0] 1000
assert result 8439..8443 run data get storage bs.spline:sample out[1][1] 1000
assert result 37057..37061 run data get storage bs.spline:sample out[1][2] 1000
function #bs.spline:sample/catmull_rom.in {points:[[64.785],[-71.634],[-23.545],[38.042]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -59967..-59963 run data get storage bs.spline:sample out[1][0] 1000
function #bs.spline:sample/catmull_rom.in {points:[[64.785,4.705],[-71.634,55.195],[-23.545,-33.873],[38.042,-89.927]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -59967..-59963 run data get storage bs.spline:sample out[1][0] 1000
assert result 17318..17322 run data get storage bs.spline:sample out[1][1] 1000
function #bs.spline:sample/catmull_rom.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -59967..-59963 run data get storage bs.spline:sample out[1][0] 1000
assert result 17318..17322 run data get storage bs.spline:sample out[1][1] 1000
assert result 36852..36856 run data get storage bs.spline:sample out[1][2] 1000
function #bs.spline:sample/hermite.in {points:[[64.785],[-71.634],[-23.545],[38.042]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -4133..-4129 run data get storage bs.spline:sample out[1][0] 1000
function #bs.spline:sample/hermite.in {points:[[64.785,4.705],[-71.634,55.195],[-23.545,-33.873],[38.042,-89.927]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -4133..-4129 run data get storage bs.spline:sample out[1][0] 1000
assert result -1268..-1264 run data get storage bs.spline:sample out[1][1] 1000
function #bs.spline:sample/hermite.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -4133..-4129 run data get storage bs.spline:sample out[1][0] 1000
assert result -1268..-1264 run data get storage bs.spline:sample out[1][1] 1000
assert result 60538..60542 run data get storage bs.spline:sample out[1][2] 1000
function #bs.spline:sample/linear.in {points:[[64.785],[-71.634]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -3426..-3422 run data get storage bs.spline:sample out[1][0] 1000
function #bs.spline:sample/linear.in {points:[[64.785,4.705],[-71.634,55.195]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -3426..-3422 run data get storage bs.spline:sample out[1][0] 1000
assert result 29948..29952 run data get storage bs.spline:sample out[1][1] 1000
function #bs.spline:sample/linear.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907]],step:0.5}
assert result 3 run data get storage bs.spline:sample out
assert result -3426..-3422 run data get storage bs.spline:sample out[1][0] 1000
assert result 29948..29952 run data get storage bs.spline:sample out[1][1] 1000
assert result 26745..26749 run data get storage bs.spline:sample out[1][2] 1000
