sceneGameOver = {}
function GOInit()
    message = " GAME OVER"
    message2 = "press p to play or x for exit"
    GOTimer = 0

end

function GODraw()
    message = " GAME OVER"
    love.graphics.print(message, 50, 50, 0, 3, 3)
    love.graphics.print("Scene Game Over", 50, 450, 0, 3, 3)    
    --Scene = "Start"
end

function GOUpdate()
    GOTimer = GOTimer + 0.01
    if GOTimer > 3 then Scene = "Restart" persos = nil end

end

return sceneGameOver