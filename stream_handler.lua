local StreamLoader = {}
StreamLoader.__index = StreamLoader

function StreamLoader.new(seed)
    return setmetatable({ state = seed or 35 }, StreamLoader)
end

function StreamLoader:dispatch_client(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 35) % 997
    end
    return acc
end

local obj = StreamLoader.new()
print(obj:dispatch_client(35))

return StreamLoader
