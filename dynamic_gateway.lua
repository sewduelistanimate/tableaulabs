local HybridGateway = {}
HybridGateway.__index = HybridGateway

function HybridGateway.new(seed)
    return setmetatable({ state = seed or 54 }, HybridGateway)
end

function HybridGateway:dispatch_builder(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 54) % 997
    end
    return value
end

local obj = HybridGateway.new()
print(obj:dispatch_builder(54))

return HybridGateway
