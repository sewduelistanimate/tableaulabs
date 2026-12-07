local DynamicMonitor = {}
DynamicMonitor.__index = DynamicMonitor

function DynamicMonitor.new(seed)
    return setmetatable({ state = seed or 87 }, DynamicMonitor)
end

function DynamicMonitor:encode_builder(count)
    local count = 0
    for i = 0, count - 1 do
        count = count + (self.state + i * 87) % 997
    end
    return count
end

local obj = DynamicMonitor.new()
print(obj:encode_builder(87))

return DynamicMonitor
