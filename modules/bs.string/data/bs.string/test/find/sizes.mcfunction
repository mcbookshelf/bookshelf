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

# A match at every index, for strings of every length up to a chunk of 64 and past it
# @cases [ \
  {src:"plain",len:1}, \
  {src:"plain",len:2}, \
  {src:"plain",len:3}, \
  {src:"plain",len:4}, \
  {src:"plain",len:5}, \
  {src:"plain",len:6}, \
  {src:"plain",len:7}, \
  {src:"plain",len:8}, \
  {src:"plain",len:9}, \
  {src:"plain",len:10}, \
  {src:"plain",len:11}, \
  {src:"plain",len:12}, \
  {src:"plain",len:13}, \
  {src:"plain",len:14}, \
  {src:"plain",len:15}, \
  {src:"plain",len:16}, \
  {src:"plain",len:17}, \
  {src:"plain",len:18}, \
  {src:"plain",len:19}, \
  {src:"plain",len:20}, \
  {src:"plain",len:21}, \
  {src:"plain",len:22}, \
  {src:"plain",len:23}, \
  {src:"plain",len:24}, \
  {src:"plain",len:25}, \
  {src:"plain",len:26}, \
  {src:"plain",len:27}, \
  {src:"plain",len:28}, \
  {src:"plain",len:29}, \
  {src:"plain",len:30}, \
  {src:"plain",len:31}, \
  {src:"plain",len:32}, \
  {src:"plain",len:33}, \
  {src:"plain",len:34}, \
  {src:"plain",len:35}, \
  {src:"plain",len:36}, \
  {src:"plain",len:37}, \
  {src:"plain",len:38}, \
  {src:"plain",len:39}, \
  {src:"plain",len:40}, \
  {src:"plain",len:41}, \
  {src:"plain",len:42}, \
  {src:"plain",len:43}, \
  {src:"plain",len:44}, \
  {src:"plain",len:45}, \
  {src:"plain",len:46}, \
  {src:"plain",len:47}, \
  {src:"plain",len:48}, \
  {src:"plain",len:49}, \
  {src:"plain",len:50}, \
  {src:"plain",len:51}, \
  {src:"plain",len:52}, \
  {src:"plain",len:53}, \
  {src:"plain",len:54}, \
  {src:"plain",len:55}, \
  {src:"plain",len:56}, \
  {src:"plain",len:57}, \
  {src:"plain",len:58}, \
  {src:"plain",len:59}, \
  {src:"plain",len:60}, \
  {src:"plain",len:61}, \
  {src:"plain",len:62}, \
  {src:"plain",len:63}, \
  {src:"plain",len:64}, \
  {src:"plain",len:127}, \
  {src:"quote",len:1}, \
  {src:"quote",len:2}, \
  {src:"quote",len:3}, \
  {src:"quote",len:4}, \
  {src:"quote",len:5}, \
  {src:"quote",len:6}, \
  {src:"quote",len:7}, \
  {src:"quote",len:8}, \
  {src:"quote",len:9}, \
  {src:"quote",len:10}, \
  {src:"quote",len:11}, \
  {src:"quote",len:12}, \
  {src:"quote",len:13}, \
  {src:"quote",len:14}, \
  {src:"quote",len:15}, \
  {src:"quote",len:16}, \
  {src:"quote",len:17}, \
  {src:"quote",len:18}, \
  {src:"quote",len:19}, \
  {src:"quote",len:20}, \
  {src:"quote",len:21}, \
  {src:"quote",len:22}, \
  {src:"quote",len:23}, \
  {src:"quote",len:24}, \
  {src:"quote",len:25}, \
  {src:"quote",len:26}, \
  {src:"quote",len:27}, \
  {src:"quote",len:28}, \
  {src:"quote",len:29}, \
  {src:"quote",len:30}, \
  {src:"quote",len:31}, \
  {src:"quote",len:32}, \
  {src:"quote",len:33}, \
  {src:"quote",len:34}, \
  {src:"quote",len:35}, \
  {src:"quote",len:36}, \
  {src:"quote",len:37}, \
  {src:"quote",len:38}, \
  {src:"quote",len:39}, \
  {src:"quote",len:40}, \
  {src:"quote",len:41}, \
  {src:"quote",len:42}, \
  {src:"quote",len:43}, \
  {src:"quote",len:44}, \
  {src:"quote",len:45}, \
  {src:"quote",len:46}, \
  {src:"quote",len:47}, \
  {src:"quote",len:48}, \
  {src:"quote",len:49}, \
  {src:"quote",len:50}, \
  {src:"quote",len:51}, \
  {src:"quote",len:52}, \
  {src:"quote",len:53}, \
  {src:"quote",len:54}, \
  {src:"quote",len:55}, \
  {src:"quote",len:56}, \
  {src:"quote",len:57}, \
  {src:"quote",len:58}, \
  {src:"quote",len:59}, \
  {src:"quote",len:60}, \
  {src:"quote",len:61}, \
  {src:"quote",len:62}, \
  {src:"quote",len:63}, \
  {src:"quote",len:64}, \
  {src:"quote",len:127} \
]

data modify storage ward.string:find src set value {plain:'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa',quote:'"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""'}
data modify storage ward.string:find substr set value {plain:'a',quote:'"'}
$data modify storage bs.string:find in.str set string storage ward.string:find src.$(src) 0 $(len)
$data modify storage bs.string:find in.substr set from storage ward.string:find substr.$(src)
data modify storage bs.string:find in.count set value -1
assert result 0 run function #bs.string:find
$assert result $(len) run data get storage bs.string:find out
