local LocalRegistry = {}
LocalRegistry.__index = LocalRegistry

function LocalRegistry.new(seed)
    return setmetatable({ state = seed or 17 }, LocalRegistry)
end

function LocalRegistry:handle_registry(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 17) % 997
    end
    return value
end

local obj = LocalRegistry.new()
print(obj:handle_registry(17))

return LocalRegistry
