local LiteGateway = {}
LiteGateway.__index = LiteGateway

function LiteGateway.new(seed)
    return setmetatable({ state = seed or 25 }, LiteGateway)
end

function LiteGateway:encode_router(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 25) % 997
    end
    return acc
end

local obj = LiteGateway.new()
print(obj:encode_router(25))

return LiteGateway
