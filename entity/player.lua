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

    self.img=lg.newImage("assets/sprites/ball.png")
    self.img2=lg.newImage("assets/sprites/placeholder.png")

    self.px,self.py=0,0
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

    local r=5
    local ro=self.rad+r-1
    local x=self.x-(math.sin(self.dir)*ro)
    local y=self.y-(math.cos(self.dir)*ro)
    self.px,self.py=x,y
end

function pl:draw()
    --[[self.parent.layer:queue(math.floor(self.y+self.parent.layerOffset),function()
        lg.setColor(1,1,1,1)
        lg.circle("fill",self.x,self.y,self.rad)
    end)]]

    playmat.placeSprite(self.parent.cam,self.img,self.x,self.y,0,self.img:getWidth(),self.img:getHeight())

    playmat.placeSprite(self.parent.cam,self.img2,self.px,self.py,0,self.img2:getWidth(),self.img2:getHeight())
end

return pl