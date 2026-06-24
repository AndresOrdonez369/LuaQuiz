-- coin.lua — la clase Moneda.
-- Una moneda dorada que se recoge al tocarla.
local Coin = {}
Coin.__index = Coin

function Coin.new(x, y)
    return setmetatable({ x = x, y = y, radio = 8, _tomada = false }, Coin)
end

-- recoger() marca la moneda como tomada (encapsula el estado privado).
function Coin:recoger()
    self._tomada = true
end

function Coin:draw()
    if self._tomada then return end -- ya recogida: no dibujar
    love.graphics.setColor(1, 0.85, 0) -- dorado (rango 0..1)
    love.graphics.circle("fill", self.x, self.y, self.radio)
end

return Coin
