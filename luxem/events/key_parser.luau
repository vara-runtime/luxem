--!strict
local io = require("@vara/io")
const module = {}

module.collect = function(timeout: number)
    local result = ""

    while true do
        local byte = io.ReadTimeoutAsync(1,timeout)
        if byte == nil then break end

        result ..= byte
    end

    return result
end


return module