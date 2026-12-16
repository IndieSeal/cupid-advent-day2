local SCREEN_W = love.graphics.getWidth()
local SCREEN_H = love.graphics.getHeight()

local global = {
  -- 'start', 'running', 'end'
  gameState = 'start',
  SCREEN_W = SCREEN_W, SCREEN_H = SCREEN_H
}

return global
