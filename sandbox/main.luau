--!strict
const luxem = require("@luxem")
const io = require("@vara/io")
const task = require("@vara/task")
const terminal = require("@vara/terminal")

const TICK_RATE = 0.5

luxem.run(function(term: luxem.Terminal)
	while true do
		luxem.event.poll(0.02)
		local keycode = luxem.event.read()

        if keycode == luxem.event.KeyCode.ESC then break end

        if keycode == nil then continue end
        if keycode == 0 then continue end

		if keycode ~= nil then
            terminal.Clear()
			terminal.MoveCursor(1, 1)
			io.Write(luxem.event.getKeyCodeName(keycode))

            if table.find(luxem.event.modifiers,luxem.event.KeyModifier.SHIFT) then
                terminal.MoveCursor(1, 2)
                io.Write("SHIFT")
                io.Flush()
            end

            if table.find(luxem.event.modifiers,luxem.event.KeyModifier.CTRL) then
                terminal.MoveCursor(1, 3)
                io.Write("CTRL")
                io.Flush()
            end

            if table.find(luxem.event.modifiers,luxem.event.KeyModifier.ALT) then
                terminal.MoveCursor(1, 4)
                io.Write("ALT")
                io.Flush()
            end

			io.Flush()
		end
	end
end)
