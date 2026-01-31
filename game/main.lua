-- Importamos los archivos
local menu = require("menu")
local juego = require("escena1")
--Los puntos de las mascaras en el sig orden
--
puntos = {0,0,0,0}

estadoActual = "menu" 
local cargado = false -- Esta variable es el "escudo" para que no cargue mil veces

function love.load()
    if menu.load then menu.load() end
end

function love.update(dt)
    local touches = love.touch.getTouches()
    
    -- Lógica de cambio de pantalla:
    if estadoActual == "menu" then
        if #touches > 0 then
            if not cargado then
                -- ESTO SOLO SE EJECUTA UNA VEZ POR TOQUE
                juego.load() 
                estadoActual = "jugando"
                cargado = true 
            end
        else
            cargado = false
        end
        
        menu.update(dt)
        
    elseif estadoActual == "jugando" then
        -- Cuando ya estamos jugando, solo ejecutamos el update del juego
        juego.update(dt)
    end
end

function love.draw(screen)
    if estadoActual == "menu" then
        menu.draw(screen)
    elseif estadoActual == "jugando" then
        juego.draw(screen)
    end
end