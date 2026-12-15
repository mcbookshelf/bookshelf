# ⌚ Time

**`#bs.time:help`**

Read the real-world time of the server's clock.

The time comes from the clock of the machine that runs the server, in its time zone. A command block placed by the module reads it once per tick, so the time can be read from any dimension.

```{admonition} Command Blocks
:class: warning

The time is read from the output of a command block. Keep the `command_blocks_work` and `send_command_feedback` game rules set to `true`. Otherwise, the time stops or can't be read.
```

---

## Functions

The following functions are available in this module.

---

### Get time

```{feature} bs.time:get
```

*Example: tell the players what time it is*

```mcfunction
function #bs.time:get

tellraw @a ["It is ",{storage:"bs.time:get",nbt:"out.hours"},"h ",{storage:"bs.time:get",nbt:"out.minutes"},"m and ",{storage:"bs.time:get",nbt:"out.seconds"},"s. Time to wake up!"]
```

---

```{include} ../_templates/comments.md
```
