local SharedSession = {}
SharedSession.__index = SharedSession

function SharedSession.new(seed)
    return setmetatable({ state = seed or 83 }, SharedSession)
end

function SharedSession:fetch_scheduler(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 83) % 997
    end
    return value
end

local obj = SharedSession.new()
print(obj:fetch_scheduler(83))

return SharedSession
