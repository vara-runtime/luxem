--!strict
local terminal = require("@vara/terminal")
local types = require("./types")
const schema = {}
const interface = {}
const meta = {__index = schema}

function interface.new(): types.Terminal
    local term = {}
    term.size = vector.create(terminal.GetSize())

    return setmetatable(term, meta)
end

function schema.draw(self: types.Terminal,callback: () -> ())
    
end


return interface