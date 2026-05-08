local World = require "ecs/world"
local Component = require "ecs/component"
local System = require "ecs/system"
local anim8 = require "lib.anim8"

function new_position_component(x, y)
    local position = Component.new("position")
    position.x = x
    position.y = y
    return position
end

function new_sprite_component(sprite)
    local spriteComponent = Component.new("sprite")
    spriteComponent.image = sprite
    return spriteComponent
    
end

function new_renderer_system()
    local renderer = System.new({"position", "sprite"})

    function renderer:load(entity) 
        print("Entity loaded into renderer system")
    end

    function renderer:draw(entity)
        local position = entity:getComponent("position")
        local sprite = entity:getComponent("sprite")
        love.graphics.draw(sprite.image, position.x, position.y)
    end

    return renderer
end

function love.load()
    print("Game loaded")
    screenWidth, screenHeight = love.graphics.getDimensions()

    love.graphics.setDefaultFilter("nearest", "nearest")

    player = {
        x = 400,
        y = 300,
        speed = 200,
        steppingTimer = 0,
        spriteSheet = love.graphics.newImage("assets/golem/stage-1-Sheet.png"),
    }

    footstepDuration = 1

    player.grid = anim8.newGrid(64, 112, player.spriteSheet:getWidth(), player.spriteSheet:getHeight())

    player.animations_idle = {}
    player.animations_walkLeft = {}
    player.animations_walkRight = {}

    player.animations_idle.down = anim8.newAnimation(player.grid('1-2', 1), footstepDuration)
    player.animations_idle.right = anim8.newAnimation(player.grid('1-2', 4), footstepDuration)
    player.animations_idle.left = anim8.newAnimation(player.grid('1-2', 7), footstepDuration)
    player.animations_idle.up = anim8.newAnimation(player.grid('1-2', 10), footstepDuration)

    player.animations_walkRight.down = anim8.newAnimation(player.grid('1-2', 2), footstepDuration)
    player.animations_walkRight.right = anim8.newAnimation(player.grid('1-2', 5), footstepDuration)
    player.animations_walkRight.left = anim8.newAnimation(player.grid('1-2', 8), footstepDuration)
    player.animations_walkRight.up = anim8.newAnimation(player.grid('1-2', 11), footstepDuration)

    player.animations_walkLeft.down = anim8.newAnimation(player.grid('1-2', 3), footstepDuration)
    player.animations_walkLeft.right = anim8.newAnimation(player.grid('1-2', 6), footstepDuration)
    player.animations_walkLeft.left = anim8.newAnimation(player.grid('1-2', 9), footstepDuration)
    player.animations_walkLeft.up = anim8.newAnimation(player.grid('1-2', 12), footstepDuration)

    player.currentDir = "down"
    player.state = player.animations_idle
    player.lastFoot = "left"
    player.currentAnim = player.animations_idle.down

    background = love.graphics.newImage("assets/map/tile-grama.png")

    movement = {
        x = 0,
        y = 0
    }

    World:register(new_renderer_system())

    World:create()
        :madd(new_position_component(100, 100))
        :madd(new_sprite_component(love.graphics.newImage("assets/enemies/melee-enemy.png")))

    local test = World:assemble{
        {new_position_component, 50, 50},
        {new_sprite_component, love.graphics.newImage("assets/enemies/melee-enemy.png")},
    }
end

function love.update(dt)
    World:update(dt)

    local isMoving = false

    if player.steppingTimer > footstepDuration then
        player.steppingTimer = 0
        movement.x = 0
        movement.y = 0
    elseif movement.x ~= 0 or movement.y ~= 0 then
        isMoving = true
        player.steppingTimer = player.steppingTimer + dt
    end

    local function changeFoot()
        if player.lastFoot == "left" then
            player.lastFoot = "right"
            player.state = player.animations_walkRight
        else
            player.lastFoot = "left"
            player.state = player.animations_walkLeft
        end
    end

    if love.mouse.isDown(1) and player.steppingTimer == 0 then
        local mouseX, mouseY = love.mouse.getPosition()
        local dx = mouseX - player.x
        local dy = mouseY - player.y
        local rotation = math.atan2(dy, dx)

        player.steppingTimer = player.steppingTimer + dt
        isMoving = true

        movement.x = math.cos(rotation) * player.speed * dt
        movement.y = math.sin(rotation) * player.speed * dt

        changeFoot()

        if math.abs(dx) > math.abs(dy) then
            if dx > 0 then
                player.currentDir = "right"
                player.currentAnim = player.state.right
            else
                player.currentDir = "left"
                player.currentAnim = player.state.left
            end
        else
            if dy > 0 then
                player.currentDir = "down"
                player.currentAnim = player.state.down
            else
                player.currentDir = "up"
                player.currentAnim = player.state.up
            end
        end
    end

    if isMoving == false then
        player.state = player.animations_idle
        if player.currentDir == "down" then
            player.currentAnim = player.state.down
        elseif player.currentDir == "right" then
            player.currentAnim = player.state.right
        elseif player.currentDir == "left" then
            player.currentAnim = player.state.left
        elseif player.currentDir == "up" then
            player.currentAnim = player.state.up
        end
    else
        player.x = player.x + movement.x
        player.y = player.y + movement.y
    end

    player.currentAnim:update(dt)
end

function love.draw()
    for i = 0, screenWidth, background:getWidth() do
        for j = 0, screenHeight, background:getHeight() do
            love.graphics.draw(background, i, j)
        end
    end
    
    World:draw()
    player.currentAnim:draw(player.spriteSheet, player.x, player.y, nil, nil, nil, 32, 56)
end