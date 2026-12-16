local Global = require('global')
local cupid = require('cupid')
local bird = require('scripts.bird')
local res = require('scripts.resources')

local obstacles = { speed = 200, pipes = {} }

local timer = 0

function obstacles.createNew()
  local variation = love.math.random(obstacles.MIN_VARIATION, obstacles.MAX_VARIATION)
  if love.math.random() < 0.5 then variation = -variation end

  local pipe = { gap = obstacles.gap, top = {}, bottom = {} }
  local pipeSize = pipe.gap / 2

  local minY = obstacles.MARGIN + pipeSize
  local maxY = obstacles.MAX_Y - pipeSize

  pipe.x = Global.SCREEN_W
  pipe.y = math.max(minY, math.min(maxY, obstacles.y + variation))
  pipe.w = 80
  pipe.h = Global.SCREEN_H
  pipe.point = true

  -- Pipe Top
  pipe.top.x = pipe.x
  pipe.top.y = 0
  pipe.top.w = pipe.w
  pipe.top.h = pipe.y - pipeSize

  -- Pipe Bottom
  local posYBottom = pipe.y + pipeSize
  pipe.bottom.x = pipe.x
  pipe.bottom.y = posYBottom
  pipe.bottom.w = pipe.w
  pipe.bottom.h = Global.SCREEN_H - posYBottom

  obstacles.y = pipe.y

  table.insert(obstacles.pipes, pipe)
end

function obstacles.load()
  obstacles.MARGIN = 50
  obstacles.MAX_Y = Global.SCREEN_H - obstacles.MARGIN
  obstacles.MIN_VARIATION = 75
  obstacles.MAX_VARIATION = 250
  obstacles.y = Global.SCREEN_H / 2

  res.images.grinch = love.graphics.newImage('sprites/grinchHand.png')
  res.images.chimney = love.graphics.newImage('sprites/chimney.png')

  -- Would be cool to make the gap smaller as the game goes
  obstacles.gap = 192
end

function obstacles.update(dt)
  if Global.isRunning() == false then return end

  for i = #obstacles.pipes, 1, -1 do
    local pipe = obstacles.pipes[i]
    if cupid.overlaps(pipe.top, bird.colBox) or cupid.overlaps(pipe.bottom, bird.colBox) then
      Global.setEnd()
    end

    pipe.x = pipe.x - (obstacles.speed * dt)
    pipe.top.x = pipe.x
    pipe.bottom.x = pipe.x

    if bird.x >= pipe.x + pipe.w and pipe.point == true then
      pipe.point = false
      Global.increaseScore(1)
    end

    if pipe.x <= -pipe.w then table.remove(obstacles.pipes, i) end
  end

  timer = timer - dt
  if timer <= 0 then
    obstacles.createNew()
    timer = 2
  end
end

function obstacles.draw()
  for _, pipe in ipairs(obstacles.pipes) do
    love.graphics.setColor(0, 1, 0)

    -- Top
    --love.graphics.rectangle('fill', pipe.top.x, pipe.top.y, pipe.top.w, pipe.top.h)
    res.draw(res.images.grinch, pipe.top, true)
    -- Bottom
    res.draw(res.images.chimney, pipe.bottom, true)
    --love.graphics.rectangle('fill', pipe.bottom.x, pipe.bottom.y, pipe.bottom.w, pipe.bottom.h)
  end
end

function obstacles.reset()
  obstacles.pipes = {}

  timer = 0
end

return obstacles
