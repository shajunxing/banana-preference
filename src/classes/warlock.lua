BananaClassTalent.WARLOCK = function(player)
    return {
        '',
        'CoQAA81jxQD71lYhS/t8p6HgAwMmZmZmZEMgZZmZmhFAAAAAAAAAAmZssMwAmgZYJkxGmZmxyMzYZMMYGMzMzMmZmZGAAA',
        ''
    }
end

BananaClassMacro.WARLOCK = function(player)
    return {
        ['跑'] = '#showtooltip\n/cancelaura [nocombat,outdoors] 爆燃冲刺\n/use [nocombat,outdoors] !' .. player.recommend_mount .. ';爆燃冲刺\n',
        ['吸血'] = '#showtooltip\n/petattack\n/cancelaura 爆燃冲刺\n/cast [nochanneling:吸取生命] 吸取生命\n',
    }
end

BananaClassBar.WARLOCK = function(player)
    return {
        -- 痛苦
        {
            [1] = {'一键', '一键', '一键', '恐惧', '跑', '爆燃冲刺', '生命通道', nil, nil, '召唤仪式', '邪能统御', '召唤虚空行者'},
            [61] = {'吸血', '恶魔法阵', '恶魔法阵：传送', '恐惧嚎叫', '不灭决心', '制造治疗石', '治疗石', '灵魂石'}
        },
        -- 恶魔
        {
            [1] = {'一键', '一键', '一键', '巨斧投掷', '跑', '爆燃冲刺'},
            [61] = {'吸血', '恐惧', nil, nil, '不灭决心', '制造治疗石', '治疗石', '灵魂石', '无尽呼吸'}
        },
        -- 毁灭
        {
            [1] = {'一键', '一键', '一键', '恐惧', '跑', '爆燃冲刺', '生命通道', nil, nil, '召唤仪式', '邪能统御', '召唤虚空行者'},
            [61] = {'吸血', '恶魔法阵', '恶魔法阵：传送', '恐惧嚎叫', '不灭决心', '制造治疗石', '治疗石', '灵魂石'}
        },
    }
end
