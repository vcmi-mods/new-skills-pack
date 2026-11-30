local Base = require("spells/obstacle")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:apply(mechanics, server, target)
    local proxy = {}
    function proxy:rngInt(low, high)
        return server:rngInt(low, high)
    end
    function proxy:addObstacle(battle, descriptor)
        descriptor.casterSpellPower = math.max(0, math.floor(mechanics:getEffectDuration()))
        server:addObstacle(battle, descriptor)
    end
    return Base.apply(self, mechanics, proxy, target)
end

return Script
