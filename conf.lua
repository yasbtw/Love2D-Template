function love.conf(t) -- CONFIG FILE FOR LOVE2D
    t.console = false -- If console should be disabled or enabled
    t.gammacorrect = true -- Controls brightness
    t.window.icon = 'Assets/icon.png' -- Sets icon for the game
    t.window.width = 512 -- Window Width
    t.window.height = 512 -- Window Height
    t.window.vsync = 1 -- If Vsync should be enabled or disabled
    t.window.borderless = false -- If window should be borderless
    t.window.resizable = false -- If window should be resizable
end