sceneStart = {}

function StartInit()
    message = " Welcome !"
    message2 = "press p to play"
    love.graphics.print("start init ", 100, 100, 0, 1, 1)

end

function StartDraw()
    love.graphics.print("Scene Start", 50, 50, 0, 3, 3)
    love.graphics.print(message2, 50, 350, 0, 3, 3)

end

function StartUpdate()
    if love.keyboard.isDown("p")
    then Scene = "Game"
    message2 = "p pressed"
     --love.graphics.print("p pressed ", 50, 300, 0, 1, 1)
    end
    love.graphics.print("start update ", 100, 100, 0, 1, 1)


end





return sceneStart

