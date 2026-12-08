local Base = require("battleEvent/battleEvent")
local Script = setmetatable({}, {__index = Base})
Script.__index = Script

function Script:onAfterAttack(server, battle, unit, other, payload)
    if not unit:isAlive() then return end
    local percent = math.max(0, unit:getBonusesValue({type = "new-skills-pack.fury:FURY_KILL_PERCENT"}))
    if percent == 0 then return end

    for _, entry in ipairs((payload and payload.targets) or {}) do
        local victim = entry.unit
        if victim and victim:isAlive() and battle:isHostile(unit, victim) and not victim:isInvincible() then
            local count = math.min(victim:getCount(), math.floor((entry.killed or 0) * percent / 100))
            if count > 0 then
                local damage = victim:getFirstHPleft() + (count - 1) * victim:getMaxHealth()
                server:showBattleAnimation(battle, {{unit = victim}}, "C13SPW0", "SLAYER", 1.0, true)
                local _, killed = server:damageUnit(battle, victim, damage)
                if killed > 0 then
                    server:appendLog(battle, {
                        append = {"new-skills-pack.fury.log.extraCasualties"},
                        replaceStrings = {victim:getCreature():getNameTextID(killed)},
                        replaceNumbers = {killed}
                    })
                end
            end
        end
    end
end

return Script
