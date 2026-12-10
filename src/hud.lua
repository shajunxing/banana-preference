local function setup_crosshair(self, combat)
    local r, g, b = 0.6, 0.6, 0.6
    local tl = 2 -- in minimal ui scale 65%, size 1 is not visible
    local tm = 2
    local th = 2
    if combat then
        r, g, b = 1, 0, 0
        tl = 2
        tm = 4
        th = 6
    end
    self.CrosshairTop:SetColorTexture(r, g, b)
    self.CrosshairBottom:SetColorTexture(r, g, b)
    self.CrosshairLeft:SetColorTexture(r, g, b)
    self.CrosshairRight:SetColorTexture(r, g, b)
    self.CrosshairTop:SetWidth(tl)
    self.CrosshairBottom:SetWidth(th)
    self.CrosshairLeft:SetHeight(tm)
    self.CrosshairRight:SetHeight(tm)
end

function BananaHUDFrame_OnLoad(self)
    self:RegisterEvent('PLAYER_REGEN_DISABLED')
    self:RegisterEvent('PLAYER_REGEN_ENABLED')
    setup_crosshair(self, UnitAffectingCombat('player'))
end

function BananaHUDFrame_OnEvent(self, event, ...)
    if event == 'PLAYER_REGEN_DISABLED' then
        setup_crosshair(self, true)
    elseif event == 'PLAYER_REGEN_ENABLED' then
        setup_crosshair(self, false)
    end
end
