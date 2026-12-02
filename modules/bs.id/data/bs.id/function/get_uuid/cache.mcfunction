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

$data modify storage bs.id:get_uuid out set from storage bs.id: uuids."$(uuid)"
execute if data storage bs.id:get_uuid out run return 1
data modify storage bs.id: bytes.b0 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[0]"},right:16777216},right:256}
data modify storage bs.id: bytes.b1 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[0]"},right:65536},right:256}
data modify storage bs.id: bytes.b2 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[0]"},right:256},right:256}
data modify storage bs.id: bytes.b3 set compute default integer {type:"floor_mod",left:{type:"storage",storage:"bs.id:",path:"uuid[0]"},right:256}
data modify storage bs.id: bytes.b4 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[1]"},right:16777216},right:256}
data modify storage bs.id: bytes.b5 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[1]"},right:65536},right:256}
data modify storage bs.id: bytes.b6 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[1]"},right:256},right:256}
data modify storage bs.id: bytes.b7 set compute default integer {type:"floor_mod",left:{type:"storage",storage:"bs.id:",path:"uuid[1]"},right:256}
data modify storage bs.id: bytes.b8 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[2]"},right:16777216},right:256}
data modify storage bs.id: bytes.b9 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[2]"},right:65536},right:256}
data modify storage bs.id: bytes.b10 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[2]"},right:256},right:256}
data modify storage bs.id: bytes.b11 set compute default integer {type:"floor_mod",left:{type:"storage",storage:"bs.id:",path:"uuid[2]"},right:256}
data modify storage bs.id: bytes.b12 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[3]"},right:16777216},right:256}
data modify storage bs.id: bytes.b13 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[3]"},right:65536},right:256}
data modify storage bs.id: bytes.b14 set compute default integer {type:"floor_mod",left:{type:"floor_div",left:{type:"storage",storage:"bs.id:",path:"uuid[3]"},right:256},right:256}
data modify storage bs.id: bytes.b15 set compute default integer {type:"floor_mod",left:{type:"storage",storage:"bs.id:",path:"uuid[3]"},right:256}
function bs.id:get_uuid/hex with storage bs.id: bytes
function bs.id:get_uuid/join with storage bs.id: chars
$data modify storage bs.id: uuids."$(uuid)" set from storage bs.id:get_uuid out
return 1
