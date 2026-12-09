BananaClassTalent.SHAMAN = function(player)
    return {
        '',
        '',
        'CgQAkLQa6cKSpnHFD9kPlf7o7DAAAAAAAAAM2gBAADAAAAAgBwiBCMAMMGAAAAAAAAA'
    }
end

BananaClassMacro.SHAMAN = function(player)
    return {
        ['跑'] = '#showtooltip\n/use [nocombat,outdoors] !' .. player.recommend_mount .. '\n/cast !幽魂之狼\n',
        ['狼'] = '#showtooltip\n/cast !幽魂之狼\n',
        ['净化'] = '#showtooltip\n/cast [harm,known:净化术] 净化术\n/cast 净化灵魂\n',
        ['恢复'] = (function()
            if player.level < 11 then
                return '#showtooltip\n/cast 治疗之涌\n'
            elseif player.level < 20 then
                return '#showtooltip\n/castsequence reset=6 !激流,治疗之涌,治疗之涌,治疗之涌\n'
            else
                return '#showtooltip\n/castsequence reset=6 !激流,治疗波,治疗链,治疗波\n'
            end
        end)(),
        ['灵魂'] = '#showtooltip\n/cast [@player] 灵魂链接图腾\n',
        ['冰震'] = '#showtooltip\n/targetenemy [noharm][dead]\n/startattack\n/cast [nomod] 冰霜震击\n/cast [mod] 闪电链\n/cast [combat] 流星\n/cast [combat] 风暴之眼\n/use [combat] 13\n/use [combat] 14\n',
        ['电能'] = '#showtooltip\n/cast [@player] 电能图腾\n',
        ['狂风'] = '#showtooltip\n/cast [@player] 狂风图腾\n',
        ['视界'] = '#showtooltip\n/cast !视界术\n',
        ['嗜血'] = '#showtooltip\n/cast [known:嗜血] 嗜血\n/cast [known:英勇] 英勇\n',
        -- 灵魂连接图腾由低等级号施放会让高等级号瞬间空血bug，用别的替代
        ['先祖'] = '#showtooltip\n/cast [known:先祖护佑图腾,@player] 先祖护佑图腾\n/cast [known:大地之墙图腾,@player] 大地之墙图腾\n',
        ['泉'] = '#showtooltip\n/castsequence [@player] reset=22 !治疗之泉图腾,!治疗之雨\n', -- 要加感叹号，否则治疗之泉图腾放不出来，涌动图腾副本里各种放不出来，“没有可行进的路径”
        ['雨'] = '#showtooltip\n/cast [@player] !治疗之雨\n',
        ['地缚'] = '#showtooltip\n/cast [@player] 地缚图腾\n',
    }
end

BananaClassBar.SHAMAN = function(player)
    return {
        -- 元素
        {
            [1] = {'狼', '一键辅助', '地缚', '风剪', '跑'},
            [61] = {'治疗之涌', '阵风', nil, nil, '星界转移', nil, nil, nil, nil, '复生', '天怒'}
        },
        -- 增强
        {},
        -- 恢复
        {
            [1] = {'雨', '一键辅助', '地缚', '风剪', '跑', '净化'},
            [61] = {'恢复', nil, nil, nil, '治疗之潮图腾', nil, nil, nil, nil, '复生', '天怒'}
        }
    }
end
