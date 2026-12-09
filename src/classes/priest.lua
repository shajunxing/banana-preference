BananaClassTalent.PRIEST = function(player)
    return {
        '',
        -- 神圣
        'CEQACJjyDLL8DY4ilxw/fWlxSAAAAAAAAMAADAAzMAAAAYAAAwYAUAAAAAAAAgGmBAAAA',
        -- 暗影
        'CIQACJjyDLL8DY4ilxw/fWlxSAAAAAAAAAAAAAAAAwMLYMAADQmBEADAgAACAAAwMAAAA'
    }
end

BananaClassMacro.PRIEST = function(player)
    return {
        ['跑'] = '#showtooltip\n/cast [spec:3,noform] !暗影形态\n/cast [nocombat,outdoors,@player] 真言术：韧\n/use [nocombat,outdoors] !大祭司的光誓寻觅者\n/cast [combat,@player][indoors,@player] 天堂之羽\n',
        ['漂浮'] = '#showtooltip\n/cast [@player] 漂浮术\n',
        ['韧'] = '#showtooltip\n/cast [@player] 真言术：韧\n',
        ['群驱'] = '#showtooltip\n/cast [@player] 群体驱散\n',
        ['守护'] = '#showtooltip\n/cast [@player] 守护之魂\n',
        ['灌注'] = '#showtooltip\n/cast [@player] 能量灌注\n',
        ['灵'] = '#showtooltip\n/cast [@player] 圣言术：灵\n',
        ['羽'] = '#showtooltip\n/cast [@player] 天堂之羽\n',
        ['盾'] = '#showtooltip\n/cast [@player] 真言术：盾\n',
    }
end

BananaClassBar.PRIEST = function(player)
    return {
        -- 戒律
        {},
        -- 神圣
        {
            [1] = {'神圣新星', '一键辅助', '纯净术', '驱散魔法', '跑', '羽', nil, nil, nil, nil, nil, '韧'},
            [61] = {'快速治疗', '圣言术：静', nil, '漂浮'}
        },
        -- 暗影
        {
            [1] = {'心灵尖啸', '一键辅助', '净化疾病', '驱散魔法', '跑', '羽'},
            [61] = {'盾', '快速治疗', nil, '漂浮', '消散'}
        }
    }
end
