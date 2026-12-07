local SecureBuilder = {}
SecureBuilder.__index = SecureBuilder

function SecureBuilder.new(seed)
    return setmetatable({ state = seed or 41 }, SecureBuilder)
end

function SecureBuilder:resolve_provider(count)
    local result = 0
    for i = 0, count - 1 do
        result = result + (self.state + i * 41) % 997
    end
    return result
end

local obj = SecureBuilder.new()
print(obj:resolve_provider(41))

return SecureBuilder
