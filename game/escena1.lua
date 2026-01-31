local escena1 = {}

local font = nil
local miImagen, personaje, imgAbajo
local Dialogos = {"Bienvenido al juego","Añaseo", "Dialogo 3", ""}
local i = 1
local touching = false
local mfondo 
local modoEleccion = false
local mensajeResultado = "" -- Variable para guardar el resultado del switch

-- EL SWITCH (Ahora cambia datos, no dibuja directamente)
local consecuencias = {
    [1] = function()  
        mensajeResultado = "Felicidades salio la ruta x"
        puntos[1] = puntos[1] + 5
    end,
    [2] = function()  
        mensajeResultado = "Felicidades salio la ruta y"
        puntos[1] = puntos[1] + 10
    end
}

function escena1.load()
    font = love.graphics.newFont(24)
    mfondo = love.audio.newSource("froz.mp3", "stream")
    mfondo:setLooping(true)
    mfondo:setVolume(0.3)
    love.audio.play(mfondo)

    miImagen = love.graphics.newImage("fondo.png")
    personaje = love.graphics.newImage("per.png")
    imgAbajo = love.graphics.newImage("fondoAbajo.png")
    
    i = 1
    touching = true
    modoEleccion = false
    mensajeResultado = ""
end

function escena1.draw(screen)
    if screen == "bottom" then
        love.graphics.setFont(font)
        love.graphics.draw(imgAbajo, 0, 0)

        if modoEleccion then
            -- Botón A
            love.graphics.setColor(0.2, 0.2, 0.8, 0.8)
            love.graphics.rectangle("fill", 20, 40, 280, 50)
            love.graphics.setColor(1, 1, 1)
            love.graphics.print("Opción A: Ser Valiente", 30, 55)

            -- Botón B
            love.graphics.setColor(0.8, 0.2, 0.2, 0.8)
            love.graphics.rectangle("fill", 20, 110, 280, 50)
            love.graphics.setColor(1, 1, 1)
            love.graphics.print("Opción B: Escapar", 30, 125)
        else
            -- Cuadro de diálogo
            love.graphics.setColor(0, 0, 0, 0.6)
            love.graphics.rectangle("fill", 10, 100, 300, 40)
            love.graphics.setColor(1, 1, 1)
            
            -- Si hay un mensaje de resultado, mostrarlo, si no, el diálogo
            local texto = mensajeResultado ~= "" and mensajeResultado or Dialogos[i]
            local centroX = (320 - font:getWidth(texto)) / 2
            love.graphics.print(texto, centroX, 110)
        end
        return
    end

    -- Pantalla Superior
    if miImagen then love.graphics.draw(miImagen, 0, 0) end
    if i > 1 and personaje then love.graphics.draw(personaje, 0, 0) end
end

function escena1.update(dt)
    local touches = love.touch.getTouches()

    if #touches > 0 then
        if not touching then
            -- Necesitamos obtener la posición del toque para los botones
            local tx, ty = love.touch.getPosition(touches[1])

            if modoEleccion then
                if ty > 40 and ty < 90 then 
                    consecuencias[1]() 
                    modoEleccion = false
                    i = 4 -- Nos quedamos en el último diálogo para ver el resultado
                elseif ty > 110 and ty < 160 then 
                    consecuencias[2]() 
                    modoEleccion = false
                    i = 4
                end
            else
                i = i + 1
                if i > #Dialogos then i = 1 end
                
                -- Si llegamos al final (el diálogo vacío), activamos elección
                if i == 4 and mensajeResultado == "" then
                    modoEleccion = true
                end
            end
            touching = true
        end
    else
        touching = false
    end
end

return escena1