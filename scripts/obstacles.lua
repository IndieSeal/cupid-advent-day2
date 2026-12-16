local Global = require('global')

local obstacles = { speed = 200, pipes = {} }

local timer = 2

function obstacles.createNew()
  local variation = love.math.random(obstacles.MIN_VARIATION, obstacles.MAX_VARIATION)
  if love.math.random() < 0.5 then variation = -variation end

  local pipe = {}
  pipe.x = Global.SCREEN_W - 80
  pipe.gap = obstacles.gap
  local pipeSize = pipe.gap/2

  local minY = obstacles.MARGIN + pipeSize
  local maxY = obstacles.MAX_Y - pipeSize
  pipe.y = math.max(minY, math.min(maxY, obstacles.y + variation))

  obstacles.y = pipe.y
  print(pipe.y)

  table.insert(obstacles.pipes, pipe)
end

function obstacles.load()
  obstacles.MARGIN = 50
  obstacles.MAX_Y = Global.SCREEN_H - obstacles.MARGIN
  obstacles.MIN_VARIATION = 75
  obstacles.MAX_VARIATION = 250
  obstacles.y = Global.SCREEN_H / 2

  -- Would be cool to make the gap smaller as the game goes
  obstacles.gap = 192

  obstacles.createNew()
end

function obstacles.update(dt)
  for _, pipe in ipairs(obstacles.pipes) do
    pipe.x = pipe.x - (obstacles.speed * dt)
  end

  timer = timer - dt
  if timer <= 0 then
    obstacles.createNew()
    timer = 3
  end
end

function obstacles.draw()
  for _, pipe in ipairs(obstacles.pipes) do
    love.graphics.setColor(0, 1, 0)

    -- Bottom
    local posYBottom = pipe.y + pipe.gap / 2
    love.graphics.rectangle('fill', pipe.x, posYBottom, 80, Global.SCREEN_H - posYBottom)
    -- Top
    love.graphics.rectangle('fill', pipe.x, 0, 80, pipe.y - pipe.gap / 2)

    love.graphics.circle('fill', pipe.x, pipe.y, 2)
  end
end

return obstacles
