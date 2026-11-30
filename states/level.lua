local exp={}

function exp:enter()
    shove.createLayer("example")
    self.player=require("entity.player")
    self.player:init()
end

function exp:update(dt)
    self.player:update(dt)
end

function exp:draw()
    shove.beginDraw()
        shove.beginLayer("example")
            lg.print("Hello world!")
            self.player:draw()
        shove.endLayer()
    shove.endDraw()
end

return exp