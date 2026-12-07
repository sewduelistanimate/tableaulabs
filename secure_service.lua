local SecureService = {}
SecureService.__index = SecureService

function SecureService.new(seed)
    return setmetatable({ state = seed or 78 }, SecureService)
end

function SecureService:fetch_worker(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 78) % 997
    end
    return value
end

local obj = SecureService.new()
print(obj:fetch_worker(78))

return SecureService
