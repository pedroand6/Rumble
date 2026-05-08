local Entity = require "ecs/entity"

local World = {
    entities = {},
    systems = {},
}

function World:register(system)
    table.insert(self.systems, system)
end

function World:getAllWith(types)
    local matchingEntities = {}
    for i = 1, #self.entities do
        local entity = self.entities[i]
        local matches = true
        for j = 1, #types do
            if entity:getComponent(types[j]) == nil then
                matches = false
                break
            end
        end

        if matches then
            table.insert(matchingEntities, entity)
        end
    end

    return matchingEntities
end

function World:assemble(components)
    local entity = self:create()
    for i, component in ipairs(components) do
        assert(type(component) == 'table', "World:assemble expects a table of tables")
        assert(#component > 0, "Component table cannot be empty")
        local fn = component[1]
        assert(type(fn) == 'function', "First element of component table must be a function")

        if #component == 1 then
            entity:addComponent(fn())
        else
            local args = {}
            for i = 2, #component do
                table.insert(args, component[i])
            end
            entity:addComponent(fn(unpack(args)))
        end
    end
    return entity
end

function World:create(entity)
    local entity = Entity.new()
    table.insert(self.entities, entity)
    return entity
end

function World:update(dt)
    for i = #self.entities, 1, -1 do
        local entity = self.entities[i]
        if entity.remove == true then
            for i, system in ipairs(self.systems) do
                if system:matches(entity) then
                    system:remove(entity)
                end
            end

            table.remove(self.entities, i)
        else
            for i, system in ipairs(self.systems) do
                if system:matches(entity) then
                    if entity.loaded == false then
                        system:load(entity)
                    end

                    system:update(dt, entity)
                end
            end
            entity.loaded = true
        end
    end
end

function World:draw()
    for i = 1, #self.entities do
        local entity = self.entities[i]
        for i, system in ipairs(self.systems) do
            if system:matches(entity) then
                system:draw(entity)
            end
        end
    end
end

return World