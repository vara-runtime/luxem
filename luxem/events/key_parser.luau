--!strict
const io = require("@vara/io")

const keycodes = require("./keycodes")
const module = {}

local KeyModifier = {
	SHIFT = 1,
	CTRL = 2,
	ALT = 3,
}

module.keycodeTranslate = {}

module.collect = function(timeout: number)
	local result = ""

	while true do
		local byte = io.ReadTimeoutAsync(1, timeout)
		if byte == nil or byte == "" then break end

		result ..= byte
	end

	return result
end

module.parse = function(escapeCode: string,modifiers: {number}) 

    if #escapeCode == 1 then
        local byte = string.byte(escapeCode)

        if byte and byte >= 97 and byte <= 122 then
            table.insert(modifiers,KeyModifier.ALT)
            return keycodes[string.char(byte - 32)]
        end

        if module.keycodeTranslate[byte] then
            table.insert(modifiers,KeyModifier.ALT)
            return keycodes[module.keycodeTranslate[byte]]
        end
    end

    if escapeCode:sub(1,1) == "[" then
        local char = escapeCode:sub(2,2)
        if escapeCode:sub(2,2) == "A" then
            return keycodes.UP
        elseif escapeCode:sub(2,2) == "B" then
            return keycodes.DOWN
        elseif escapeCode:sub(2,2) == "C" then
            return keycodes.RIGHT
        elseif escapeCode:sub(2,2) == "D" then
            return keycodes.LEFT
        end
    end

    return 0
end

return module
