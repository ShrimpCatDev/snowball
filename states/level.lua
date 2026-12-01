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
end

function exp:update(dt)
    self.player:update(dt)

    local x,y=self.player.x-conf.gw/2,self.player.y-conf.gh/2
    self.camera.x,self.camera.y=x,y
end

function exp:draw()
    shove.beginDraw()
        shove.beginLayer("example")
            lg.push()
            lg.translate(-self.camera.x,-self.camera.y)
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

                lg.setColor(1,1,1,1)
                self.player:draw()

                self.layer:draw()
            lg.pop()
        shove.endLayer()
    shove.endDraw()
end

return exp