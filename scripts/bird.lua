local Global = require('global')
local cupid = require("cupid")

local bird = { vy = 0 }

local MAX_FALL_VELOCITY = 300

function bird.load()
  bird.x = 50
  bird.y = Global.SCREEN_H / 2
  bird.jumpForce = -200
  bird.gravity = 350
end

function bird.update(dt)
  if cupid.input.pressed("jump") then bird.vy = bird.jumpForce end

  bird.vy = math.min(bird.vy + (bird.gravity * dt), MAX_FALL_VELOCITY)
  bird.y = bird.y + (bird.vy * dt)
end

function bird.draw()
  love.graphics.setColor(1, 1, 1)
  love.graphics.circle("fill", bird.x, bird.y, 24)

end

return bird
