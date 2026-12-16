local Global = require('global')
local cupid = require("cupid")
local res = require('scripts.resources')
local bird = require('scripts.bird')

local gifts = { timer = 0, giftDelay = 5, entities = {} }

function createGift()
  local gift = {}

  gift.x = love.math.random(Global.SCREEN_W/2, Global.SCREEN_W)
  gift.w = 48
  gift.h = 48
  gift.y = -gift.h
  gift.speed = love.math.random(150, 200)

  table.insert(gifts.entities, gift)
end

function gifts.load()
  res.images.gift = love.graphics.newImage('sprites/gift.png')
  res.sounds.gift = love.audio.newSource('sfx/gift_pickup.wav', 'static')
end

function gifts.update(dt)
  if Global.isRunning() == false then return end

  gifts.timer = gifts.timer - dt
  if gifts.timer <= 0 then
    gifts.timer = love.math.random(gifts.giftDelay -1, gifts.giftDelay +1)
    createGift()
  end

  for i = #gifts.entities, 1, -1 do
    local gift = gifts.entities[i]
    gift.x = gift.x - gift.speed * dt
    gift.y = gift.y + gift.speed * 0.5 * dt

    if cupid.overlaps(gift, bird) then
      Global.increaseScore(3)
      res.play(res.sounds.gift)
      table.remove(gifts.entities, i)
    end
  end
end

function gifts.draw()
  for _, gift in ipairs(gifts.entities) do
    res.draw(res.images.gift, gift, true)
  end
end

function gifts.reset()
  gifts.timer = gifts.giftDelay
  gifts.entities = {}
end

return gifts
