lg=love.graphics


function love.load()
    require('lib.require')
    conf=require('config')

    playmat=require("lib.playmat")
    deep=require("lib.deep")

    shove=require('lib.shove')
    shove.setResolution(conf.gw,conf.gh,{fitMethod=conf.fit,renderMode=conf.rendermode})
    shove.setWindowMode(conf.ww,conf.wh,{resizable=true})
    shove.setScalingFilter(conf.filter)

    local baton=require("lib/baton")
    input=baton.new(conf.input)

    assets=require('lib.cargo').init('assets')

    fonts={
        monogram=assets.fonts.monogram.monogram(16),
        pixel=lg.newImageFont("assets/fonts/pixel/round_6x6.png",[==[ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+-=()[]{}<>/*:#%!?.,'"@&$ ]==],1)
    }
    lg.setFont(fonts.pixel)
    
    states=require.tree('states')

    gs=require('lib.hump.gamestate')
    gs.registerEvents()
    gs.switch(states.level)
end

function love.update(dt)
    input:update()
end

function love.draw()
    
end