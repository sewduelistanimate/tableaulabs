local HybridManager = {}
HybridManager.__index = HybridManager

function HybridManager.new(seed)
    return setmetatable({ state = seed or 67 }, HybridManager)
end

function HybridManager:compute_engine(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 67) % 997
    end
    return acc
end

local obj = HybridManager.new()
print(obj:compute_engine(67))

return HybridManager
