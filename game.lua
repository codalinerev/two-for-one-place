local game = {}

perso = require("perso")
message = "message1"
message2 = "message2"
cask = love.graphics.newImage("assets/graphics/cask.png")
clearblue = love.graphics.newImage("assets/graphics/clearblue.png")
green = love.graphics.newImage("assets/graphics/green.png")
pinkie = love.graphics.newImage("assets/graphics/pinkie.png")
red = love.graphics.newImage("assets/graphics/redrect.png")
imageBoy = love.graphics.newImage("assets/graphics/boy1.png")
bruitColect = love.audio.newSource("assets/audio/collect.mp3", "static")


function game.GUIdraw()
    love.graphics.setColor(0.2, 0.2, 0.1)
    love.graphics.rectangle("fill", 500, 10, 300, 500)
    love.graphics.setColor(0.8, 0.5, 0.8)
    love.graphics.print("timer:", 550, 250, 0, 2, 2)
    love.graphics.print(" score  "..colected, 530, 30, 0, 1, 1)
    love.graphics.rectangle("fill", 520, 250, 100, 100)
    love.graphics.setColor(0.2, 0.6, 0.6)
    love.graphics.rectangle("fill", 620, 250, 100, 100)
    love.graphics.print(message2, 180, 20, 0, 1, 1)
    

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
    if isColecting then love.graphics.draw(ToColect.image, 620, 250, 0, 3, 3) 
        love.graphics.print("you got it!", 520, 200, 0, 3, 3)
    else love.graphics.print("get this", 520, 200, 0, 3, 3)
    end
    --love.graphics.setColor(0.1, 1, 1)



end


function game.Init() --622, 250
    colected = 0
    shuffled = false
    dx , dy = 0, 0
    a = ""
    score = 0
    ToColect = {}
    isColecting = false
    colectingTimer = 0
    pdv = 50
    persos = {}
 -- create 4 persos
    Boy = perso.newPerso("Boy", 200, 200, imageBoy)
    Boy.speed = 0
    --table.insert(persos, Boy) 
    --message2 = "perso Boy insert in persos"  
    Pink = perso.newPerso("Pink", 140, 100, pinkie)
    Pink.dir = 0.5
    Pink.speed = 0.7
    Pink.timer = 3
    Pink.action = "sneeze"
    table.insert(persos, Pink) 
    Green = perso.newPerso("Green", 200, 100, green)
    Green.dir = 1 --2
    Green.speed = 0.2
    table.insert(persos, Green)
    Cask = perso.newPerso("Cask", 220, 250, cask)
    Cask.dir = 0.5 --3
    Cask.speed = 0.2
    table.insert(persos, Cask) 
    --message2 = "perso Pink insert in persos dir:"..Pink.dir
    Red = perso.newPerso("Red", 290, 400, red)
    Red.dir = 0.9
    Red.speed = 0.2
    table.insert(persos, Red)

    --message2 = test
    n = math.random(1,4)
    ToColect = persos[n]
    
    --love.graphics.print("to colect"..ToColect.name, 510, 140, 0, 1, 1)
    --love.graphics.print("to colect"..n, 510, 170, 0, 1, 1)
    --love.graphics.print("persos : "..#persos, 520, 580, 0, 2, 2)
end

function Dist(p1, p2) -- dist au carré pour simplicité
    return (p1.x - p2.x) * (p1.x - p2.x) + (p1.y - p2.y) * (p1.y - p2.y)
end

function Colect(p)
    love.graphics.print("collected "..p.name, 510, 540, 0, 1, 1)
    colected = colected + 1
    bruitColect:play()
    p.lastSpeed = p.speed
    p.speed = 0
    p.size = 3
    p.x = 620
    p.y = 250
    p.colect.state = true
    --p.colect.timer = 0
    --love.graphics.draw(p.image, p.x, p.y, 0, 4, 4)
    love.graphics.draw(p.image, 620, 250, 0, 2, 2)
    
    --love.graphics.setColor(1, 1, 1)
    --love.timer.sleep(1)
    
end
function Shuffle(p, p1)
    image = p.image
    p.image = p1.image
    p1.image = image
    message2 = "shuffled"

end

function ColectNext(p)
    p.x = 130
    p.y = 150
    if p.speed < 3 then p.speed = p.lastSpeed + 0.2 
    else p.speed = 0.5 end
    p.size = 1
    n = math.random(1,4)
    ToColect = persos[n]
    --message2 = "next to colect: "..ToColect.name
    isColecting = false
    if colected % 10 == 5 and shuffled == false then shuffled = true Shuffle(Pink, Cask) end
    if colected % 10 == 6 then shuffled = false end
    --shuffled = false -- score modified
end


function game.Update()
    if isColecting == false then 
        for _, p in ipairs(persos) do
            p:update()
            if Dist(p, Boy) < 16 then 
                --ColisionPerso(p, Boy)
                if p.name == ToColect.name then isColecting = true Colect(p)
                else pdv = pdv - p.damage 
                    ColisionPlayerPerso(p, Boy)
                end
            end
            for _, p1 in ipairs (persos) do
                if p.name == p1.name then a = "ddd"
                elseif Dist(p, p1) < 500 then ColisionPerso (p, p1)
                end
            end
        end
        love.graphics.setColor(0.8, 0.5, 0.8)
 
        love.graphics.print(Boy.x.." , "..Boy.y, 50, 250, 0, 1, 1)
        updateBoy()
        Boy:Move()
    else colectingTimer = colectingTimer + 0.005
        if colectingTimer > 1 then isColecting = false colectingTimer = 0 ColectNext(ToColect) end
    end
    
    --love.graphics.print("colecting", 500, 10, 0, 1, 1)
end

function updateBoy()
    if love.keyboard.isDown("up") then if Boy.y > 40 then Boy.y = Boy.y - 1 end  end-- minX, minY, maxX, maxY personnalised
    if love.keyboard.isDown("down") then if Boy.y < 500 then Boy.y = Boy.y + 1 end end
    if love.keyboard.isDown("left") then if Boy.x > 15 then Boy.x = Boy.x - 1 end end
    if love.keyboard.isDown("right") then if Boy.x < 470 then Boy.x = Boy.x + 1 end end
end

function game.draw()    
    Boy:draw()
    for _, p in ipairs(persos) do
        p:draw()
    end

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