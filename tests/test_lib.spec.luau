const unit = require("@vara/test/unit")
const luxem = require("@luxem")

const module = {}

module["addition"] = function()
	unit.AssertEquals(2, luxem.add(1, 1))
end

return module
