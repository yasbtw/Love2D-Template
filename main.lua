-- Love2D Template made by yas

_G.love = require("love") -- Love2D
_G.PlayerModule = require("Templates.player") -- PlayerModule
_G.Collision = require("Templates.collision") -- CollisionModule

function love.load()
    love.window.setTitle("Love2D Template") -- Set title of window
    WinW,WinH = love.graphics.getDimensions() -- Get dimensions of window
    Player = PlayerModule:new() -- Create new player, We set the player into a variable and control him
    Rec = {x=WinW/2-50,y=100,w=100,h=20}
    Color = {1,0,0}
end

function love.update(dt)
    local x,y = love.mouse.getPosition() -- Get Mouse Position
    Color = (Collision.PointRect(x,y,Rec) or Collision.CheckRect(Player,Rec)) and {1,0,0} or {1,1,1} -- Checks if Mouse or Player are colliding with box if true it sets color to red if false white 
    Player:controller() -- Player controller contains inputs to make player move
end

function love.mousepressed(x,y,btn)
    print("Mouse Position: (X = "..x.." Y = "..y..")") -- Get mouse position
    if btn == 1 then print("Left Click Detected") end -- Checks if button input is 1 which is LMB
    if btn == 2 then print("Right Click Detected") end -- Checks if button input is 2 which is RMB
end

function love.draw()
    love.graphics.printf("Love2D Template",0,WinH/2,WinW,"center") -- Prints a text in the middle of screen
    love.graphics.setColor(Color[1],Color[2],Color[3]) -- Sets color to the color variable
    love.graphics.rectangle("line",Rec.x,Rec.y,Rec.w,Rec.h) -- Draws the rectangle which has the collision functions
    love.graphics.setColor(1,1,1) -- Sets color to white
    Player:draw() -- Draw the player
end