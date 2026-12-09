BananaClassTalent.MAGE = function(player)
    return {
        -- 奥术
        'C4DAjd9IgsSkCmGQ8vOmZtyV7AMmFjZgZxMmxgx0Mz2MDAAAAAgBCYmZaZ2WmBAiNAAAAAAAgZMmZmZYYmZMMmZGzMzYGD',
        -- 火焰
        '',
        -- 冰霜
        'CAEAjd9IgsSkCmGQ8vOmZtyV7AMmFjZgZxMmxQjxMz2MjBDzMzMzMzwMzMzMzYYMzyMNzsNLQAAQLAAAAAAYAAAAAAAAA'
    }
end

BananaClassMacro.MAGE = function(player)
    return {
        ['跑'] = '#showtooltip\n/stopcasting\n/stopcasting\n/stopattack\n/petfollow\n/cast [nocombat,outdoors,@player] 奥术智慧\n/use [nocombat,outdoors] !大法师的棱光飞碟;闪现术\n',
        ['缓落'] = '#showtooltip\n/dismount\n/cast [@player] 缓落术\n',
        ['智慧'] = '#showtooltip\n/cast [@player] 奥术智慧\n',
    }
end

BananaClassBar.MAGE = function(player)
    return {
        -- 奥术
        {
            [1] = {'冰锥术', '一键', '冰霜新星', '法术反制', '跑', '闪现术', nil, nil, nil, nil, '造餐术', '智慧'},
            [61] = {'棱光护体', '变形术', nil, nil, '寒冰屏障', '隐形术'}
        },
        -- 火焰
        {
            [1] = {'冰锥术', '一键', '冰霜新星', '法术反制', '跑', '闪现术', nil, nil, nil, nil, '造餐术', '智慧'},
            [61] = {'烈焰护体', '变形术', nil, nil, '寒冰屏障', '隐形术'}
        },
        -- 冰霜
        -- 注意暴风雪有两个，只有第一个包含在一键辅助中
        {
            [1] = {'冰锥术', '一键辅助', '冰霜新星', '法术反制', '跑', '闪现术', nil, nil, nil, nil, '造餐术', '智慧'},
            [61] = {'寒冰护体', '变形术', nil, nil, '寒冰屏障', '隐形术'}
        },
        [5] = {
            [1] = {'魔爆', '冰箭', '火冲', '法术反制', '艾什阿达，晨曦使者', '冰霜新星', '闪现术', nil, '治疗石', '魔法汉堡', '造餐术', '智慧'},
            [61] = {nil, nil, nil, '缓落术', nil, nil, nil, nil, nil, nil, '隐形术', nil}
        }
    }
end
