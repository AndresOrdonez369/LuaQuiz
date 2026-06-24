-- conf.lua — configuración de la ventana.
-- LÖVE lee este archivo ANTES de love.load().
function love.conf(t)
    t.window.title  = "Coin Hunt"
    t.window.width  = 800
    t.window.height = 600
end
