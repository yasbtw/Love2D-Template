local Player = {}
Player.__index = Player

function Player:new()
    local object = {
        x = 0,
        y = 0,
        w=36,
        h=16
    }
    setmetatable(object,Player)
    return object
end

function Player:draw()
    love.graphics.rectangle("line", self.x,self.y,self.w,16)
end

function Player:controller()
    if love.keyboard.isDown("w") then self.y = self.y - 1 end
    if love.keyboard.isDown("a") then self.x = self.x - 1 end
    if love.keyboard.isDown("s") then self.y = self.y + 1 end
    if love.keyboard.isDown("d") then self.x = self.x + 1 end
end

return Player