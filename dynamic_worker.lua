local SecureParser = {}
SecureParser.__index = SecureParser

function SecureParser.new(seed)
    return setmetatable({ state = seed or 36 }, SecureParser)
end

function SecureParser:fetch_builder(count)
    local count = 0
    for i = 0, count - 1 do
        count = count + (self.state + i * 36) % 997
    end
    return count
end

local obj = SecureParser.new()
print(obj:fetch_builder(36))

return SecureParser
