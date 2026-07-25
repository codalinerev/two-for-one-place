local perso = {}

persos = {}
test = "Alors, ça fonctionne?"
bruitColision = love.audio.newSource("assets/audio/plop.wav", "static")
bruitWall = love.audio.newSource("assets/audio/bruitCaisse1.wav", "static")
bruitSneeze = love.audio.newSource("assets/audio/explosion.MP3", "static")
delta = love.timer.getDelta()

--anim = require("animation")
perso.anim = anim
maxX = 470
maxY = 500
minX = 20
minY = 50

function perso.newPerso(name, x, y, image)
    local p = {}
    p.name = name
    p.position = {}
    p.position.x = x
    p.position.y = y
    p.x = x
    p.y = y
    --p.speed = speed
    --p.life = life
    --p.target = false
    p.image = image
    p.hasAnim = false
    p.images = {}
    p.dir = 1
    p.size = 1
    p.speed = 0.1
    p.lastSpeed = p.speed
    p.damage = 1
    p.timer = 7
    p.thisTime = 0
    p.state = "Move" --later: Idle, Stay, Run, Sleep, Think, Dance :) 
    p.colect = {timer = 0, state = false}
    p.action = "rien"
    
    --p.currentImage = p.images[1]
    


    function p:update()
        --love.graphics.print("perso update " , 150, 200, 0, 3, 3)
        if p.colect.state == true then
            p.colect.timer = p.colect.timer + 0.01
            if p.colect.timer > 1 then p.colect.state = false p.size = 1 ColectNext(p) end
        end
        if p.action == "sneeze" then Sneeze(p) end
        p:Move()
        -- check colision/proxi with wall
        if p.x < minX then p.x = minX + 3 ColisionWall(p) p.dir = math.pi -  p.dir 
            elseif p.x > maxX then p.x = maxX - 3 ColisionWall(p) p.dir =  math.pi - p.dir
            elseif p.y < minY then p.y = minY + 3 ColisionWall(p) p.dir =  p.dir - math.pi
            elseif p.y > maxY then p.y = maxY - 3 ColisionWall(p) p.dir = math.pi * 2 - p.dir
                --message2 = "perso "..p.name.." angle "..p.dir
        end
        p.thisTime = p.thisTime + 0.005
        -- check colision with other perso
        -- check colision/proxi with other perso/player
    end

    function ColisionWall(p)
        --message2 = "BOOM! "..p.name.." colision with wall"
        bruitWall:play()
        if p.speed > 0.2 then p.speed = p.speed - 0.2 end
    end

    function ColisionPerso(p, p1)
        if p == Pink then p.speed = 0.5 p1.speed = p1.speed + 0.3
        elseif p1 == Pink then p1.speed = 0.5 p.speed = p.speed + 0.3 end
        if p1.speed > 3 then p1.speed = 3 end
        if p.speed > 3 then p.speed = 3 end

        bruitColision:play()
        love.timer.sleep(0.2)
        dir = (p.dir - p1.dir)/2
        p.dir = dir + math.pi
        p1.dir = math.pi - dir
        if p.dir == p1.dir then p.dir = p.dir + 0.5 end
        if p.x < p1.x then p.x = p.x - 3 p1.x = p1.x + 3
        else p.x = p.x + 3 p1.x = p1.x - 3 end
        if p.y < p1.y then p.y = p.y - 3 p1.y = p1.y + 3
        else p.y = p.y + 3 p1.y = p1.y - 3 end
        if p.speed > 0.2 then p.speed = p.speed - 0.2 end
        if p1.speed > 0.2 then p1.speed = p1.speed - 0.2 end
        --message2 = "BOOM! "
    end

    function ColisionPlayerPerso(p, p1)
        bruitColision:play()
        love.timer.sleep(0.2)
        dir = (p.x - p1.x)/(p.y - p1.y)
        p.dir = dir + math.pi/3
        --p1.dir = math.pi - dir
        --if p.dir == p1.dir then p.dir = p.dir + 0.5 end
        if p.x < p1.x then p.x = p.x - 3 p1.x = p1.x + 3
        else p.x = p.x + 3 p1.x = p1.x - 3 end
        if p.y < p1.y then p.y = p.y - 3 p1.y = p1.y + 3
        else p.y = p.y + 3 p1.y = p1.y - 3 end
        if p.speed > 0.2 then p.speed = p.speed - 0.2 end
    end

    function Action(p)
    end

    function Sneeze(p)
        if p.thisTime < 1 then if p.speed == p.lastSpeed then p.size = 3 bruit = false p.speed = 5 
            if bruit == false then bruitSneeze:play() bruit = true end end
        elseif p.thisTime < 2 then
            p.size = 1 
            p.speed = 5 
        elseif p.thisTime > 10 then 
            p.thisTime = 0
            p.speed = p.lastSpeed
            p.size = 1 
            bruit = false --reinit
        end 
        --message2 = p.size
 
    end


    function Dist(p1, p2) -- dist au carré pour simplicité
        return (p1.x - p2.x) * (p1.x - p2.x) + (p1.y - p2.y) * (p1.y - p2.y)
    end

    function p:draw()
        love.graphics.draw(self.image, self.x, self.y, 0, p.size, p.size)
        --love.graphics.print("perso drawn - perso" , 10, 200, 0, 2, 2)
        --love.graphics.print("pos(): "..self.position.x.." "..self.position.y, 300, 500, 0, 2, 2)
        --love.graphics.print(message2, 520, 550, 0, 1, 1)
    end

    function p:createAnimation(name, nframes)
        self.hasAnim = true
    end

    function p:Move()
        self.x = self.x + self.speed * math.cos(self.dir)
        self.y = self.y + self.speed * math.sin(self.dir)
    end

    --table.insert(persos, p) 

    return p
end

return perso