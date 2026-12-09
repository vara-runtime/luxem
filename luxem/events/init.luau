local key_parser = require("@self/key_parser")
local fs = require("@vara/fs")
local io = require("@vara/io")

const module = {}

module.KeyCode = require("@self/keycodes")

local keycode = nil

local keycodeTranslate = {}
for i,v in module.KeyCode do
    keycodeTranslate[v] = i
end

module.KeyModifier = {
    SHIFT = 1,
    CTRL = 2,
    ALT = 3
}

module.modifiers = {} :: {number}

local log_file = fs.File("LOG.txt")

module.poll = function(timeout: number)
    local char = io.ReadTimeoutAsync(1,timeout)

    if char == nil then return end
    table.clear(module.modifiers)

    local byte = string.byte(char)

    if not byte then return end

    if byte == 27 then
        log_file:Append(buffer.fromstring("\\x1b" .. key_parser.collect(timeout) .. "\n"))
        return
    end

    if byte and byte >= 97 and byte <= 122 then
        keycode = module.KeyCode[string.char(byte - 32)]
        return
    end

    if byte and byte >= 1 and byte <= 26 then
        keycode = module.KeyCode[string.char(byte + 64)]
        table.insert(module.modifiers,module.KeyModifier.CTRL)
        return
    end

    if byte and byte >= 65 and byte <= 90 then
        table.insert(module.modifiers,module.KeyModifier.SHIFT)
    end

    if keycodeTranslate[byte] then
        keycode = module.KeyCode[keycodeTranslate[byte]]
    end

end

module.read = function()
    return keycode
end


return module