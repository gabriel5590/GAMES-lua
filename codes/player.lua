local Player = {}
Player.__index = Player

function Player:new()

	-- obj player
	
	local obj = {
		positionX = 450,
		positionY = 200,
		velocity = 200,
		jump = true,
		vida = 10 
	}
	
	-- colisao do player
	
	obj.collision = world:newBSGRectangleCollider(obj.positionX, obj.positionY, 40,50,10)
	
	obj.collision:setFixedRotation(true)
	obj.collision:setCollisionClass('Player')
	
	-- animacoes do player 
	
	obj.anims = {}
	
	obj.anims.idle = {
		love.graphics.newImage('sprites/player/idle/1.png'),
		love.graphics.newImage('sprites/player/idle/2.png'),
		love.graphics.newImage('sprites/player/idle/3.png'),
		love.graphics.newImage('sprites/player/idle/4.png'),
		love.graphics.newImage('sprites/player/idle/5.png')
	}
	
	obj.anims.right = {
		love.graphics.newImage('sprites/player/run/1.png'),
		love.graphics.newImage('sprites/player/run/2.png'),
		love.graphics.newImage('sprites/player/run/3.png'),
		love.graphics.newImage('sprites/player/run/4.png'),
		love.graphics.newImage('sprites/player/run/5.png'),
		love.graphics.newImage('sprites/player/run/6.png')
	
	}
	obj.frameAtual = 1
	obj.velocidadeAnim = 0.15
	obj.tempoAnim = 0
	
	setmetatable(obj, Player)
	return obj
end

function Player:animacao(dt)
	self.tempoAnim = self.tempoAnim + dt
	if self.tempoAnim >= self.velocidadeAnim then
		self.tempoAnim = 0
		self.frameAtual = self.frameAtual + 1
		if self.frameAtual >= #self.anims.idle then
			self.frameAtual = 1
		end	
	end
end

function Player:movement()
	local vx = 0
	local vy = 0
	scalex = 2.5 -- scala x  do personagem do draw (2 --> normal -2 --> invertido eixo x) o mesmo para o scale y
	playerMoving = false
	if love.keyboard.isDown('d', 'right') then
		vx = player.velocity 
		
		playerMoving = true
	end

	if love.keyboard.isDown('a', 'left') then
		vx = player.velocity * -1
		playerMoving = true
		scalex = -2.5
	end
	
	
	local _, y = player.collision:getLinearVelocity()
	player.collision:setLinearVelocity(vx, y) -- aqui adiciona a velocidade linear
	cx, cy = player.collision:getPosition()  -- aqui pega a posicao do collider 
	
	player.positionX = cx  -- aqui define a posicao x do player na posicao do collider 
	player.positionY = cy  -- aqui define a posicao y do player na posicao do collider 
	
	if math.abs(y) < 1 then
		player.jump = true
	end
end


function Player:draw()
	local img = self.anims.idle[self.frameAtual]
	local scaley = 2.5
	if not playerMoving then
		love.graphics.draw(self.anims.idle[self.frameAtual], self.positionX, self.positionY,0,scalex,scaley,img:getWidth() / 2, img:getHeight() / 2 )	
	else
		love.graphics.draw(self.anims.right[self.frameAtual], self.positionX, self.positionY,0,scalex,scaley,img:getWidth() / 2, img:getHeight() / 2 )
	end
end


return Player
