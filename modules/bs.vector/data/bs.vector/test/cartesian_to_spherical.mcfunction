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
  {vector:[0.577,0.577,0.577],h:"-45001..-44999",v:"-35266..-35264",r:"999..1000"}, \
  {vector:[-1,-1,-1],h:"134999..135001",v:"35263..35265",r:"1731..1733"}, \
  {vector:[0,0,1],h:0,v:0,r:1000}, \
  {vector:[0,0,-1],h:"179999..180000",v:0,r:1000}, \
  {vector:[1,0,0],h:"-90001..-89999",v:0,r:1000}, \
  {vector:[0,5,0],h:0,v:"-90001..-89999",r:5000}, \
  {vector:[0,0,0],h:0,v:0,r:0} \
]

$data modify storage bs.vector:cartesian_to_spherical in set value {vector:$(vector)}
$assert result $(h) run compute default float bs.vector:cartesian_to_spherical/h 1000
$assert result $(v) run compute default float bs.vector:cartesian_to_spherical/v 1000
$assert result $(r) run compute default float bs.vector:cartesian_to_spherical/r 1000
