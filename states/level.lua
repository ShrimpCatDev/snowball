local exp={}

function exp:enter()
    shove.createLayer("example")
    self.layer=deep:new()

    self.player=require("entity.player")
    self.player:init(self)
    self.camera={
        x=0,y=0
    }

    self.layerOffset=5000

    self.cam=playmat.newCamera(conf.gw,conf.gh)
    self.cam:setPosition(conf.gw/2,conf.gh/2)
    self.cam:setZoom(conf.gw/2)

    self.mat=lg.newCanvas(conf.gw,conf.gh)

    self.render=lg.newCanvas(conf.gw,conf.gh)

    self.tree=lg.newImage("assets/sprites/tree.png")
end

function exp:update(dt)
    self.player:update(dt)

    local x,y=self.player.x-conf.gw/2,self.player.y-conf.gh/2
    self.camera.x,self.camera.y=x,y

    local r=5
    local ro=self.player.rad+r-1
    local x=self.player.px-(math.sin(self.player.dir)*ro)
    local y=self.player.py-(math.cos(self.player.dir)*ro)

    self.cam:setRotation(math.atan2(self.player.py-y,self.player.px-x))
    self.cam:setPosition(x,y)
end

function exp:draw()
    shove.beginDraw()
        lg.setCanvas(self.mat)
            local colors={
                {0.1,0.1,0.1},
                {0.2,0.2,0.2}
            }

            for x=0,conf.gw/8-1 do
                for y=0,conf.gh/8-1 do
                    lg.setColor(colors[((x+y)%2)+1])
                    lg.rectangle("fill",x*8,y*8,8,8)
                end
            end
        lg.setCanvas(self.render)
            lg.clear()
            lg.setColor(1,1,1,1)
            playmat.drawPlane(self.cam,self.mat)
            playmat.placeSprite(self.cam,self.tree,16,16,0,self.tree:getWidth(),self.tree:getHeight())

            self.player:draw()

            playmat.renderSprites(self.cam)
        lg.setCanvas()

        shove.beginLayer("example")
            --lg.push()
            --lg.translate(-self.camera.x,-self.camera.y)
                

                --lg.setColor(1,1,1,1)
                --self.player:draw()

                --self.layer:draw()
           -- lg.pop()
            lg.setColor(1,1,1,1)
            lg.draw(self.render)
           
        shove.endLayer()
    shove.endDraw()

    
end

return exp