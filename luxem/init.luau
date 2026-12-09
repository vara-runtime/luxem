--!strict
local terminal_obj = require("@self/terminal")
local types = require("@self/types")
local terminal = require("@vara/terminal")

const module = {}

export type Terminal = types.Terminal

module.event = require("@self/events")

function module.run(callback: (terminal: types.Terminal) -> ())
	local term = terminal_obj.new()

	terminal.EnterAltScreen()
	terminal.EnterRawMode()
	terminal.HideCursor()

	callback(term)

	terminal.ShowCursor()
	terminal.ExitRawMode()
	terminal.ExitAltScreen()
end

return module
