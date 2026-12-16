local cupid = require("cupid")
local Global = require("global")
local res = require("scripts.resources")
local bird = require("scripts.bird")
local gifts = require("scripts.gifts")
local obstacles = require('scripts.obstacles')

function love.load()
  cupid.input.bind("jump", { "space", "mouse:1"})

  Global.load()
  res.load()

  bird.load()
  obstacles.load()

  gifts.load()

  Global.setStart()

  res.music.base = love.audio.newSource('music/song.wav', 'stream')
  res.music.base:setLooping(true)
  res.music.base:play()
end

function love.update(dt)
  cupid.update(dt)
  Global.update(dt)

  if Global.isRunning() then res.music.base:setPitch(1)
  elseif Global.isStart() then res.music.base:setPitch(0.9)
  else res.music.base:setPitch(0.6) end

  if cupid.input.pressed("jump") and Global.isStart() then
    Global.setRunning()
  end

  if cupid.input.pressed("jump") and Global.isEnd() then
    Global.setStart()
  end

  bird.update(dt)
  obstacles.update(dt)

  gifts.update(dt)
end

function love.draw()
  love.graphics.clear(0.1, 0.1, 0.44)

  gifts.draw()
  bird.draw()
  obstacles.draw()

  love.graphics.setColor(1, 1, 1)

  love.graphics.setFont(res.fonts.pixel)
  if Global.isStart() then love.graphics.print("Press Space to start", Global.SCREEN_W/2 - 250, Global.SCREEN_H/2) end
  if Global.isEnd() then
    love.graphics.print("You lost!", Global.SCREEN_W/2 - 100, Global.SCREEN_H/2 - 30)
    love.graphics.print("Press Space to restart", Global.SCREEN_W/2 - 250, Global.SCREEN_H/2 + 30)
  end
  love.graphics.print("Highscore: " .. Global.highscore, 450, 10)
  love.graphics.print("Score: " .. Global.score, 550, 70)
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
