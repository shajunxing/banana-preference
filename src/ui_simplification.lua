local function disable_events(self)
    self:UnregisterAllEvents()
    self:SetScript('OnEvent', nil)
end

-- 关闭试玩订阅（升级为付费账号）面板
hooksecurefunc(
    'SubscriptionInterstitial_LoadUI',
    function()
        if SubscriptionInterstitialFrame then -- 可能为nil
            disable_events(SubscriptionInterstitialFrame)
        end
    end
)

-- 禁用TalkingHead（界面编辑器里的名字是“对话特写头像”），保留语音
TalkingHeadFrame.PlayCurrent = function(self)
    local displayInfo, cameraID, vo, duration, lineNumber, numLines, name, text, isNewTalkingHead, textureKit =
        C_TalkingHead.GetCurrentLineInfo()
    local textFormatted = string.format(text)
    if (displayInfo and displayInfo ~= 0) then
        local success, voHandle = PlaySound(vo, 'Talking Head', true, true)
        if (success) then
            self.voHandle = voHandle
        end
    end
end

-- 禁用EventToast（日常、场景事件、进入副本等屏幕中上方的介绍界面）
EventToastManagerFrame:SetScript(
    'OnEvent',
    function(self, event, ...)
        if (event == 'DISPLAY_EVENT_TOASTS') then
            while C_EventToastManager.GetNextToastToDisplay() do
                C_EventToastManager.RemoveCurrentToast()
            end
        end
    end
)
EventToastManagerFrame:ReleaseToasts()
EventToastManagerFrame:Reset()

-- 禁用BossBanner（BOSS击杀后的屏幕中上方的信息界面）
disable_events(BossBanner)

-- 禁用AlertFrame（副本里BOSS拾取之类的一堆从底向上充斥屏幕的弹出）
local sound_handle  -- 防止重叠播放
AlertFrame:SetScript(
    'OnEvent',
    function(self, event, ...)
        local is_playing = sound_handle and C_Sound.IsPlaying(sound_handle)
        if not is_playing then
            _, sound_handle = PlaySoundFile(568274)
        end
    end
)

-- 禁用MajorFactionUnlockToast（版本更新后角色第一次进入时候弹出）
disable_events(MajorFactionUnlockToast)

-- 禁用MajorFactionsRenownToast（名望升级）
disable_events(MajorFactionsRenownToast)

-- 禁用“新内容”弹窗
disable_events(SplashFrame)

-- 屏蔽某些令人厌恶的声音，比如德鲁伊变形乌鸦的聒噪的叫声
-- 新版好像统一改成了默认风暴乌鸦的声音
-- Mute certain annoying sounds such as druid crow form shapeshifting
for i = 1570532, 1570536 do
    MuteSoundFile(i)
end
for i = 1570545, 1570546 do
    MuteSoundFile(i)
end
MuteSoundFile(1570541)
-- Headless Horseman Voices
-- https://old.wow.tools/files/#search=Horseman%2Ctype%3Aogg&page=1&sort=0&desc=asc
for i = 551670, 551706 do
    MuteSoundFile(i)
end
-- nightelf death wisp noise https://www.wowhead.com/sound=3350/wisploop-1
MuteSoundFile(564117)

-- 屏蔽周围玩家的成就通告，以及团队里别人的拾取信息、说话、大喊、表情、密语等垃圾信息
local function chat_filter(frame, event, ...)
    -- print(event, ...)
    return select(12, ...) ~= UnitGUID('player')
end
local function group_chat_filter(frame, event, ...)
    -- print(event, ...)
    return IsInGroup() and select(12, ...) ~= UnitGUID('player')
end
ChatFrameUtil.AddMessageEventFilter('CHAT_MSG_ACHIEVEMENT', chat_filter)
ChatFrameUtil.AddMessageEventFilter('CHAT_MSG_LOOT', group_chat_filter)
ChatFrameUtil.AddMessageEventFilter('CHAT_MSG_SAY', group_chat_filter)
ChatFrameUtil.AddMessageEventFilter('CHAT_MSG_YELL', group_chat_filter)
ChatFrameUtil.AddMessageEventFilter('CHAT_MSG_EMOTE', group_chat_filter)
ChatFrameUtil.AddMessageEventFilter('CHAT_MSG_WHISPER', group_chat_filter)
