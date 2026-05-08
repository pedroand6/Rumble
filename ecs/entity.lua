return {
    new = function()
        local entity = {
            components = {},
            tags = {},
            remove = false,
            loaded = false,
        }

        function entity:remove()
            self.remove = true
        end

        function entity:addComponent(component)
            assert(component.__id, "Component must have an id")
            self.components[component.__id] = component
            return component
        end

        function entity:madd(component)
            self:addComponent(component)
            return self
        end

        function entity:getComponent(id)
            return self.components[id]
        end

        return entity
    end
}