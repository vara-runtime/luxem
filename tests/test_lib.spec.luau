const unit = require("@vara/test/unit")
const lib = require("../lib")

const module = {}

module["addition"] = function()
	unit.AssertEquals(2, lib.add(1, 1))
end

return module
