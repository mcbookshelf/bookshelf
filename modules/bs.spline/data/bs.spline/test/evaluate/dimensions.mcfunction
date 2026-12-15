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

function #bs.spline:evaluate/bezier.in {points:[[64.785],[-71.634],[-23.545],[38.042]],time:0.313}
assert result 1 run data get storage bs.spline:evaluate out
assert result -14330..-14326 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/bezier.in {points:[[64.785,4.705],[-71.634,55.195],[-23.545,-33.873],[38.042,-89.927]],time:0.313}
assert result 2 run data get storage bs.spline:evaluate out
assert result -14330..-14326 run data get storage bs.spline:evaluate out[0] 1000
assert result 16388..16392 run data get storage bs.spline:evaluate out[1] 1000
function #bs.spline:evaluate/bezier.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889]],time:0.313}
assert result 3 run data get storage bs.spline:evaluate out
assert result -14330..-14326 run data get storage bs.spline:evaluate out[0] 1000
assert result 16388..16392 run data get storage bs.spline:evaluate out[1] 1000
assert result 32840..32844 run data get storage bs.spline:evaluate out[2] 1000
function #bs.spline:evaluate/bspline.in {points:[[64.785],[-71.634],[-23.545],[38.042]],time:0.313}
assert result 1 run data get storage bs.spline:evaluate out
assert result -46544..-46540 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/bspline.in {points:[[64.785,4.705],[-71.634,55.195],[-23.545,-33.873],[38.042,-89.927]],time:0.313}
assert result 2 run data get storage bs.spline:evaluate out
assert result -46544..-46540 run data get storage bs.spline:evaluate out[0] 1000
assert result 19942..19946 run data get storage bs.spline:evaluate out[1] 1000
function #bs.spline:evaluate/bspline.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889]],time:0.313}
assert result 3 run data get storage bs.spline:evaluate out
assert result -46544..-46540 run data get storage bs.spline:evaluate out[0] 1000
assert result 19942..19946 run data get storage bs.spline:evaluate out[1] 1000
assert result 29935..29939 run data get storage bs.spline:evaluate out[2] 1000
function #bs.spline:evaluate/catmull_rom.in {points:[[64.785],[-71.634],[-23.545],[38.042]],time:0.313}
assert result 1 run data get storage bs.spline:evaluate out
assert result -70667..-70663 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/catmull_rom.in {points:[[64.785,4.705],[-71.634,55.195],[-23.545,-33.873],[38.042,-89.927]],time:0.313}
assert result 2 run data get storage bs.spline:evaluate out
assert result -70667..-70663 run data get storage bs.spline:evaluate out[0] 1000
assert result 36512..36516 run data get storage bs.spline:evaluate out[1] 1000
function #bs.spline:evaluate/catmull_rom.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889]],time:0.313}
assert result 3 run data get storage bs.spline:evaluate out
assert result -70667..-70663 run data get storage bs.spline:evaluate out[0] 1000
assert result 36512..36516 run data get storage bs.spline:evaluate out[1] 1000
assert result 19509..19513 run data get storage bs.spline:evaluate out[2] 1000
function #bs.spline:evaluate/hermite.in {points:[[64.785],[-71.634],[-23.545],[38.042]],time:0.313}
assert result 1 run data get storage bs.spline:evaluate out
assert result 19942..19946 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/hermite.in {points:[[64.785,4.705],[-71.634,55.195],[-23.545,-33.873],[38.042,-89.927]],time:0.313}
assert result 2 run data get storage bs.spline:evaluate out
assert result 19942..19946 run data get storage bs.spline:evaluate out[0] 1000
assert result 6962..6966 run data get storage bs.spline:evaluate out[1] 1000
function #bs.spline:evaluate/hermite.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907],[-23.545,-33.873,71.108],[38.042,-89.927,25.889]],time:0.313}
assert result 3 run data get storage bs.spline:evaluate out
assert result 19942..19946 run data get storage bs.spline:evaluate out[0] 1000
assert result 6962..6966 run data get storage bs.spline:evaluate out[1] 1000
assert result 51358..51362 run data get storage bs.spline:evaluate out[2] 1000
function #bs.spline:evaluate/linear.in {points:[[64.785],[-71.634]],time:0.313}
assert result 1 run data get storage bs.spline:evaluate out
assert result 22084..22088 run data get storage bs.spline:evaluate out[0] 1000
function #bs.spline:evaluate/linear.in {points:[[64.785,4.705],[-71.634,55.195]],time:0.313}
assert result 2 run data get storage bs.spline:evaluate out
assert result 22084..22088 run data get storage bs.spline:evaluate out[0] 1000
assert result 20506..20510 run data get storage bs.spline:evaluate out[1] 1000
function #bs.spline:evaluate/linear.in {points:[[64.785,4.705,50.587],[-71.634,55.195,2.907]],time:0.313}
assert result 3 run data get storage bs.spline:evaluate out
assert result 22084..22088 run data get storage bs.spline:evaluate out[0] 1000
assert result 20506..20510 run data get storage bs.spline:evaluate out[1] 1000
assert result 35661..35665 run data get storage bs.spline:evaluate out[2] 1000

function #bs.spline:evaluate/linear.in {points:[[30000.5,64,-30000.5],[30001.5,64,-30001.5]],time:0.5}
assert data storage bs.spline:evaluate {out:[30001.0f,64.0f,-30001.0f]}
