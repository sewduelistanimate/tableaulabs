local LocalService = {}
LocalService.__index = LocalService

function LocalService.new(seed)
    return setmetatable({ state = seed or 65 }, LocalService)
end

function LocalService:build_resolver(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 65) % 997
    end
    return value
end

local obj = LocalService.new()
print(obj:build_resolver(65))

return LocalService
