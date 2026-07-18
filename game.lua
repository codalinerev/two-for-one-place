local game = {}

hero = require("hero")
pdv = 100
perso = require("perso")
persos = {} --perso.persos

message = "message1"
message2 = "message2"
cask = love.graphics.newImage("assets/graphics/cask.png")
clearblue = love.graphics.newImage("assets/graphics/clearblue.png")
green = love.graphics.newImage("assets/graphics/green.png")
pinkie = love.graphics.newImage("assets/graphics/pinkie.png")
red = love.graphics.newImage("assets/graphics/redrect.png")
imageBoy = love.graphics.newImage("assets/graphics/boy1.png")
colected = 0
dx , dy = 0, 0
a = ""
score = 0
ToColect = {}


--message = "HELLO!"
function game.GUIdraw()
    love.graphics.setColor(0.2, 0.2, 0.1)
    --love.graphics.draw(pinkie, 100, 250, 0, 3, 3)
    love.graphics.rectangle("fill", 500, 10, 300, 500)
    love.graphics.setColor(0.8, 0.5, 0.8)
    --love.graphics.print("HELLO!", 200, 150, 0, 4, 4)
    love.graphics.print("timer:", 550, 250, 0, 2, 2)
    love.graphics.print(" score  "..colected, 530, 30, 0, 1, 1)
    love.graphics.rectangle("fill", 520, 250, 100, 100)
    love.graphics.setColor(0.2, 0.6, 0.6)
    love.graphics.rectangle("fill", 620, 250, 100, 100)
    love.graphics.print(message2, 180, 20, 0, 1, 1)
    love.graphics.print("get this", 520, 200, 0, 3, 3)

    love.graphics.draw(pinkie, 520, 250, 0, 3, 3)
    
    --love.graphics.print(message2, 520, 500, 0, 1, 1)
    love.graphics.setColor(1, 1, 1)
    love.graphics.draw(ToColect.image, 520, 250, 0, 3, 3)
    --love.graphics.draw(pinkie, 100, 250, 0, 3, 3)
    love.graphics.print(pdv, 90, 20, 0, 1, 1)
    love.graphics.rectangle("fill", 480, 1, 20, 520)
    love.graphics.rectangle("line", 20, 50, 460, 480)
    --love.graphics.print("next to colect:  "..ToColect.name, 510, 140, 0, 1, 1)
    love.graphics.print("to colect: "..n, 510, 170, 0, 1, 1)
    --love.graphics.setColor(0.1, 1, 1)



end


function game.Init() --622, 250

    love.graphics.setColor(0.8, 0.5, 0.8)
    message = "game loaded"
    love.graphics.print(message, 50, 100, 0, 3, 3)
    -- create perso Boy
    Boy = perso.newPerso("Boy", 200, 200, imageBoy)
    Boy.speed = 0
    --table.insert(persos, Boy) 
    message2 = "perso Boy insert in persos"  
    Pink = perso.newPerso("Pink", 140, 100, pinkie)
    Pink.dir = 1.3
    Pink.speed = 0.2
    table.insert(persos, Pink) 
    Green = perso.newPerso("Green", 200, 100, green)
    Green.dir = 0 --2
    Green.speed = 0.1
    table.insert(persos, Green)
    Cask = perso.newPerso("Cask", 220, 250, cask)
    Cask.dir = 0 --3
    Cask.speed = 0.2
    table.insert(persos, Cask) 
    message2 = "perso Pink insert in persos dir:"..Pink.dir
    message2 = test
    n = math.random(1,3)
    ToColect = persos[n]
    
    love.graphics.print("to colect"..ToColect.name, 510, 140, 0, 1, 1)
    love.graphics.print("to colect"..n, 510, 170, 0, 1, 1)
    love.graphics.print("persos : "..#persos, 520, 580, 0, 2, 2)
end

function Dist(p1, p2) -- dist au carré pour simplicité
    return (p1.x - p2.x) * (p1.x - p2.x) + (p1.y - p2.y) * (p1.y - p2.y)
end

function Colect(p)
    love.graphics.print("collected "..p.name, 510, 540, 0, 1, 1)
    colected = colected + 1
    --table.remove(p)
    n = math.random(1,3)
    ToColect = persos[n]
    message = "colected"
    message2 = "next to colect:  "..ToColect.name
    p.x = 30
    p.y = 30
    p.speed = 3
end


function game.update()
    --Boy:update()
    for _, p in ipairs(persos) do
        p:update()
        if Dist(p, Boy) < 16 then 
            Colision(p, " player")
            if p.name == ToColect.name then Colect(p)
            else pdv = pdv - p.damage end
        end
        for _, p1 in ipairs (persos) do
            if p.name == p1.name then a = "ddd"
            elseif Dist(p, p1) < 10 then Colision (p, " perso "..p1.name)
            end
        end
    end
    love.graphics.setColor(0.8, 0.5, 0.8)
 
    love.graphics.print(Boy.x.." , "..Boy.y, 50, 250, 0, 1, 1)
    if love.keyboard.isDown("up") then
        Boy.y = Boy.y - 1
    end
    if love.keyboard.isDown("down") then
        Boy.y = Boy.y + 1
    end
    if love.keyboard.isDown("left") then
        Boy.x = Boy.x - 1
    end
    if love.keyboard.isDown("right") then
        Boy.x = Boy.x + 1
    end
    Boy:Move()
    --Boy.update()

end

function game.draw()
    
    
    --love.graphics.print("Boy drawn - game" , 20, 100, 0, 3, 3)
    --love.graphics.draw(Boy.image, Boy.x, Boy.y)
    Boy:draw()
    for _, p in ipairs(persos) do
        p:draw()
    end
    --love.graphics.print(message2, 520, 540, 0, 1, 1)

end

function love.keyboard.keypressed(key)
    if key == "up" then
        message = "up arrow pressed"
        dx =  - 10
    elseif key == "down" then
        dy =  10
    elseif key == "left" then
        dx =  10
    elseif key == "right" then
        dx =  - 10
    elseif key == "space" then
        message = "space pressed"
    end
end









return game