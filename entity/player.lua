local pl={}

function pl:init()
    self.x=conf.gw/2
    self.y=conf.gh/2
    self.rad=12
    self.dir=math.rad(90)
    self.speed=50
    self.turnSpeed=math.rad(150)

    self.ax=700
end

function pl:update(dt)
    if input:down("right") then
        self.dir=self.dir-self.turnSpeed*dt
    end
    if input:down("left") then
        self.dir=self.dir+self.turnSpeed*dt
    end

    if input:down("up") then
        self.x=self.x+(math.sin(self.dir)*self.speed*dt)
        self.y=self.y+(math.cos(self.dir)*self.speed*dt)
    end
end

function pl:draw()
    lg.setColor(1,1,1,1)
    lg.circle("fill",self.x,self.y,self.rad)

    lg.setColor(0,0,1,1)

    local r=5
    local ro=self.rad+r
    local x=self.x-(math.sin(self.dir)*ro)
    local y=self.y-(math.cos(self.dir)*ro)
    lg.circle("fill",x,y,r)
end

return pl