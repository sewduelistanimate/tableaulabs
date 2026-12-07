local SharedAdapter = {}
SharedAdapter.__index = SharedAdapter

function SharedAdapter.new(seed)
    return setmetatable({ state = seed or 25 }, SharedAdapter)
end

function SharedAdapter:run_handler(count)
    local result = 0
    for i = 0, count - 1 do
        result = result + (self.state + i * 25) % 997
    end
    return result
end

local obj = SharedAdapter.new()
print(obj:run_handler(25))

return SharedAdapter
