return {
    new = function(requiredComponents)
        assert(type(requiredComponents) == 'table')
        local system = {
            requiredComponents = requiredComponents,
        }

        function system:matches(entity)
            for i = 1, #self.requiredComponents do
                if entity:getComponent(self.requiredComponents[i]) == nil then
                    return false
                end
            end
            return true
        end

        function system:load(entity) end
        function system:update(dt, entity) end
        function system:draw(entity) end
        function system:ui_draw(entity) end
        function system:remove(entity) end

        return system
    end
}