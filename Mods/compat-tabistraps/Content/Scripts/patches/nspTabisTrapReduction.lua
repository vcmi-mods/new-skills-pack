local Script = setmetatable({}, {__index = Base})
Script.__index = Script
local triggers = {
 ['new-skills-pack.trapmaster:spiketrigger'] = true,
 ['new-skills-pack.trapmaster:traptrigger'] = true
}
local function externalCaster(unit)
 if not unit:hasBonuses({type='SPELLCASTER',subtype='skillmasters:tabisClearPath'}) then return false end
 for _, t in ipairs({'CASTS','SPELLCASTER','RANDOM_SPELLCASTER'}) do
  if unit:getBonuses({type=t}):filter(function(b)
   return not ((t=='CASTS' and b:getStacking()=='skillmasters.tabis.sapperCharge') or (t=='SPELLCASTER' and b:getStacking()=='skillmasters.tabis.sapperSpell'))
  end):size()>0 then return true end
 end
 return false
end
function Script:damageForTarget(index, mechanics, unit)
 local amount = Base.damageForTarget(self,index,mechanics,unit)
 if not triggers[mechanics:getSpell():getJsonKey()] or externalCaster(unit) then return amount end
 local reduction = math.min(75, math.max(0,unit:getBonusesValue({type='skillmasters:TABIS_TRAP_REDUCTION'})))
 return math.floor(amount*(100-reduction)/100)
end
return Script
