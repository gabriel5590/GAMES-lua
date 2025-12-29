local Enemy = {}
Enemy.__index = Enemy

function Enemy:new()
	local obj = {
		positionX = 200,
		positionY = 300,
		health = 5,
		velocidade = 80
	}
	obj.colisao = world:newBSGRectangleCollider(obj.positionX, obj.positionY, 40,100,10)
	obj.colisao:setFixedRotation(true)
	obj.colisao:setCollisionClass('Enemy')
	obj.anims = {}
	obj.anims.idle = {
		love.graphics.newImage('sprites/enemy/idle/1.png'),
		love.graphics.newImage('sprites/enemy/idle/2.png'),
		love.graphics.newImage('sprites/enemy/idle/3.png'),
		love.graphics.newImage('sprites/enemy/idle/4.png')
	}
	obj.frameAtual = 1
	obj.tempo = 0
	
	obj.anims.right = {
		love.graphics.newImage('sprites/enemy/run/1.png'),
		love.graphics.newImage('sprites/enemy/run/2.png'),
		love.graphics.newImage('sprites/enemy/run/3.png'),
		love.graphics.newImage('sprites/enemy/run/4.png'),
		love.graphics.newImage('sprites/enemy/run/5.png'),
		love.graphics.newImage('sprites/enemy/run/6.png'),
	}
	obj.frameAtual2 = 1
	obj.tempo2 = 0
	setmetatable(obj, Enemy)
	
	return obj
end

function anim(velocidade, anim, frame, tempo, dt, animacao)
	tempo = tempo + dt
	if tempo >= velocidade then
		tempo = 0
		frame = frame + 1
		if frame >= #animacao then
			frame = 1
		end
	end
	return frame,tempo
end

function Enemy:animacaoIDLE(dt)
	self.frameAtual, self.tempo  = anim(0.15, idle, enemy.frameAtual, self.tempo, dt, self.anims.idle)
end

function Enemy:animacaoRIGHT(dt)
	self.frameAtual2, self.tempo2 = anim(0.15, right, enemy.frameAtual2, self.tempo2, dt, self.anims.right)
end

function Enemy:movement(dt)
	local cx,cy = self.colisao:getPosition()
	local dx = player.positionX - cx
	local dy = player.positionY - cy
	distance = math.sqrt(dx * dx, dy * dy)
	seguindo = false
	if distance < 400 then
		local x = (dx / distance) * self.velocidade
		local y = (dy / distance) * self.velocidade
		self.colisao:setLinearVelocity(x, y)
		seguindo = true
		if distance < 55 then
			self.colisao:setLinearVelocity (0,0)
			seguindo = false
		end
	else 
		self.colisao:setLinearVelocity (0,0)
	end
	self.positionX, self.positionY = cx, cy
end


function Enemy:draw()
	local imgs = self.anims.idle[self.frameAtual]
	local img2 = self.anims.right[self.frameAtual2]
	local scale = 2
	if not seguindo then
		love.graphics.draw(self.anims.idle[self.frameAtual], self.positionX, self.positionY, 0, scale,scale, imgs:getWidth() / 2, imgs:getHeight() / 2)
	else
		love.graphics.draw(self.anims.right[self.frameAtual2], self.positionX, self.positionY, 0, scale,scale, img2:getWidth() / 2, img2:getHeight() / 2)
	end	
end

return Enemy
