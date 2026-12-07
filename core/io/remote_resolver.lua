local SecureProvider = {}
SecureProvider.__index = SecureProvider

function SecureProvider.new(seed)
    return setmetatable({ state = seed or 7 }, SecureProvider)
end

function SecureProvider:sync_processor(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 7) % 997
    end
    return value
end

local obj = SecureProvider.new()
print(obj:sync_processor(7))

return SecureProvider
