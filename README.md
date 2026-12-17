# Obsidian

**Minimal Luau UI framework · 2.0 Alpha 3**

Monochrome Roblox client UI with independent windows, reusable controls and optional developer tools.

## Quick start

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/boolean1337/Obsidian/main/Obsidian.lua"))()
local Window = Library:CreateWindow({Title="Obsidian", Size=Vector2.new(600,400)})
local Tab = Window:CreateTab("MAIN", "General")
Tab:Button({Name="Hello", Callback=function() print("Hello") end})
```

Requires a compatible client environment. Review remote code before executing it.

## Showcase

[Example.lua](Example.lua) demonstrates controls, colors, developer tools, windows and configuration.

## Components

| API | Description |
| --- | --- |
| Button | Action callback |
| Toggle | Boolean switch |
| Checkbox | Square checkbox |
| Slider | Numeric input |
| Textbox / Searchbox | Text input |
| Dropdown | Single selection |
| MultiDropdown | Multiple selection using checkboxes |
| Keybind | Toggle, Hold and Always modes |
| ColorPicker | HSV, RGB, HEX and alpha |
| Section / Label / Separator | Layout |
| ProgressBar | Progress from 0 to 1 |
| ListView | Scrollable selectable items |
| CodeEditor | Multiline code input |
| Image | Image display |

```lua
local toggle = Tab:Toggle({Name="Demo",Default=false,Callback=print})
Tab:Keybind({Name="Bind",Default=Enum.KeyCode.Q,Mode="Toggle",Toggle=toggle})
local picker = Tab:ColorPicker({Name="Color",Default=Color3.new(1,1,1),Alpha=1,Callback=print})
picker:Set(Color3.fromRGB(0,255,0),0.5)
local color, alpha = picker:Get()
```

## Window manager

Create multiple independent windows with Title, Size, Position, Theme and Hotkey options. Position is an offset from screen center.

Window methods: Show, Hide, Focus, Destroy, ResetPosition, SetPosition, SetSize, GetSize, OnDestroy, CreateTab, Notify, Watermark and ArrayList.

Library methods: GetWindows and DestroyAll.

Right Shift / Insert toggles windows with hotkeys enabled. The minimize and close buttons operate on individual windows.

## Developer tools

```lua
local console = Library:CreateConsole({Capture=true})
console:Info("Ready")
Library:CreateExplorer()
Library:CreateEditor({Default="return 2 + 2"})
Library:CreatePerformance()
```

- Console: custom messages, optional LogService capture, filtering and clearing.
- Explorer: client-visible hierarchy, search, selected instance details and attributes.
- Source viewer: reads accessible source or uses an explicitly supplied SourceProvider. No built-in decompiler.
- Editor: multiline input, clipboard controls and optional Run callback. No built-in execution backend.
- Performance: FPS and Luau memory.

## Config, themes and plugins

```lua
local config = Library:CreateConfig()
config:Set("volume",50)
print(config:Export())
Library:SetTheme("Graphite")
Library:RegisterPlugin("demo",function(lib)
    return {Version=1}
end)
```

Config methods: Set, Get, Export, Import, Save, Load. File storage requires readfile/writefile support. Themes (Dark, Graphite, Black) apply to newly created windows. Plugin methods: RegisterPlugin, GetPlugin, RemovePlugin.

## Changelog

- **2.0 Alpha 3:** checkbox, multiple selection, image, themes, plugin registry, file config methods, editor clipboard and window positioning.
- **2.0 Alpha 2:** console log capture, explorer details/source provider, JSON configuration, performance monitor.
- **2.0 Alpha 1:** multiple windows, developer tools, progress bar, list view and code editor.
- **1.4:** HSV color picker and alpha.
- **1.3:** keybinds, dropdowns, overlays and notifications.

## Status

Alpha software. Some APIs require executor-specific capabilities. Syntax highlighting, full tree explorer, mouse resizing and built-in decompilation are not implemented. Report problems through [Issues](https://github.com/boolean1337/Obsidian/issues).

Developed by [boolean1337](https://github.com/boolean1337).
