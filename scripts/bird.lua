local Global = require('global')
local cupid = require("cupid")
local res = require('scripts.resources')

local BASE_X = 50
local bird = { x = BASE_X, w = 64, h = 64, vy = 0,
  jumpForce = -200, gravity = 350,
  angle = 0, rotationV = 0.1, colBox = {}
}

local MAX_FALL_VELOCITY = 300

local explosionParticles = {}
function createExplosionParticles()
  local particles = {}
  particles.ps = love.graphics.newParticleSystem(res.images.explosionPS)
  particles.ps:setParticleLifetime(0.25, 0.7)
  particles.ps:setSpeed(80, 260)
  particles.ps:setSpread(math.pi * 2)
  particles.ps:setLinearDamping(3, 6)
  particles.ps:setSizes(1.5, 0.6, 0.1)
  particles.ps:setColors(1, 1, 0.85, 1, 1, 0.55, 0.1, 0.9,
                0.25, 0.22, 0.22, 0.4, 0.1, 0.1, 0.1, 0)
  particles.ps:emit(30)

  particles.x = bird.x + 20
  particles.y = bird.y + 40
  table.insert(explosionParticles, particles)
end

function bird.load()
  res.images.santa = cupid.sprite('sprites/santa.png')
  res.images.explosionPS = love.graphics.newImage('sprites/explosionPS.png')

  res.sounds.explosion = love.audio.newSource('sfx/explosion.wav', 'static')
  res.sounds.explosion:setVolume(0.1)
end

function bird.update(dt)
  for _, particle in ipairs(explosionParticles) do
    particle.ps:update(dt)
  end

  if Global.isRunning() and cupid.input.pressed("jump") then
    bird.vy = bird.jumpForce
    createExplosionParticles()
    res.play(res.sounds.explosion)
  end

  if Global.isStart() then return end
  bird.vy = math.min(bird.vy + (bird.gravity * dt), MAX_FALL_VELOCITY)
  bird.y = bird.y + (bird.vy * dt)

  bird.angle = (bird.angle + (math.abs(bird.vy) * bird.rotationV * dt))%360

  if Global.isRunning() == false then
    bird.x = bird.x + bird.gravity * dt
    return
  end
  local yLimit = -bird.h/2
  if bird.y < yLimit then
    bird.y = yLimit
    bird.vy = 0
  end

  bird.colBox.w = bird.w * 0.75
  bird.colBox.h = bird.h * 0.75
  bird.colBox.x = bird.x + (bird.w - bird.colBox.w)/2
  bird.colBox.y = bird.y + (bird.h - bird.colBox.h)/2

  if bird.y > Global.SCREEN_H - bird.h then Global.setEnd() end
end

function bird.draw()
  res.draw(res.images.santa, bird, true)

  for _, particle in ipairs(explosionParticles) do
    love.graphics.draw(particle.ps, particle.x, particle.y)
  end
end

function bird.reset()
  bird.x = BASE_X
  bird.y = Global.SCREEN_H / 2
  bird.angle = 0
end

return bird
