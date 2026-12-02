# 📰 Sidebar

**`#bs.sidebar:help`**

Build scoreboard sidebars with formatted, updatable content.

---

## Functions

The following functions are available in this module.

---

### Attach

```{feature} bs.sidebar:attach
```

*Example: attach lines to an objective and show it*

```mcfunction
# Once
scoreboard objectives add my_guessing_game dummy {text: "Guess my name"}
function #bs.sidebar:attach.in { \
    objective: "my_guessing_game", \
    contents: [ \
        {left: {text: " Clues:", color: "gold", bold: true}}, \
        {left: "  • I gave my name to a famous test"}, \
        {left: "  • I am a pioneer of computer science and AI"}, \
        {left: " My name is: ", right: {score: {objective: "enigma", name: "VHVyaW5n"}}}, \
    ], \
}

# See the result
scoreboard objectives setdisplay sidebar my_guessing_game
```

*Example: attach lines with their text on the right*

```mcfunction
# Once
scoreboard objectives add my_guessing_game_2 dummy {text: "Guess my name V2"}
function #bs.sidebar:attach.in { \
    objective: "my_guessing_game_2", \
    contents: [ \
        {right: {text: " Clues:", color: "gold", bold: true}}, \
        {right: "  • I gave my name to a famous test"}, \
        {right: "  • I am a pioneer of computer science and AI"}, \
        {right: [" My name is: ", {score: {objective: "enigma", name: "VHVyaW5n"}}]}, \
    ], \
}

# See the result
scoreboard objectives setdisplay sidebar my_guessing_game_2
```

---

### Refresh

```{feature} bs.sidebar:refresh
```

*Example: show the new value of a score*

```mcfunction
# Once
scoreboard players set VHVyaW5n enigma 1912

# See the result
function #bs.sidebar:refresh.in {objective: "my_guessing_game"}
```

---

### Detach

```{feature} bs.sidebar:detach
```

*Example: remove the lines of a sidebar*

```mcfunction
function #bs.sidebar:detach.in {objective: "my_guessing_game"}
```

---

```{include} ../_templates/comments.md
```
