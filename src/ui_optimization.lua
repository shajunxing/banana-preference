-- 聊天框左右移动光标无需按alt键
-- Interface\AddOns\Blizzard_ChatFrameBase\Mainline\ChatFrame.lua
hooksecurefunc(
    ChatFrameUtil,
    'ActivateChat',
    function(editBox)
        editBox:SetAltArrowKeyMode(false)
    end
)

-- 增大邮件提醒
MinimapCluster.IndicatorFrame:SetScale(2)

function BananaUIOptimizationFrame_OnLoad(self)
    self:RegisterEvent('PLAYER_ENTERING_WORLD')
end

function BananaUIOptimizationFrame_OnEvent(self, event, ...)
    if event == 'PLAYER_ENTERING_WORLD' then
        if select(1, ...) or select(2, ...) then
        -- 设置姓名板尺寸（默认230 61），该设置不会保存
        -- C_NamePlate.SetNamePlateSize(170, 61)
        end
        if IsInInstance() then
            -- print(DAMAGE_METER_RESET_ALL_SESSIONS)
            -- C_DamageMeter.ResetAllCombatSessions()
            -- 如果玩家进入则闪动任务栏图标，用于有人逃离后切出等待别人加入
            FlashClientIcon()
        end
    end
end

-- 快速切换专精面板
function BananaQuickSwitchSpecButtonTemplate_OnEnter(self, motion)
    if self.tooltip then
        BananaQuickSwitchSpecButtonTooltip:SetOwner(self, 'ANCHOR_RIGHT') -- SetOwner必须写在第一行否则不显示
        local first_line = true
        for s in string.gmatch(self.tooltip, '[^\r\n]+') do
            if #s > 0 then
                if first_line then
                    BananaQuickSwitchSpecButtonTooltip:AddLine(s, 1, 1, 1)
                    first_line = false
                else
                    BananaQuickSwitchSpecButtonTooltip:AddLine(s)
                end
            end
        end
        BananaQuickSwitchSpecButtonTooltip:Show()
    end
end

function BananaQuickSwitchSpecButtonTemplate_OnLeave(self, motion)
    BananaQuickSwitchSpecButtonTooltip:Hide()
end

function BananaQuickSwitchSpecFrame_OnLoad(self)
    self.SpecButtons = {}
    self:RegisterEvent('PLAYER_TALENT_UPDATE')
    self:RegisterEvent('ACTIVE_TALENT_GROUP_CHANGED')
    self:RegisterEvent('PLAYER_LOOT_SPEC_UPDATED')
    -- LoadAddOnWithErrorHandling('Blizzard_PlayerSpells')
    -- self:SetParent(PlayerSpellsFrame.TalentsFrame)
    -- self:SetPoint('BOTTOM', 0, 100)
    -- self:SetFrameStrata('HIGH')
end

function BananaQuickSwitchSpecFrame_OnEvent(self, event, ...)
    if event == 'PLAYER_TALENT_UPDATE' then
        local prev_btn = nil
        for i = 1, GetNumSpecializations() do
            -- 进入游戏时，PLAYER_TALENT_UPDATE会有多次
            if not self.SpecButtons[i] then
                local spec_id, spec_name, spec_descr, spec_icon = GetSpecializationInfo(i)
                local btn =
                    CreateFrame(
                    'Button',
                    'BananaQuickSwitchSpecButton' .. i,
                    self,
                    'BananaQuickSwitchSpecButtonTemplate'
                )
                btn.spec_id = spec_id
                btn.Icon:SetTexture(spec_icon)
                btn.tooltip = spec_name .. '\n' .. spec_descr
                if i == 1 then
                    btn:SetPoint('LEFT', 0, 0)
                else
                    btn:SetPoint('LEFT', prev_btn, 'RIGHT')
                end
                prev_btn = btn
                btn:RegisterForClicks('AnyUp')
                btn:SetScript(
                    'OnClick',
                    function(self, button, down)
                        if button == 'LeftButton' then
                            if i ~= GetSpecialization() then
                                C_SpecializationInfo.SetSpecialization(i)
                            end
                        elseif button == 'RightButton' then
                            SetLootSpecialization(GetLootSpecialization() == spec_id and 0 or spec_id)
                        end
                    end
                )
                btn:Show()
                self.SpecButtons[i] = btn
            end
        end
        if prev_btn then -- 有可能为nil
            self:SetSize(prev_btn:GetWidth() * GetNumSpecializations(), prev_btn:GetHeight())
        end
    end
    if event == 'PLAYER_TALENT_UPDATE' or event == 'ACTIVE_TALENT_GROUP_CHANGED' then
        local curr_spec = GetSpecialization()
        for i = 1, GetNumSpecializations() do
            self.SpecButtons[i]:SetAlpha(i == curr_spec and 1 or 0.4)
            self.SpecButtons[i].Icon:SetDesaturated(i ~= curr_spec)
        end
    end
    -- 设置loot indicator
    self.LootSpecIndicator:Hide()
    local loot_spec = GetLootSpecialization()
    if loot_spec == 0 then
        -- 补上黄字信息
        local spec_name = select(2, GetSpecializationInfo(GetSpecialization()))
        if spec_name then -- 初次进入游戏可能为nil
            local msg = string.format(LOOT_SPECIALIZATION_DEFAULT, spec_name)
            msg = string.format(ERR_LOOT_SPEC_CHANGED_S, msg)
            SendSystemMessage(msg)
        end
    end
    for i = 1, GetNumSpecializations() do
        local btn = self.SpecButtons[i]
        if btn.spec_id == loot_spec then
            self.LootSpecIndicator:ClearAllPoints()
            self.LootSpecIndicator:SetPoint('TOP', btn, 'BOTTOM', 0, -2)
            self.LootSpecIndicator:Show()
            break
        end
    end
end

-- 镜头缩放面板
function BananaCameraZoomFrame_OnLoad(self)
    -- 镜头缩放是一个渐进的过程，CameraZoomIn() CameraZoomOut()之后，GetCameraZoom()会不断变化，所以需要用定时器持续不断监控GetCameraZoom()，以启用/禁用缩放按钮
    -- 会有CPU占用问题，平时0.02%，峰值2%，弃用
    local max_zoom = tonumber(C_CVar.GetCVar('cameraDistanceMaxZoomFactor')) * 15
    local function reset_updater()
        self.interval = 1 / tonumber(GetCVar('cameraZoomSpeed'))
        self.last_zoom = GetCameraZoom()
        self.remained = 0
    end
    hooksecurefunc('CameraZoomIn', reset_updater)
    hooksecurefunc('CameraZoomOut', reset_updater)
    reset_updater()
end

function BananaCameraZoomFrame_OnUpdate(self, elapsed)
    self.remained = self.remained - elapsed
    if self.remained < 0 then
        -- print(self.interval, self.remained)
        local zoom = GetCameraZoom()
        if zoom == self.last_zoom then
            -- 如果发现zoom没变化则延长更新间隔
            self.interval = self.interval * 2
        else
            self.interval = 1 / tonumber(GetCVar('cameraZoomSpeed'))
        end
        self.last_zoom = zoom
        self.ZoomOutButton:SetEnabled(zoom < tonumber(C_CVar.GetCVar('cameraDistanceMaxZoomFactor')) * 15)
        self.ZoomInButton:SetEnabled(zoom > 0)
        self.remained = self.interval
    end
end

function BananaTargetAchievementButton_OnLoad(self)
    self:RegisterEvent('PLAYER_TARGET_CHANGED')
    self:RegisterEvent('INSPECT_ACHIEVEMENT_READY')
end

function BananaTargetAchievementButton_OnEvent(self, event, ...)
    if event == 'PLAYER_TARGET_CHANGED' then
        self:SetShown(UnitIsPlayer('target') and not UnitIsUnit('target', 'player'))
    elseif event == 'INSPECT_ACHIEVEMENT_READY' then
        print(
            string.format(
                '%s %s: %d',
                select(6, GetPlayerInfoByGUID(select(1, ...))),
                GetLocale() == 'zhCN' and '成就' or 'Achievement',
                GetComparisonAchievementPoints()
            )
        )
    end
end

function BananaTargetAchievementButton_OnClick(self, button, down)
    print(
        string.format(
            '%s %s: %d',
            UnitName('target'),
            GetLocale() == 'zhCN' and '荣誉' or 'Honor',
            UnitHonorLevel('target')
        )
    )
    ClearAchievementComparisonUnit()
    SetAchievementComparisonUnit('target')
end

-- 个人资源条
local plate = PersonalResourceDisplayFrame
local health_bar = plate.HealthBarsContainer
local power_bar = plate.PowerBar
local alt_power_bar = plate.AlternatePowerBar
plate_bg = plate:CreateTexture(nil, 'BORDER')
plate_bg:SetColorTexture(0, 0, 0, 1)
plate_bg:SetPoint('TOPLEFT', 0, 0)
plate_glow = plate:CreateTexture(nil, 'BACKGROUND')
plate_glow:SetAtlas('Cast_Interrupt_OuterGlow')
local glow_h = 8
local glow_v = 10
plate_glow:SetPoint('TOPLEFT', -glow_h, glow_v)
-- plate_glow:SetAlpha(0.4)
local function set_bg_and_glow()
    local rel
    if alt_power_bar:IsShown() then
        rel = alt_power_bar
    elseif power_bar:IsShown() then
        rel = power_bar
    elseif health_bar:IsShown() then
        rel = health_bar
    else
        rel = plate
    end
    plate_bg:SetPoint('BOTTOMRIGHT', rel, 'BOTTOMRIGHT', 0, 0)
    plate_glow:SetPoint('BOTTOMRIGHT', rel, 'BOTTOMRIGHT', glow_h, -glow_v)
end
set_bg_and_glow()
hooksecurefunc(health_bar, 'Show', set_bg_and_glow)
hooksecurefunc(health_bar, 'Hide', set_bg_and_glow)
hooksecurefunc(health_bar, 'SetShown', set_bg_and_glow)
hooksecurefunc(power_bar, 'Show', set_bg_and_glow)
hooksecurefunc(power_bar, 'Hide', set_bg_and_glow)
hooksecurefunc(power_bar, 'SetShown', set_bg_and_glow)
hooksecurefunc(alt_power_bar, 'Show', set_bg_and_glow)
hooksecurefunc(alt_power_bar, 'Hide', set_bg_and_glow)
hooksecurefunc(alt_power_bar, 'SetShown', set_bg_and_glow)
local plate_ev_handler = CreateFrame('Frame', nil, UIParent)
plate_ev_handler:SetScript(
    'OnEvent',
    function(self, event, ...)
        if event == 'PLAYER_REGEN_DISABLED' then
            plate_glow:SetShown(true)
        elseif event == 'PLAYER_REGEN_ENABLED' then
            plate_glow:SetShown(false)
        end
    end
)
plate_ev_handler:RegisterEvent('PLAYER_REGEN_DISABLED')
plate_ev_handler:RegisterEvent('PLAYER_REGEN_ENABLED')
plate_glow:SetShown(UnitAffectingCombat('player'))
