-- 搜索全局字符串
SlashCmdList['BANANA_FIND'] = function(pattern)
    for k, v in pairs(_G) do
        if type(v) == 'string' then
            if string.match(k, pattern) or string.match(v, pattern) then
                print(k, v)
            end
        end
    end
end
SLASH_BANANA_FIND1 = '/find'

-- 取消渐隐效果，比如鼠标移动到单位上的提示，还不单单是UnitFrame_UpdateTooltip，并不是由Interface Code控制的
GameTooltip.FadeOut = GameTooltip.Hide

-- 隐藏小地图边上的“活动”按钮
MinimapBackdrop.ExternalEventURLButton:Hide()

-- 猎人兽栏显示第二个宠物框（不知道哪个傻逼给隐藏了）
StableFrame.ActivePetList.BeastMasterSecondaryPetButton:Show()