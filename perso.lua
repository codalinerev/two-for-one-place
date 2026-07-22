local perso = {}

persos = {}
test = "Alors, ça fonctionne?"

--anim = require("animation")
perso.anim = anim
maxX = 400
maxY = 400
minX = 20
minY = 20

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
    p.state = "Move" --later: Idle, Stay, Run, Sleep, Think, Dance :) 
    p.colect = {timer = 0, state = false}
    
    --p.currentImage = p.images[1]
    


    function p:update()
        --love.graphics.print("perso update " , 150, 200, 0, 3, 3)
        if p.colect.state == true then
            p.colect.timer = p.colect.timer + 0.01
            if p.colect.timer > 1 then p.colect.state = false p.size = 1 ColectNext(p) end
        end
        p:Move()
        -- check colision/proxi with wall
        if p.x < minX then Colision(p, "left wall") p.dir = math.pi -  p.dir
            elseif p.x > maxX then Colision(p, "right wall") p.dir =  math.pi - p.dir
            elseif p.y < minY then Colision(p, "up wall") p.dir =  p.dir - math.pi
            elseif p.y > maxY then Colision(p, "bottom wall") p.dir = math.pi * 2 - p.dir
                message2 = "perso "..p.name.." angle "..p.dir
        end
        -- check colision with other perso
        -- check colision/proxi with other perso/player
    end

    function Colision(p, text)
        message2 = "BOOM! "..p.name.." colision with "..text
        --p.speed = 0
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