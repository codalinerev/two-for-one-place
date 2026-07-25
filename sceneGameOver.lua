sceneGameOver = {}


function GOInit()
    message = " GAME OVER"
    
    GOTimer = 0
    cask = love.graphics.newImage("assets/graphics/cask.png")
    clearblue = love.graphics.newImage("assets/graphics/clearblue.png")
    green = love.graphics.newImage("assets/graphics/green.png")
    pinkie = love.graphics.newImage("assets/graphics/pinkie.png")
    red = love.graphics.newImage("assets/graphics/redrect.png")


end

function GODraw()
    message = " GAME OVER"
    love.graphics.setColor(1, 1, 1, 1)

    love.graphics.print(message, 150, 150, 0, 3, 3)
    love.graphics.print("SCORE : "..colected, 200, 450, 0, 2, 2)
    love.graphics.draw(pinkie, 600, 100, 0, 2, 2)
    love.graphics.draw(cask, 650, 200, 0, 2, 2)
    love.graphics.draw(green, 600, 300, 0, 2, 2)
    love.graphics.draw(red, 650, 400, 0, 2, 2) 
    love.graphics.setColor(0.1, 0.9, 0.2, 0.4)
    love.graphics.rectangle("fill", 100, 100, 350, 150)
    --Scene = "Start"
end

function GOUpdate()
    message2 = "press p to play or x for exit"
    GOTimer = GOTimer + 0.005
    if GOTimer > 3 then Scene = "Restart" persos = nil end

end

return sceneGameOver