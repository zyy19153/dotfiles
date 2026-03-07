
local wezterm = require 'wezterm'
local act = wezterm.action -- 用于设置鼠标等动作
local config = {}
config.font = wezterm.font_with_fallback({
    { family = 'Iosevka Term' },
    { family = 'SimHei' }
})
config.harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' }
config.font_size = 16.0 -- 根据需要调整
config.default_prog = { "D:/Git/Git/bin/bash.exe" }  -- 设置默认启动 bash
config.use_ime = true -- 启用 IME
-- config.use_fancy_tab_bar = false -- 顶部状态栏的样式
-- config.show_new_tab_button_in_tab_bar = false -- 隐藏新建的窗口的加号
-- config.hide_tab_bar_if_only_one_tab = true -- 只有一个窗口时隐藏顶部状态栏
config.window_decorations = "RESIZE" -- 窗口装饰
config.adjust_window_size_when_changing_font_size = false
config.window_close_confirmation = "NeverPrompt" -- 关闭当还有任务时关闭窗口的确认提示
config.window_padding = {
    left = 7,
    right = 5,
    top = 10,
    bottom = 5
}

config.mouse_bindings = {
    {
        event = { Down = { streak = 1, button = "Right" } },
        mods = "NONE",
        action = act({ PasteFrom = "Clipboard" }),
    }
}

config.color_scheme = 'Tokyo Night'

config.keys = {
    {key="1", mods="ALT", action=wezterm.action{ActivateTab=0}}, -- 第1个标签页
    {key="2", mods="ALT", action=wezterm.action{ActivateTab=1}}, -- 第2个标签页
    {key="3", mods="ALT", action=wezterm.action{ActivateTab=2}}, -- 第3个标签页
    {key="4", mods="ALT", action=wezterm.action{ActivateTab=3}}, -- 第4个标签页
    {key="5", mods="ALT", action=wezterm.action{ActivateTab=4}}, -- 第5个标签页
    {key="6", mods="ALT", action=wezterm.action{ActivateTab=5}}, -- 第6个标签页
    {key="7", mods="ALT", action=wezterm.action{ActivateTab=6}}, -- 第7个标签页
    {key="8", mods="ALT", action=wezterm.action{ActivateTab=7}}, -- 第8个标签页
    {key="9", mods="ALT", action=wezterm.action{ActivateTab=8}}, -- 第9个标签页
    {key="0", mods="ALT", action=wezterm.action{ActivateTab=9}}, -- 第10个标签页
    -- ALT + - 关闭当前标签页
    {key="=", mods="ALT", action=wezterm.action{SpawnTab="CurrentPaneDomain"}},
    {key="-", mods="ALT", action=wezterm.action{CloseCurrentTab={confirm=true}}},
    {key="f", mods="SHIFT|CTRL", action=wezterm.action.SendKey{key = "f", mods="SHIFT|CTRL"}},
    {key="Enter", mods="ALT", action=wezterm.action.SendKey{key="Enter", mods="ALT"}},
    {key = "h", mods = "SHIFT|CTRL", action = wezterm.action{ ActivateTabRelative = -1 }},
    {key = "l", mods = "SHIFT|CTRL", action = wezterm.action{ ActivateTabRelative = 1 }},
}

return config


-- return {
--     -- default_prog = { "C:/Users/MaYujie/AppData/Local/Microsoft/WindowsApps/Microsoft.PowerShell_8wekyb3d8bbwe/pwsh.exe" },  -- 设置默认启动 PowerShell
--     default_prog = { "D:/Git/Git/bin/bash.exe" },  -- 设置默认启动 bash
--     use_ime = true, -- 启用 IME
--     keys = {
--         -- Unbind Alt+Enter
--         -- {
--         --     key = "Enter",
--         --     mods = "ALT",
--         --     action = "Nop", -- No operation (disable the shortcut)
--         -- },
--         {
--             key = "Enter",
--             mods = "ALT",
--             action = "Nop", -- No operation (disable the shortcut)
--         },
--     },
-- }
