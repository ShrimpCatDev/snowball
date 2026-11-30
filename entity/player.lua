local pl={}

function pl:init()
    self.x=conf.gw/2
    self.y=conf.gh/2
    self.rad=12
    self.dir=math.rad(90)
    self.speed=50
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
    lg.setColor(1,1,1,1)
    lg.circle("fill",self.x,self.y,self.rad)

    lg.setColor(0,0,1,1)

    local r=5
    local ro=self.rad+r-1
    local x=self.x-(math.sin(self.dir)*ro)
    local y=self.y-(math.cos(self.dir)*ro)
    lg.circle("fill",x,y,r)
end

return pl