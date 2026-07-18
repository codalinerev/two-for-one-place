love.graphics.setDefaultFilter("nearest")
--love.graphics.setBackgroundColor(300,200,100)

Game = require("game")
--local Level = 1



txt = {}
txt.y = 200
txt.x = 300
txt.message = "   ça commence!"
mpx = love.mouse.getX()
mpy = love.mouse.getY()
mptext = "mouse position: " .. mpx.." , "..mpy

function love.load()
    Game.Init()
end

function love.update(dt)
    Game.update(dt)
    mpx = love.mouse.getX()
    mpy = love.mouse.getY()
    mptext = "mouse position: " .. mpx.." , "..mpy
    

end

function love.draw()
    Game.draw()
    Game.GUIdraw()
    love.graphics.print(mptext, 515, 385, 0, 1, 1)

end

--function 
--end
