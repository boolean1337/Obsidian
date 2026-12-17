# Obsidian

**Minimal UI framework for Roblox · Luau · v1.4**

Obsidian is a monochrome interface library with a simple API for building custom client-side tools and menus.

## Features

- Draggable window with smooth animations and tabs
- Buttons, toggles, sliders, textboxes and dropdowns
- Keybinds with Toggle, Hold and Always modes
- ImGui-inspired HSV color picker with alpha and RGB/HEX input
- Watermark, active feature list and notifications

## Quick start

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/boolean1337/Obsidian/main/Obsidian.lua"))()
local Window = Library:CreateWindow({Title = "Obsidian"})
local Main = Window:CreateTab("MAIN", "General settings")

Main:Button({Name = "Hello", Callback = function()
    print("Hello from Obsidian")
end})
```

The remote loader requires a compatible Luau environment supporting `loadstring` and `game:HttpGet`. Review remote code before executing it.

## Components

| Method | Purpose |
| --- | --- |
| `Tab:Button(options)` | Execute a callback |
| `Tab:Toggle(options)` | Boolean switch |
| `Tab:Slider(options)` | Numeric input |
| `Tab:Textbox(options)` | Text input |
| `Tab:Dropdown(options)` | Select an option |
| `Tab:Keybind(options)` | Keyboard or mouse binding |
| `Tab:ColorPicker(options)` | Color and opacity input |
| `Tab:Section(options)` | Section heading |
| `Tab:Label(options)` | Text label |

### Toggle and keybind

```lua
local Toggle = Main:Toggle({Name = "Feature", Default = false, Callback = function(value)
    print(value)
end})
Main:Keybind({Name = "Feature bind", Default = Enum.KeyCode.Q, Mode = "Toggle", Toggle = Toggle})
```

### Slider and dropdown

```lua
Main:Slider({Name = "Intensity", Min = 0, Max = 100, Default = 50, Callback = print})
Main:Dropdown({Name = "Mode", Values = {"Low", "High"}, Default = "Low", Callback = print})
```

### Color picker

```lua
local Picker = Main:ColorPicker({
    Name = "Accent color",
    Default = Color3.fromRGB(255, 255, 255),
    Alpha = 1,
    Callback = function(color, alpha)
        print(color, alpha)
    end
})
Picker:Set(Color3.fromRGB(114, 137, 218), 0.8)
local color, alpha = Picker:Get()
```

Alpha ranges from 0 to 1. Clipboard integration depends on the execution environment.

## Window API

```lua
local Watermark = Window:Watermark({Title = "Obsidian", Enabled = true})
local ArrayList = Window:ArrayList({Enabled = true})
Window:Notify({Text = "Loaded", Duration = 3})
```

| Method | Purpose |
| --- | --- |
| `Window:Show()` | Show menu |
| `Window:Hide()` | Hide menu |
| `Window:ResetPosition()` | Reset window position |
| `Window:Destroy()` | Remove interface |
| `Watermark:SetVisible(value)` | Toggle watermark |
| `ArrayList:SetVisible(value)` | Toggle feature list |
| `ArrayList:Set(name, value)` | Update feature list manually |

## Controls

| Key | Action |
| --- | --- |
| Right Shift / Insert | Toggle menu visibility |
| `_` | Minimize menu |
| `X` | Close interface |

## Files

- [Obsidian.lua](Obsidian.lua) — core library
- [Example.lua](Example.lua) — usage example

## Changelog

**1.4** — redesigned color picker with HSV, alpha, RGB/HEX input and programmatic Set/Get methods.

**1.3** — keybinds, dropdowns, watermark, array list and notifications.

## Feedback

Report bugs and suggestions through [GitHub Issues](https://github.com/boolean1337/Obsidian/issues).

---

Developed by [boolean1337](https://github.com/boolean1337).
