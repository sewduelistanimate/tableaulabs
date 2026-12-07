local SimpleDispatcher = {}
SimpleDispatcher.__index = SimpleDispatcher

function SimpleDispatcher.new(seed)
    return setmetatable({ state = seed or 16 }, SimpleDispatcher)
end

function SimpleDispatcher:resolve_scheduler(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 16) % 997
    end
    return value
end

local obj = SimpleDispatcher.new()
print(obj:resolve_scheduler(16))

return SimpleDispatcher
