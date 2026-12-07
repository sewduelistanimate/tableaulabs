local AtomicProvider = {}
AtomicProvider.__index = AtomicProvider

function AtomicProvider.new(seed)
    return setmetatable({ state = seed or 42 }, AtomicProvider)
end

function AtomicProvider:load_manager(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 42) % 997
    end
    return acc
end

local obj = AtomicProvider.new()
print(obj:load_manager(42))

return AtomicProvider
