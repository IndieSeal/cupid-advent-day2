local cupid = require("cupid")
local bird = require("scripts.bird")

function love.load()
  cupid.input.bind("jump", { "space", "mouse:1"})

  bird.load()
end

function love.update(dt)
  cupid.update(dt)
  bird.update(dt)
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  bird.draw()

  love.graphics.setColor(1, 1, 1)
  love.graphics.print("Press Space to jump", 10, 10)
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
