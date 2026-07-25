sceneStart = {}

cask = love.graphics.newImage("assets/graphics/cask.png")
clearblue = love.graphics.newImage("assets/graphics/clearblue.png")
green = love.graphics.newImage("assets/graphics/green.png")
pinkie = love.graphics.newImage("assets/graphics/pinkie.png")
red = love.graphics.newImage("assets/graphics/redrect.png")

function StartInit()
    message = " Welcome !"
    message2 = "press p to play"
    love.graphics.print("start init ", 200, 300, 0, 1, 1)
    Pink = {x = 50, y = 50, image = pinkie, dir = 1}
    Cask = {x = 40, y = 450, image = cask, dir = 1}
    Green = {x = 50, y = 400, image = green, dir = 1}
    Red = {x = 700, y = 400, image = red, dir = 1}


end

function StartDraw()
    love.graphics.draw(pinkie, Pink.x, Pink.y, 0, 2, 2)
    love.graphics.draw(cask, Cask.x, Cask.y, 0, 2, 2)
    love.graphics.draw(green, Green.x, Green.y, 0, 2, 2)
    love.graphics.draw(red, Red.x, Red.y, 0, 2, 2)

    love.graphics.setColor(0.1, 0.9, 0.2, 0.4)
    love.graphics.rectangle("fill", 100, 100, 550, 200)
    
    love.graphics.print("They run all over the place.", 100, 150, 0, 2, 2)
    love.graphics.print("You have to catch them to make pairs", 150, 250, 0, 2, 2)
    love.graphics.print("it might be some surprises...", 250, 330, 0, 1, 1)
    love.graphics.print("and they get faster", 330, 370, 0, 1, 1)
    love.graphics.print("move Boy with arrows", 250, 410, 0, 1, 1)
    love.graphics.print("you can deviate them but it costs you 1 point", 250, 450, 0, 1, 1)
    love.graphics.setColor(0.7, 0.2, 0.2, 1)
    love.graphics.print("You get them!", 250, 50, 0, 2, 2)
    love.graphics.print(message2, 200, 500, 0, 2, 2)
    love.graphics.setColor(1, 1, 1)

end

function StartUpdate()
    if love.keyboard.isDown("p")
    then Scene = "Game"
    message2 = "p pressed"
     --love.graphics.print("p pressed ", 50, 300, 0, 1, 1)
    end
    love.graphics.print("start update ", 100, 100, 0, 1, 1)
    if Pink.x < 50 then Pink.dir = 1 elseif Pink.x > 680 then Pink.dir = -1 end 
    Pink.x = Pink.x + Pink.dir 
    if Green.x < 50 then Green.dir = 1 elseif Green.x > 680 then Green.dir = -1 end 
    Green.x = Green.x + Green.dir 
    if Red.y < 50 then Red.dir = 1 elseif Red.y > 500 then Red.dir = -1 end 
    Red.y = Red.y + Red.dir 
    if Cask.y < 50 then Cask.dir = 1 elseif Cask.y > 500 then Cask.dir = -1 end
    Cask.y = Cask.y + Cask.dir


end





return sceneStart

