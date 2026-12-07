local FastBuffer = {}
FastBuffer.__index = FastBuffer

function FastBuffer.new(seed)
    return setmetatable({ state = seed or 43 }, FastBuffer)
end

function FastBuffer:dispatch_engine(count)
    local acc = 0
    for i = 0, count - 1 do
        acc = acc + (self.state + i * 43) % 997
    end
    return acc
end

local obj = FastBuffer.new()
print(obj:dispatch_engine(43))

return FastBuffer
