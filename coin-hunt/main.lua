-- main.lua — Coin Hunt: mueve el círculo y recoge las 6 monedas.
local Player = require("player")
local Coin   = require("coin")

local jugador, monedas, puntaje

function love.load()
    jugador = Player.new(400, 300)
    monedas = {}
    for i = 1, 6 do
        local x = love.math.random(40, 760)
        local y = love.math.random(40, 560)
        table.insert(monedas, Coin.new(x, y))
    end
    puntaje = 0
end

function love.update(dt)
    jugador:update(dt)
    for _, m in ipairs(monedas) do
        if not m._tomada then
            local dx = jugador.x - m.x
            local dy = jugador.y - m.y
            local dist = math.sqrt(dx * dx + dy * dy)
            if dist < jugador.radio + m.radio then
                m:recoger()
                puntaje = puntaje + 1
            end
        end
    end
end

function love.draw()
    jugador:draw()
    for _, m in ipairs(monedas) do
        m:draw()
    end
    love.graphics.setColor(1, 1, 1) -- blanco para el texto
    love.graphics.print("Puntaje: " .. puntaje, 10, 10)
    love.graphics.print("Mueve con flechas/WASD  -  Esc para salir", 10, 30)
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end
