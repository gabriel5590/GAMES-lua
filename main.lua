local  Player = require 'codes/player'
local Enemy = require 'codes/enemy'
local Nuvems = require 'codes/nuvems'
local wf = require 'requires/windfield'
local sti = require 'requires/sti'

function love.load()
	-- mundo
	mundo = sti('mapa/mapa.lua')
	world = wf.newWorld(0,800, true)
	love.graphics.setDefaultFilter('nearest', 'nearest')
	
	-- jogador
	world:addCollisionClass('Player')
	player = Player:new()
	
	-- inimigo
	world:addCollisionClass('Enemy')
	enemy = Enemy:new()
	-- nuvems
	nuvem1 = Nuvems.Nuvem1:new()
	nuvem2 = Nuvems.Nuvem2:new()
	
	-- colisoes 
	
	local walls = {}
	if mundo.layers['Wall'] then
		for i, obj in pairs(mundo.layers['Wall'].objects) do
			local wall = world:newRectangleCollider(obj.x, obj.y, obj.width, obj.height)
			wall:setType('static')
			table.insert(walls, wall)
		end
	end
	
end

function love.update(dt)
	-- mundo
	world:update(dt)
	
	-- player
	
	player:animacao(dt)
	player:movement()
	
	-- inimgo

	enemy:movement(dt)
	enemy:animacaoIDLE(dt)
	enemy:animacaoRIGHT(dt)
	
	--nuvems
	
	nuvem1:mover(dt)
	nuvem2:mover(dt)
end


function love.draw()
	-- draw world
	mundo:drawLayer(mundo.layers["Tile Layer 1"])
	
	-- draw player and enemy
	
	player:draw()
	enemy:draw()
	
	-- draw nuvems
	
	nuvem1:draw()
	nuvem2:draw()
	
	world:draw()
	local vida = string.format("vida do player: %d", player.vida)
	local distancia = string.format("distancia do player: %d", distance)
	love.graphics.print(vida,0, 0, 0, 2)
	love.graphics.print(distancia,0, 50, 0, 2)
end
