-- player.lua — la clase Jugador.
-- Un círculo verde que se mueve con las flechas o WASD.
local Player = {}
Player.__index = Player

-- Constructor: crea un jugador en (x, y).
function Player.new(x, y)
    local self = setmetatable({}, Player)
    self.x, self.y = x, y
    self.radio = 16
    self.vel = 250 -- píxeles por segundo
    return self
end

-- update se llama cada frame; dt = segundos desde el frame anterior.
function Player:update(dt)
    local v = self.vel * dt -- distancia a mover este frame
    local k = love.keyboard
    if k.isDown("right", "d") then self.x = self.x + v end
    if k.isDown("left", "a")  then self.x = self.x - v end
    if k.isDown("up", "w")    then self.y = self.y - v end
    if k.isDown("down", "s")  then self.y = self.y + v end
end

-- draw se llama cada frame; solo dibuja.
function Player:draw()
    love.graphics.setColor(0.2, 0.8, 0.3) -- verde (rango 0..1)
    love.graphics.circle("fill", self.x, self.y, self.radio)
end

return Player
