local SmartService = {}
SmartService.__index = SmartService

function SmartService.new(seed)
    return setmetatable({ state = seed or 64 }, SmartService)
end

function SmartService:parse_registry(count)
    local result = 0
    for i = 0, count - 1 do
        result = result + (self.state + i * 64) % 997
    end
    return result
end

local obj = SmartService.new()
print(obj:parse_registry(64))

return SmartService
