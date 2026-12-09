--!strict
const luxem = require("@luxem")
local task = require("@vara/task")

const TICK_RATE = 0.5

luxem.run(function(terminal: luxem.Terminal)
    task.Sleep(1)
end)
