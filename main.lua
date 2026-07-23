love.graphics.setDefaultFilter("nearest")
--love.graphics.setBackgroundColor(300,200,100)

Game = require("game")
SceneStart = require("sceneStart")
SceneGameOver = require("sceneGameOver")
--local Level = 1
Scene = "Start"


txt = {}
txt.y = 200
txt.x = 300
txt.message = "   ça commence!"
mpx = love.mouse.getX()
mpy = love.mouse.getY()
mptext = "mouse position: " .. mpx.." , "..mpy

function love.load()
    StartInit()  --scene.Init()
    Game.Init()
    GOInit()
end

function love.update(dt)
    --Game.update(dt)
    if Scene == "Restart" then StartInit()
        Game.Init()
        love.graphics.print("restart", 500, 10, 0, 1, 1)
        GOInit()
        --GOTimer = 0
        Scene = "Start"
    elseif Scene == "Start" then StartUpdate()
    elseif Scene == "Game" and pdv > 0 then Game.Update()       
    else Scene = "GO"
        GOUpdate()
    end
    mpx = love.mouse.getX()
    mpy = love.mouse.getY()
    mptext = "mouse position: " .. mpx.." , "..mpy
    

end

function love.draw()
    if Scene == "Start" or Scene == "Restart" then StartDraw()
    elseif Scene == "Game" then 
        Game.draw()
        Game.GUIdraw()
    else GODraw()
    end

    --love.graphics.print(mptext, 515, 385, 0, 1, 1)

end

--function 
--end
