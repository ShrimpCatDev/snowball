local pl={}

function pl:init(parent)
    self.parent=parent

    self.x=conf.gw/2
    self.y=conf.gh/2
    self.rad=6
    self.dir=math.rad(90)
    self.speed=70
    self.turnSpeed=math.rad(150)

    self.vx=0
    self.vy=0

    self.ax=300
    self.ay=self.ax

    self.friction=6
end

function pl:update(dt)
    if input:down("right") then
        self.dir=self.dir-self.turnSpeed*dt
    end
    if input:down("left") then
        self.dir=self.dir+self.turnSpeed*dt
    end

    if input:pressed("test") then
        self.rad=self.rad+1
    end

    local mx,my=0,0

    if input:down("up") then
        mx=(math.sin(self.dir)*self.speed*dt)
        my=(math.cos(self.dir)*self.speed*dt)
    end

    self.vx=self.vx+mx*self.ax*dt
    self.vx=self.vx*(1-math.min(dt*self.friction,1))
    self.vx=math.max(-self.speed,math.min(self.speed,self.vx))
    self.x=self.x+self.vx*dt

    self.vy=self.vy+my*self.ay*dt
    self.vy=self.vy*(1-math.min(dt*self.friction,1))
    self.vy=math.max(-self.speed,math.min(self.speed,self.vy))
    self.y=self.y+self.vy*dt
end

function pl:draw()
    self.parent.layer:queue(math.floor(self.y+self.parent.layerOffset),function()
        lg.setColor(1,1,1,1)
        lg.circle("fill",self.x,self.y,self.rad)
    end)

    local r=5
    local ro=self.rad+r-1
    local x=self.x-(math.sin(self.dir)*ro)
    local y=self.y-(math.cos(self.dir)*ro)*0.7
    self.parent.layer:queue(math.floor(y+self.parent.layerOffset),function()
        lg.setColor(0.1,0.5,1)
        lg.circle("fill",x,y+3,r)
    end)
end

return pl