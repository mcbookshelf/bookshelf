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

# @cases [ \
  {type:"bezier",points:[[0],[10],[-10],[5],[20],[0],[8]],time:0,x:"-1..1"}, \
  {type:"bezier",points:[[0],[10],[-10],[5],[20],[0],[8]],time:1.25,x:"10671..10673"}, \
  {type:"bezier",points:[[0],[10],[-10],[5],[20],[0],[8]],time:2,x:"7999..8001"}, \
  {type:"bspline",points:[[0],[10],[-10],[5],[20]],time:0,x:"4999..5001"}, \
  {type:"bspline",points:[[0],[10],[-10],[5],[20]],time:1.25,x:"-3790..-3788"}, \
  {type:"bspline",points:[[0],[10],[-10],[5],[20]],time:2,x:"4999..5001"}, \
  {type:"catmull_rom",points:[[0],[10],[-10],[5],[20]],time:0,x:"9999..10001"}, \
  {type:"catmull_rom",points:[[0],[10],[-10],[5],[20]],time:1.25,x:"-8712..-8710"}, \
  {type:"catmull_rom",points:[[0],[10],[-10],[5],[20]],time:2,x:"4999..5001"}, \
  {type:"hermite",points:[[0],[10],[-10],[5],[20],[0]],time:0,x:"-1..1"}, \
  {type:"hermite",points:[[0],[10],[-10],[5],[20],[0]],time:1.25,x:"-2267..-2265"}, \
  {type:"hermite",points:[[0],[10],[-10],[5],[20],[0]],time:2,x:"19999..20001"}, \
  {type:"linear",points:[[0],[10],[-10]],time:0,x:"-1..1"}, \
  {type:"linear",points:[[0],[10],[-10]],time:1.25,x:"4999..5001"}, \
  {type:"linear",points:[[0],[10],[-10]],time:2,x:"-10001..-9999"}, \
  {type:"bezier",points:[[0],[10],[-10],[5],[20],[0],[8],[3],[-4],[6]],time:2.5,x:"1373..1377"}, \
  {type:"bspline",points:[[0],[10],[-10],[5],[20],[0]],time:2.5,x:"11769..11773"}, \
  {type:"catmull_rom",points:[[0],[10],[-10],[5],[20],[0]],time:2.5,x:"14686..14690"}, \
  {type:"hermite",points:[[0],[10],[-10],[5],[20],[0],[8],[3]],time:2.5,x:"12123..12127"}, \
  {type:"linear",points:[[0],[10],[-10],[5]],time:2.5,x:"-2502..-2498"} \
]

$function #bs.spline:evaluate/$(type).in {points:$(points),time:$(time)}
$assert result $(x) run data get storage bs.spline:evaluate out[0] 1000
