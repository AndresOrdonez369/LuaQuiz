COIN HUNT — mini-juego en Lua + LÖVE (Love2D)
=============================================

Cómo correrlo:
  1) Instala LÖVE 11.x desde https://love2d.org
  2) Opción A (terminal): entra a esta carpeta y ejecuta:  love .
     Opción B (VSCode):    abre esta carpeta e instala la extensión
                           "Love2D Support" (Pixelbyte); presiona Alt+L.
     Opción C: arrastra esta carpeta sobre el ejecutable de LÖVE.

Controles: flechas o WASD para moverte; Esc para salir.
Objetivo:  recoge las 6 monedas doradas; el puntaje sube.

Archivos:
  main.lua    arranque y lógica (love.load / update / draw)
  player.lua  clase Jugador
  coin.lua    clase Moneda
  conf.lua    configuración de la ventana
