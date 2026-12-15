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

# Strings of every length up to a chunk of 64 and past it, with and without characters to escape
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
  {src:"quotes",len:0}, \
  {src:"quotes",len:1}, \
  {src:"quotes",len:2}, \
  {src:"quotes",len:3}, \
  {src:"quotes",len:4}, \
  {src:"quotes",len:5}, \
  {src:"quotes",len:6}, \
  {src:"quotes",len:7}, \
  {src:"quotes",len:8}, \
  {src:"quotes",len:9}, \
  {src:"quotes",len:10}, \
  {src:"quotes",len:11}, \
  {src:"quotes",len:12}, \
  {src:"quotes",len:13}, \
  {src:"quotes",len:14}, \
  {src:"quotes",len:15}, \
  {src:"quotes",len:16}, \
  {src:"quotes",len:17}, \
  {src:"quotes",len:18}, \
  {src:"quotes",len:19}, \
  {src:"quotes",len:20}, \
  {src:"quotes",len:21}, \
  {src:"quotes",len:22}, \
  {src:"quotes",len:23}, \
  {src:"quotes",len:24}, \
  {src:"quotes",len:25}, \
  {src:"quotes",len:26}, \
  {src:"quotes",len:27}, \
  {src:"quotes",len:28}, \
  {src:"quotes",len:29}, \
  {src:"quotes",len:30}, \
  {src:"quotes",len:31}, \
  {src:"quotes",len:32}, \
  {src:"quotes",len:33}, \
  {src:"quotes",len:34}, \
  {src:"quotes",len:35}, \
  {src:"quotes",len:36}, \
  {src:"quotes",len:37}, \
  {src:"quotes",len:38}, \
  {src:"quotes",len:39}, \
  {src:"quotes",len:40}, \
  {src:"quotes",len:41}, \
  {src:"quotes",len:42}, \
  {src:"quotes",len:43}, \
  {src:"quotes",len:44}, \
  {src:"quotes",len:45}, \
  {src:"quotes",len:46}, \
  {src:"quotes",len:47}, \
  {src:"quotes",len:48}, \
  {src:"quotes",len:49}, \
  {src:"quotes",len:50}, \
  {src:"quotes",len:51}, \
  {src:"quotes",len:52}, \
  {src:"quotes",len:53}, \
  {src:"quotes",len:54}, \
  {src:"quotes",len:55}, \
  {src:"quotes",len:56}, \
  {src:"quotes",len:57}, \
  {src:"quotes",len:58}, \
  {src:"quotes",len:59}, \
  {src:"quotes",len:60}, \
  {src:"quotes",len:61}, \
  {src:"quotes",len:62}, \
  {src:"quotes",len:63}, \
  {src:"quotes",len:64}, \
  {src:"quotes",len:127}, \
  {src:"slashes",len:0}, \
  {src:"slashes",len:1}, \
  {src:"slashes",len:2}, \
  {src:"slashes",len:3}, \
  {src:"slashes",len:4}, \
  {src:"slashes",len:5}, \
  {src:"slashes",len:6}, \
  {src:"slashes",len:7}, \
  {src:"slashes",len:8}, \
  {src:"slashes",len:9}, \
  {src:"slashes",len:10}, \
  {src:"slashes",len:11}, \
  {src:"slashes",len:12}, \
  {src:"slashes",len:13}, \
  {src:"slashes",len:14}, \
  {src:"slashes",len:15}, \
  {src:"slashes",len:16}, \
  {src:"slashes",len:17}, \
  {src:"slashes",len:18}, \
  {src:"slashes",len:19}, \
  {src:"slashes",len:20}, \
  {src:"slashes",len:21}, \
  {src:"slashes",len:22}, \
  {src:"slashes",len:23}, \
  {src:"slashes",len:24}, \
  {src:"slashes",len:25}, \
  {src:"slashes",len:26}, \
  {src:"slashes",len:27}, \
  {src:"slashes",len:28}, \
  {src:"slashes",len:29}, \
  {src:"slashes",len:30}, \
  {src:"slashes",len:31}, \
  {src:"slashes",len:32}, \
  {src:"slashes",len:33}, \
  {src:"slashes",len:34}, \
  {src:"slashes",len:35}, \
  {src:"slashes",len:36}, \
  {src:"slashes",len:37}, \
  {src:"slashes",len:38}, \
  {src:"slashes",len:39}, \
  {src:"slashes",len:40}, \
  {src:"slashes",len:41}, \
  {src:"slashes",len:42}, \
  {src:"slashes",len:43}, \
  {src:"slashes",len:44}, \
  {src:"slashes",len:45}, \
  {src:"slashes",len:46}, \
  {src:"slashes",len:47}, \
  {src:"slashes",len:48}, \
  {src:"slashes",len:49}, \
  {src:"slashes",len:50}, \
  {src:"slashes",len:51}, \
  {src:"slashes",len:52}, \
  {src:"slashes",len:53}, \
  {src:"slashes",len:54}, \
  {src:"slashes",len:55}, \
  {src:"slashes",len:56}, \
  {src:"slashes",len:57}, \
  {src:"slashes",len:58}, \
  {src:"slashes",len:59}, \
  {src:"slashes",len:60}, \
  {src:"slashes",len:61}, \
  {src:"slashes",len:62}, \
  {src:"slashes",len:63}, \
  {src:"slashes",len:64}, \
  {src:"slashes",len:127} \
]

data modify storage ward.string:upper src set value {letters:'abcdefghijklmnopqrstuvwxyz0123456789abcdefghijklmnopqrstuvwxyz0123456789abcdefghijklmnopqrstuvwxyz0123456789abcdefghijklmnopqrs',quotes:'"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"',slashes:'\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\'}
data modify storage ward.string:upper expect set value {letters:'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789ABCDEFGHIJKLMNOPQRS',quotes:'"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"',slashes:'\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\"\\'}
$data modify storage bs.string:upper in.str set string storage ward.string:upper src.$(src) 0 $(len)
assert run function #bs.string:upper
$data modify storage ward.string:upper out set string storage ward.string:upper expect.$(src) 0 $(len)
assert not run data modify storage ward.string:upper out set from storage bs.string:upper out
