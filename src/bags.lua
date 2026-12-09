BANANA_SELL_ALL_BUTTON_TOOLTIP = GetLocale() == 'zhCN' and '全部出售' or 'Sell All'

function BananaSellAllButtonTemplate_OnLoad(self)
    local container_name = self:GetName():match('(ContainerFrame%d)SellAllButton')
    local container = container_name and getglobal(container_name) or ContainerFrameCombinedBags
    -- NineSlice的FrameLevel为500，TitleContainer为510在更前面
    self:SetParent(container)
    self:SetFrameLevel(520)
    self:SetPoint('TOPLEFT', 36, -8)
end

function BananaSellAllButtonTemplate_OnClick(self, button, down)
    if not MerchantFrame:IsShown() then
        return
    end
    -- 经过实测，ContainerFrame2-5的id是可变的，参考 Interface\AddOns\Blizzard_UIPanels_Game\Mainline\ContainerFrame.xml:289，真垃圾
    local container = self:GetParent()
    local from_bag_id, to_bag_id
    if container == ContainerFrameCombinedBags then
        from_bag_id, to_bag_id = 0, NUM_BAG_FRAMES
    else
        local id = container:GetID()
        from_bag_id, to_bag_id = id, id
    end
    local task =
        coroutine.create(
        function()
            for bag_id = from_bag_id, to_bag_id do
                for slot_index = 1, C_Container.GetContainerNumSlots(bag_id) do
                    local item_link = C_Container.GetContainerItemLink(bag_id, slot_index)
                    if item_link then
                        if not MerchantFrame:IsShown() then
                            -- print('Cancelled selling all')
                            return
                        end
                        -- print('Sell', bag_id, slot_index, item_link)
                        C_Container.UseContainerItem(bag_id, slot_index)
                        coroutine.yield()
                    end
                end
            end
            -- print('Done selling all')
        end
    )
    C_Timer.NewTicker(
        0.2,
        function(ticker)
            if not coroutine.resume(task) then
                ticker:Cancel()
                -- print("Ticker canceled")
            end
        end
    )
end

-- 自动修理和售卖垃圾
local function sell_junk()
    local task =
        coroutine.create(
        function()
            for bag_id = 0, NUM_BAG_FRAMES do
                local num_slots = C_Container.GetContainerNumSlots(bag_id)
                if num_slots and num_slots > 0 then
                    for slot_index = 1, num_slots do
                        local item_link = C_Container.GetContainerItemLink(bag_id, slot_index)
                        if item_link and C_Item.GetItemQualityByID(item_link) == 0 then
                            if not MerchantFrame:IsShown() then
                                -- print('Cancelled selling junk')
                                return
                            end
                            -- print('Sell', bag_id, slot_index, item_link)
                            C_Container.UseContainerItem(bag_id, slot_index)
                            coroutine.yield()
                        end
                    end
                end
            end
            -- print('Done selling junk')
        end
    )
    C_Timer.NewTicker(
        0.2,
        function(ticker)
            if not coroutine.resume(task) then
                ticker:Cancel()
                -- print("Ticker canceled")
            end
        end
    )
end

MerchantFrame:HookScript(
    'OnShow',
    function(self)
        if CanMerchantRepair() then
            if IsInGuild() and CanGuildBankRepair() then
                RepairAllItems(true)
            end
            RepairAllItems(false)
        end
        sell_junk()
    end
)

-- 修改售卖垃圾按钮，跳过确认，且原方法太危险，C_MerchantFrame.SellAllJunkItems会无法购回
MerchantSellAllJunkButton:SetScript('OnClick', sell_junk)
