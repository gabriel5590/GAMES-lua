local Nuvems = {}
Nuvems.Nuvem1 = {}
Nuvems.Nuvem1.__index = Nuvems.Nuvem1

Nuvems.Nuvem2 = {}
Nuvems.Nuvem2.__index = Nuvems.Nuvem2


function Nuvems.Nuvem1:new()
	local obj = {
		sprite  = love.graphics.newImage('sprites/nuvems/nuvem1.png'),
		posicaoX = 0,
		posicaoY = 0,
		velocidade = 90 
	}
	setmetatable(obj, Nuvems.Nuvem1)
	return obj 
end


function Nuvems.Nuvem2:new()
		local obj = {
		sprite = love.graphics.newImage('sprites/nuvems/nuvem2.png'),
		posicaoX = 0,
		posicaoY = 0,
		velocidade = 50
	}
	setmetatable(obj, Nuvems.Nuvem2)
	return obj

end


function MoverNuvems(nuvem, velocidade, dt)
	nuvem.posicaoX = nuvem.posicaoX - velocidade * dt
	if nuvem.posicaoX < -100 then
		nuvem.posicaoX = 1280
		nuvem.posicaoY = math.random(0, 200)
	end
end


function Nuvems.Nuvem1:mover(dt)
	MoverNuvems(nuvem1, 90, dt)
end

function Nuvems.Nuvem2:mover(dt)
	MoverNuvems(nuvem2, 150, dt)
end

function Nuvems.Nuvem1:draw()
	love.graphics.draw(self.sprite, self.posicaoX, self.posicaoY)

end

function Nuvems.Nuvem2:draw()
	love.graphics.draw(self.sprite, self.posicaoX, self.posicaoY)

end


return Nuvems
