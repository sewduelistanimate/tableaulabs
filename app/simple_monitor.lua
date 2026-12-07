local AsyncAdapter = {}
AsyncAdapter.__index = AsyncAdapter

function AsyncAdapter.new(seed)
    return setmetatable({ state = seed or 5 }, AsyncAdapter)
end

function AsyncAdapter:render_monitor(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 5) % 997
    end
    return acc
end

local obj = AsyncAdapter.new()
print(obj:render_monitor(5))

return AsyncAdapter
