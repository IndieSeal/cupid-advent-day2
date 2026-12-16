local cupid = require("cupid")

-- 'start', 'running', 'end'
local gameState = 'start'

local global = {
  score = 0, highscore = 0,
  time = 0, deltaTime = 0,
  SCREEN_W = love.graphics.getWidth(), SCREEN_H = love.graphics.getHeight()
}

function global.increaseScore(amount)
  global.score = global.score + amount
  if global.score > global.highscore then
    global.highscore = global.score
    cupid.save('highscore', global.highscore)
  end
end

function global.load()
  local res = require("scripts.resources")

  global.highscore = cupid.load('highscore', 0)
  res.sounds.lose = love.audio.newSource('sfx/lose.wav', 'static')
end

function global.update(dt)
  global.time = global.time + dt
  global.deltaTime = dt
end

function global.reset()
  global.score = 0
end

function global.setStart()
  local bird = require("scripts.bird")
  local gifts = require("scripts.gifts")
  local obstacles = require('scripts.obstacles')

  gameState = 'start'
  global.reset()
  gifts.reset()
  obstacles.reset()
  bird.reset()
end

function global.setRunning() gameState = 'running' end
function global.setEnd()
  local res = require("scripts.resources")

  gameState = 'end'
  res.play(res.sounds.lose)
end

function global.isStart() return gameState == 'start' end
function global.isRunning() return gameState == 'running' end
function global.isEnd() return gameState == 'end' end

return global
