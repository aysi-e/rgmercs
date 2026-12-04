local mq           = require('mq')

local Compatibility      = { _version = '2.1', _name = "Compatibility", _author = 'Aysi', }
Compatibility.__index    = Compatibility

function Compatibility.clearCursor()
    local item = mq.TLO.Cursor
    if not item() or (item.ID() or 0) <= 0 then return false end
    pcall(function()
        local count = 0
        while (mq.TLO.Cursor.ID() or 0) > 0 and count < 255 do
            mq.cmd('/autoinventory')
            mq.delay(50)
            count = count + 1
        end
    end)
    return true
end

function Compatibility.unmemGem(slot)
    slot = tonumber(slot) or 1
    local currentInGem = nil
    pcall(function() currentInGem = mq.TLO.Me.Gem(slot).Name() end)
    if not currentInGem or currentInGem == '' or currentInGem == 'NULL' then return true end

    mq.cmdf('/notify CastSpellWnd CSPW_Spell%d rightmouseup', slot - 1)
    mq.delay(200)
    local clearWait = 0
    while clearWait < 1000 do
        local inGem = nil
        pcall(function() inGem = mq.TLO.Me.Gem(slot).Name() end)
        if not inGem or inGem == '' or inGem == 'NULL' then return true end
        mq.delay(100)
        clearWait = clearWait + 100
    end
    local stillInGem = nil
    pcall(function() stillInGem = mq.TLO.Me.Gem(slot).Name() end)
    return not stillInGem or stillInGem == '' or stillInGem == 'NULL'
end

return Compatibility