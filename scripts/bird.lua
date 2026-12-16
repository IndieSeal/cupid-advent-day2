local Global = require('global')
local cupid = require("cupid")

local bird = { x = 50, w = 48, h = 48, vy = 0,
  jumpForce = -200, gravity = 350
}

local MAX_FALL_VELOCITY = 300

function bird.load()

end

function bird.update(dt)
  if Global.isRunning() == false then return end

  if cupid.input.pressed("jump") then bird.vy = bird.jumpForce end
  bird.vy = math.min(bird.vy + (bird.gravity * dt), MAX_FALL_VELOCITY)
  bird.y = bird.y + (bird.vy * dt)

  local yLimit = -bird.h/2
  if bird.y < yLimit then
    bird.y = yLimit
    bird.vy = 0
  end
  if bird.y > Global.SCREEN_H - bird.h then Global.setEnd() end
end

function bird.draw()
  love.graphics.setColor(1, 1, 1)
  love.graphics.rectangle("fill", bird.x, bird.y, bird.w, bird.h)
end

function bird.reset()
  bird.y = Global.SCREEN_H / 2
end

return bird
