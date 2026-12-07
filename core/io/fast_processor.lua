local SharedProcessor = {}
SharedProcessor.__index = SharedProcessor

function SharedProcessor.new(seed)
    return setmetatable({ state = seed or 26 }, SharedProcessor)
end

function SharedProcessor:load_adapter(count)
    local result = 0
    for i = 0, count - 1 do
        result = result + (self.state + i * 26) % 997
    end
    return result
end

local obj = SharedProcessor.new()
print(obj:load_adapter(26))

return SharedProcessor
