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

# Strings of every length up to a chunk of 64 and past it, joined back with concat
# @cases [ \
  {src:"letters",len:0}, \
  {src:"letters",len:1}, \
  {src:"letters",len:2}, \
  {src:"letters",len:3}, \
  {src:"letters",len:4}, \
  {src:"letters",len:5}, \
  {src:"letters",len:6}, \
  {src:"letters",len:7}, \
  {src:"letters",len:8}, \
  {src:"letters",len:9}, \
  {src:"letters",len:10}, \
  {src:"letters",len:11}, \
  {src:"letters",len:12}, \
  {src:"letters",len:13}, \
  {src:"letters",len:14}, \
  {src:"letters",len:15}, \
  {src:"letters",len:16}, \
  {src:"letters",len:17}, \
  {src:"letters",len:18}, \
  {src:"letters",len:19}, \
  {src:"letters",len:20}, \
  {src:"letters",len:21}, \
  {src:"letters",len:22}, \
  {src:"letters",len:23}, \
  {src:"letters",len:24}, \
  {src:"letters",len:25}, \
  {src:"letters",len:26}, \
  {src:"letters",len:27}, \
  {src:"letters",len:28}, \
  {src:"letters",len:29}, \
  {src:"letters",len:30}, \
  {src:"letters",len:31}, \
  {src:"letters",len:32}, \
  {src:"letters",len:33}, \
  {src:"letters",len:34}, \
  {src:"letters",len:35}, \
  {src:"letters",len:36}, \
  {src:"letters",len:37}, \
  {src:"letters",len:38}, \
  {src:"letters",len:39}, \
  {src:"letters",len:40}, \
  {src:"letters",len:41}, \
  {src:"letters",len:42}, \
  {src:"letters",len:43}, \
  {src:"letters",len:44}, \
  {src:"letters",len:45}, \
  {src:"letters",len:46}, \
  {src:"letters",len:47}, \
  {src:"letters",len:48}, \
  {src:"letters",len:49}, \
  {src:"letters",len:50}, \
  {src:"letters",len:51}, \
  {src:"letters",len:52}, \
  {src:"letters",len:53}, \
  {src:"letters",len:54}, \
  {src:"letters",len:55}, \
  {src:"letters",len:56}, \
  {src:"letters",len:57}, \
  {src:"letters",len:58}, \
  {src:"letters",len:59}, \
  {src:"letters",len:60}, \
  {src:"letters",len:61}, \
  {src:"letters",len:62}, \
  {src:"letters",len:63}, \
  {src:"letters",len:64}, \
  {src:"letters",len:127}, \
  {src:"mixed",len:0}, \
  {src:"mixed",len:1}, \
  {src:"mixed",len:2}, \
  {src:"mixed",len:3}, \
  {src:"mixed",len:4}, \
  {src:"mixed",len:5}, \
  {src:"mixed",len:6}, \
  {src:"mixed",len:7}, \
  {src:"mixed",len:8}, \
  {src:"mixed",len:9}, \
  {src:"mixed",len:10}, \
  {src:"mixed",len:11}, \
  {src:"mixed",len:12}, \
  {src:"mixed",len:13}, \
  {src:"mixed",len:14}, \
  {src:"mixed",len:15}, \
  {src:"mixed",len:16}, \
  {src:"mixed",len:17}, \
  {src:"mixed",len:18}, \
  {src:"mixed",len:19}, \
  {src:"mixed",len:20}, \
  {src:"mixed",len:21}, \
  {src:"mixed",len:22}, \
  {src:"mixed",len:23}, \
  {src:"mixed",len:24}, \
  {src:"mixed",len:25}, \
  {src:"mixed",len:26}, \
  {src:"mixed",len:27}, \
  {src:"mixed",len:28}, \
  {src:"mixed",len:29}, \
  {src:"mixed",len:30}, \
  {src:"mixed",len:31}, \
  {src:"mixed",len:32}, \
  {src:"mixed",len:33}, \
  {src:"mixed",len:34}, \
  {src:"mixed",len:35}, \
  {src:"mixed",len:36}, \
  {src:"mixed",len:37}, \
  {src:"mixed",len:38}, \
  {src:"mixed",len:39}, \
  {src:"mixed",len:40}, \
  {src:"mixed",len:41}, \
  {src:"mixed",len:42}, \
  {src:"mixed",len:43}, \
  {src:"mixed",len:44}, \
  {src:"mixed",len:45}, \
  {src:"mixed",len:46}, \
  {src:"mixed",len:47}, \
  {src:"mixed",len:48}, \
  {src:"mixed",len:49}, \
  {src:"mixed",len:50}, \
  {src:"mixed",len:51}, \
  {src:"mixed",len:52}, \
  {src:"mixed",len:53}, \
  {src:"mixed",len:54}, \
  {src:"mixed",len:55}, \
  {src:"mixed",len:56}, \
  {src:"mixed",len:57}, \
  {src:"mixed",len:58}, \
  {src:"mixed",len:59}, \
  {src:"mixed",len:60}, \
  {src:"mixed",len:61}, \
  {src:"mixed",len:62}, \
  {src:"mixed",len:63}, \
  {src:"mixed",len:64}, \
  {src:"mixed",len:127} \
]

data modify storage ward.string:to_list src set value {letters:'abcdefghijklmnopqrstuvwxyz0123456789abcdefghijklmnopqrstuvwxyz0123456789abcdefghijklmnopqrstuvwxyz0123456789abcdefghijklmnopqrs',mixed:'\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\'a"b\\c\''}
$data modify storage bs.string:to_list in.str set string storage ward.string:to_list src.$(src) 0 $(len)
assert run function #bs.string:to_list
$assert result $(len) run data get storage bs.string:to_list out
data modify storage bs.string:concat in.list set from storage bs.string:to_list out
assert run function #bs.string:concat
$data modify storage ward.string:to_list out set string storage ward.string:to_list src.$(src) 0 $(len)
assert not run data modify storage ward.string:to_list out set from storage bs.string:concat out
