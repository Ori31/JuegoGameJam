local menu = {}
local musica

function menu.load()
musica = love.audio.newSource("main.mp3", "stream")
    musica:setLooping(true)
    musica:setVolume(0.3)

    love.audio.play(musica)

end
function menu.draw(screen)
    love.graphics.print("ESTE ES EL MENU", 100, 100)
    love.graphics.print("Toca para empezar", 100, 130)
end

function menu.update(dt)
    if #love.touch.getTouches() > 0 then
        love.audio.stop(musica)
        estadoActual = "jugando" -- Cambiamos el estado
    end
end

return menu