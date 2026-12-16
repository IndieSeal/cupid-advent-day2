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

  bird.reset()
end

function love.update(dt)
  cupid.update(dt)
  Global.update(dt)

  bird.update(dt)
  obstacles.update(dt)

  gifts.update(dt)
end

function love.draw()
  bird.draw()
  obstacles.draw()

  gifts.draw()

  love.graphics.setColor(1, 1, 1)

  love.graphics.print("Press Space to jump", 10, 10)
  love.graphics.print("Score: " .. Global.score, 600, 10)
  love.graphics.print("Highscore: " .. Global.highscore, 700, 10)
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
