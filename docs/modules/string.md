# 🔠 String

**`#bs.string:help`**

Manipulate strings, which vanilla commands barely support.

```{image} /_imgs/modules/string.png
:align: center
:class: dark_light p-2
```

```{pull-quote}
"Words are the most powerful drug used by mankind."

-- Rudyard Kipling
```

---

## Indexes

An index is the position of a character in a string, counted from 0: in `hello`, `h` is at index 0 and `o` at index 4. A negative index counts from the end: `-1` is the last character.

```{admonition} Quotes and backslashes
:class: warning

Every function handles any string, double quotes (`"`) and backslashes (`\`) included. The `.in` tags are the exception: they write their arguments into a command, which such a string can break. Set it in the storage and call the function itself instead.
```

---

## Functions

The following functions are available in this module.

---

### Concat

```{feature} bs.string:concat
```

*Example: join `Hello ` and `World`*

```mcfunction
# Once
function #bs.string:concat.in {list:["Hello ","World"]}

# See the result
tellraw @a [{"text":"The string is "},{"storage":"bs.string:concat","nbt":"out"}]
```

---

### Convert case

:::::{tab-set}
::::{tab-item} Upper

```{feature} bs.string:upper
```

*Example: convert `hello world` to `HELLO WORLD`*

```mcfunction
# Once
function #bs.string:upper.in {str:"hello world"}

# See the result
tellraw @a [{"text":"The string is "},{"storage":"bs.string:upper","nbt":"out"}]
```

::::
::::{tab-item} Lower

```{feature} bs.string:lower
```

*Example: convert `HELLO WORLD` to `hello world`*

```mcfunction
# Once
function #bs.string:lower.in {str:"HELLO WORLD"}

# See the result
tellraw @a [{"text":"The string is "},{"storage":"bs.string:lower","nbt":"out"}]
```

::::
:::::

---

### Find

```{feature} bs.string:find
```

*Example: find where `world` starts in `hello world`*

```mcfunction
# Once
execute store result score #index my_objective run function #bs.string:find.in {str:"hello world",substr:"world",with:{}}

# See the result: 6
tellraw @a [{"text":"Found at index "},{"score":{"name":"#index","objective":"my_objective"}}]
```

*Example: find each `o` in `hello world`*

```mcfunction
# Once
function #bs.string:find.in {str:"hello world",substr:"o",with:{count:-1}}

# See the result: [4,7]
tellraw @a [{"text":"Found at indexes "},{"storage":"bs.string:find","nbt":"out"}]
```

```{admonition} A match at index 0
:class: tip

A match at the start of the string returns 0, which `execute if function` treats as a failure. Use `execute store success` to tell a match at index 0 from a missing substring.
```

---

### Replace

:::::{tab-set}
::::{tab-item} Replace

```{feature} bs.string:replace
```

*Example: replace `world` with `minecraft` in `hello world`*

```mcfunction
# Once
function #bs.string:replace.in {str:"hello world",old:"world",new:"minecraft",with:{}}

# See the result: hello minecraft
tellraw @a [{"text":"The string is "},{"storage":"bs.string:replace","nbt":"out"}]
```

*Example: replace only the first `a`*

```mcfunction
# Once
function #bs.string:replace.in {str:"banana",old:"a",new:"o",with:{count:1}}

# See the result: bonana
tellraw @a [{"text":"The string is "},{"storage":"bs.string:replace","nbt":"out"}]
```

::::
::::{tab-item} Replace range

```{feature} bs.string:replace_range
```

*Example: replace the space of `hello world` with ` beautiful `*

```mcfunction
# Once
function #bs.string:replace_range.in {str:"hello world",new:" beautiful ",start:5,end:6}

# See the result: hello beautiful world
tellraw @a [{"text":"The string is "},{"storage":"bs.string:replace_range","nbt":"out"}]
```

::::
:::::

---

### Reverse

```{feature} bs.string:reverse
```

*Example: reverse `hello world`*

```mcfunction
# Once
function #bs.string:reverse.in {str:"hello world"}

# See the result: dlrow olleh
tellraw @a [{"text":"The string is "},{"storage":"bs.string:reverse","nbt":"out"}]
```

---

### Split

```{feature} bs.string:split
```

*Example: split `a,b,c` at each comma*

```mcfunction
# Once
function #bs.string:split.in {str:"a,b,c",separator:",",with:{}}

# See the result: ["a","b","c"]
tellraw @a [{"text":"The parts are "},{"storage":"bs.string:split","nbt":"out"}]
```

---

### Convert type

:::::{tab-set}
::::{tab-item} Parse

```{feature} bs.string:parse
```

*Example: convert `"42"` to the number 42*

```mcfunction
# Once
function #bs.string:parse.in {str:"42"}

# See the result
tellraw @a [{"text":"The value is "},{"storage":"bs.string:parse","nbt":"out"}]
```

::::
::::{tab-item} To list

```{feature} bs.string:to_list
```

*Example: split `hello` into its characters*

```mcfunction
# Once
function #bs.string:to_list.in {str:"hello"}

# See the result: ["h","e","l","l","o"]
tellraw @a [{"text":"The characters are "},{"storage":"bs.string:to_list","nbt":"out"}]
```

::::
::::{tab-item} To string

```{feature} bs.string:to_string
```

*Example: convert the number 42 to `"42"`*

```mcfunction
# Once
function #bs.string:to_string.in {value:42}

# See the result
tellraw @a [{"text":"The string is "},{"storage":"bs.string:to_string","nbt":"out"}]
```

::::
:::::

---

```{include} ../_templates/comments.md
```
