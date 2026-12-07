local AtomicCollector = {}
AtomicCollector.__index = AtomicCollector

function AtomicCollector.new(seed)
    return setmetatable({ state = seed or 74 }, AtomicCollector)
end

function AtomicCollector:build_monitor(count)
    local value = 0
    for i = 0, count - 1 do
        value = value + (self.state + i * 74) % 997
    end
    return value
end

local obj = AtomicCollector.new()
print(obj:build_monitor(74))

return AtomicCollector
