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

execute unless data storage bs.sidebar: entry.refresh[0] run return run data remove storage bs.sidebar: entry
data modify storage bs.sidebar: entry.objective set from storage bs.sidebar:attach in.objective
data modify storage bs.sidebar: entry.sides set from storage bs.sidebar: sides
execute store result storage bs.sidebar: entry.n int 1 run data get storage bs.sidebar: entry.refresh

data modify storage bs.sidebar: entry.t0 set from storage bs.sidebar: entry.refresh[0].t
data modify storage bs.sidebar: entry.f0 set from storage bs.sidebar: entry.refresh[0].f
data modify storage bs.sidebar: entry.i0 set from storage bs.sidebar: entry.refresh[0].i
execute unless data storage bs.sidebar: entry.refresh[1] run return 1
data modify storage bs.sidebar: entry.t1 set from storage bs.sidebar: entry.refresh[1].t
data modify storage bs.sidebar: entry.f1 set from storage bs.sidebar: entry.refresh[1].f
data modify storage bs.sidebar: entry.i1 set from storage bs.sidebar: entry.refresh[1].i
execute unless data storage bs.sidebar: entry.refresh[2] run return 1
data modify storage bs.sidebar: entry.t2 set from storage bs.sidebar: entry.refresh[2].t
data modify storage bs.sidebar: entry.f2 set from storage bs.sidebar: entry.refresh[2].f
data modify storage bs.sidebar: entry.i2 set from storage bs.sidebar: entry.refresh[2].i
execute unless data storage bs.sidebar: entry.refresh[3] run return 1
data modify storage bs.sidebar: entry.t3 set from storage bs.sidebar: entry.refresh[3].t
data modify storage bs.sidebar: entry.f3 set from storage bs.sidebar: entry.refresh[3].f
data modify storage bs.sidebar: entry.i3 set from storage bs.sidebar: entry.refresh[3].i
execute unless data storage bs.sidebar: entry.refresh[4] run return 1
data modify storage bs.sidebar: entry.t4 set from storage bs.sidebar: entry.refresh[4].t
data modify storage bs.sidebar: entry.f4 set from storage bs.sidebar: entry.refresh[4].f
data modify storage bs.sidebar: entry.i4 set from storage bs.sidebar: entry.refresh[4].i
execute unless data storage bs.sidebar: entry.refresh[5] run return 1
data modify storage bs.sidebar: entry.t5 set from storage bs.sidebar: entry.refresh[5].t
data modify storage bs.sidebar: entry.f5 set from storage bs.sidebar: entry.refresh[5].f
data modify storage bs.sidebar: entry.i5 set from storage bs.sidebar: entry.refresh[5].i
execute unless data storage bs.sidebar: entry.refresh[6] run return 1
data modify storage bs.sidebar: entry.t6 set from storage bs.sidebar: entry.refresh[6].t
data modify storage bs.sidebar: entry.f6 set from storage bs.sidebar: entry.refresh[6].f
data modify storage bs.sidebar: entry.i6 set from storage bs.sidebar: entry.refresh[6].i
execute unless data storage bs.sidebar: entry.refresh[7] run return 1
data modify storage bs.sidebar: entry.t7 set from storage bs.sidebar: entry.refresh[7].t
data modify storage bs.sidebar: entry.f7 set from storage bs.sidebar: entry.refresh[7].f
data modify storage bs.sidebar: entry.i7 set from storage bs.sidebar: entry.refresh[7].i
execute unless data storage bs.sidebar: entry.refresh[8] run return 1
data modify storage bs.sidebar: entry.t8 set from storage bs.sidebar: entry.refresh[8].t
data modify storage bs.sidebar: entry.f8 set from storage bs.sidebar: entry.refresh[8].f
data modify storage bs.sidebar: entry.i8 set from storage bs.sidebar: entry.refresh[8].i
execute unless data storage bs.sidebar: entry.refresh[9] run return 1
data modify storage bs.sidebar: entry.t9 set from storage bs.sidebar: entry.refresh[9].t
data modify storage bs.sidebar: entry.f9 set from storage bs.sidebar: entry.refresh[9].f
data modify storage bs.sidebar: entry.i9 set from storage bs.sidebar: entry.refresh[9].i
execute unless data storage bs.sidebar: entry.refresh[10] run return 1
data modify storage bs.sidebar: entry.t10 set from storage bs.sidebar: entry.refresh[10].t
data modify storage bs.sidebar: entry.f10 set from storage bs.sidebar: entry.refresh[10].f
data modify storage bs.sidebar: entry.i10 set from storage bs.sidebar: entry.refresh[10].i
execute unless data storage bs.sidebar: entry.refresh[11] run return 1
data modify storage bs.sidebar: entry.t11 set from storage bs.sidebar: entry.refresh[11].t
data modify storage bs.sidebar: entry.f11 set from storage bs.sidebar: entry.refresh[11].f
data modify storage bs.sidebar: entry.i11 set from storage bs.sidebar: entry.refresh[11].i
execute unless data storage bs.sidebar: entry.refresh[12] run return 1
data modify storage bs.sidebar: entry.t12 set from storage bs.sidebar: entry.refresh[12].t
data modify storage bs.sidebar: entry.f12 set from storage bs.sidebar: entry.refresh[12].f
data modify storage bs.sidebar: entry.i12 set from storage bs.sidebar: entry.refresh[12].i
execute unless data storage bs.sidebar: entry.refresh[13] run return 1
data modify storage bs.sidebar: entry.t13 set from storage bs.sidebar: entry.refresh[13].t
data modify storage bs.sidebar: entry.f13 set from storage bs.sidebar: entry.refresh[13].f
data modify storage bs.sidebar: entry.i13 set from storage bs.sidebar: entry.refresh[13].i
execute unless data storage bs.sidebar: entry.refresh[14] run return 1
data modify storage bs.sidebar: entry.t14 set from storage bs.sidebar: entry.refresh[14].t
data modify storage bs.sidebar: entry.f14 set from storage bs.sidebar: entry.refresh[14].f
data modify storage bs.sidebar: entry.i14 set from storage bs.sidebar: entry.refresh[14].i
execute unless data storage bs.sidebar: entry.refresh[15] run return 1
data modify storage bs.sidebar: entry.t15 set from storage bs.sidebar: entry.refresh[15].t
data modify storage bs.sidebar: entry.f15 set from storage bs.sidebar: entry.refresh[15].f
data modify storage bs.sidebar: entry.i15 set from storage bs.sidebar: entry.refresh[15].i
execute unless data storage bs.sidebar: entry.refresh[16] run return 1
data modify storage bs.sidebar: entry.t16 set from storage bs.sidebar: entry.refresh[16].t
data modify storage bs.sidebar: entry.f16 set from storage bs.sidebar: entry.refresh[16].f
data modify storage bs.sidebar: entry.i16 set from storage bs.sidebar: entry.refresh[16].i
execute unless data storage bs.sidebar: entry.refresh[17] run return 1
data modify storage bs.sidebar: entry.t17 set from storage bs.sidebar: entry.refresh[17].t
data modify storage bs.sidebar: entry.f17 set from storage bs.sidebar: entry.refresh[17].f
data modify storage bs.sidebar: entry.i17 set from storage bs.sidebar: entry.refresh[17].i
execute unless data storage bs.sidebar: entry.refresh[18] run return 1
data modify storage bs.sidebar: entry.t18 set from storage bs.sidebar: entry.refresh[18].t
data modify storage bs.sidebar: entry.f18 set from storage bs.sidebar: entry.refresh[18].f
data modify storage bs.sidebar: entry.i18 set from storage bs.sidebar: entry.refresh[18].i
execute unless data storage bs.sidebar: entry.refresh[19] run return 1
data modify storage bs.sidebar: entry.t19 set from storage bs.sidebar: entry.refresh[19].t
data modify storage bs.sidebar: entry.f19 set from storage bs.sidebar: entry.refresh[19].f
data modify storage bs.sidebar: entry.i19 set from storage bs.sidebar: entry.refresh[19].i
execute unless data storage bs.sidebar: entry.refresh[20] run return 1
data modify storage bs.sidebar: entry.t20 set from storage bs.sidebar: entry.refresh[20].t
data modify storage bs.sidebar: entry.f20 set from storage bs.sidebar: entry.refresh[20].f
data modify storage bs.sidebar: entry.i20 set from storage bs.sidebar: entry.refresh[20].i
execute unless data storage bs.sidebar: entry.refresh[21] run return 1
data modify storage bs.sidebar: entry.t21 set from storage bs.sidebar: entry.refresh[21].t
data modify storage bs.sidebar: entry.f21 set from storage bs.sidebar: entry.refresh[21].f
data modify storage bs.sidebar: entry.i21 set from storage bs.sidebar: entry.refresh[21].i
execute unless data storage bs.sidebar: entry.refresh[22] run return 1
data modify storage bs.sidebar: entry.t22 set from storage bs.sidebar: entry.refresh[22].t
data modify storage bs.sidebar: entry.f22 set from storage bs.sidebar: entry.refresh[22].f
data modify storage bs.sidebar: entry.i22 set from storage bs.sidebar: entry.refresh[22].i
execute unless data storage bs.sidebar: entry.refresh[23] run return 1
data modify storage bs.sidebar: entry.t23 set from storage bs.sidebar: entry.refresh[23].t
data modify storage bs.sidebar: entry.f23 set from storage bs.sidebar: entry.refresh[23].f
data modify storage bs.sidebar: entry.i23 set from storage bs.sidebar: entry.refresh[23].i
execute unless data storage bs.sidebar: entry.refresh[24] run return 1
data modify storage bs.sidebar: entry.t24 set from storage bs.sidebar: entry.refresh[24].t
data modify storage bs.sidebar: entry.f24 set from storage bs.sidebar: entry.refresh[24].f
data modify storage bs.sidebar: entry.i24 set from storage bs.sidebar: entry.refresh[24].i
execute unless data storage bs.sidebar: entry.refresh[25] run return 1
data modify storage bs.sidebar: entry.t25 set from storage bs.sidebar: entry.refresh[25].t
data modify storage bs.sidebar: entry.f25 set from storage bs.sidebar: entry.refresh[25].f
data modify storage bs.sidebar: entry.i25 set from storage bs.sidebar: entry.refresh[25].i
execute unless data storage bs.sidebar: entry.refresh[26] run return 1
data modify storage bs.sidebar: entry.t26 set from storage bs.sidebar: entry.refresh[26].t
data modify storage bs.sidebar: entry.f26 set from storage bs.sidebar: entry.refresh[26].f
data modify storage bs.sidebar: entry.i26 set from storage bs.sidebar: entry.refresh[26].i
execute unless data storage bs.sidebar: entry.refresh[27] run return 1
data modify storage bs.sidebar: entry.t27 set from storage bs.sidebar: entry.refresh[27].t
data modify storage bs.sidebar: entry.f27 set from storage bs.sidebar: entry.refresh[27].f
data modify storage bs.sidebar: entry.i27 set from storage bs.sidebar: entry.refresh[27].i
execute unless data storage bs.sidebar: entry.refresh[28] run return 1
data modify storage bs.sidebar: entry.t28 set from storage bs.sidebar: entry.refresh[28].t
data modify storage bs.sidebar: entry.f28 set from storage bs.sidebar: entry.refresh[28].f
data modify storage bs.sidebar: entry.i28 set from storage bs.sidebar: entry.refresh[28].i
execute unless data storage bs.sidebar: entry.refresh[29] run return 1
data modify storage bs.sidebar: entry.t29 set from storage bs.sidebar: entry.refresh[29].t
data modify storage bs.sidebar: entry.f29 set from storage bs.sidebar: entry.refresh[29].f
data modify storage bs.sidebar: entry.i29 set from storage bs.sidebar: entry.refresh[29].i
return 1
