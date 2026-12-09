BananaClassTalent.DRUID = function(player)
    return {
        -- 平衡
        '',
        -- 野性
        'CcGAOB00+EWim5ji+N0ScDXt8DAAAAAwgZWYmZmZGjNWmZbmZmZmZAAAAYJYYgZmpmxswMzMGGAAAAAAYAAAAAyY2GzMz2MbNbzstAmZAWWmZYAAAMzG',
        -- 守护
        'CgGA8cL7tpvige+kkmGM9zUPWDAAAAAAAAAAAgZmZwYGzsM2MzMjlBGMGNRmZWGzMzsMmBAAAAAAzsNDYZxMYMLDgpAAAAbwMDYzYYwMLsBgBA',
        -- 恢复
        ''
    }
end

BananaClassMacro.DRUID = function(player)
    return {
        ['跑'] = (function()
            if player.level < 20 then
                return '#showtooltip\n/cast [@player] 野性印记\n/use !' .. player.recommend_mount .. '\n'
            else
                -- 似乎布尔吉·黑心的时装帽偶尔在材质没加载完全的时候，会阻止显示自我姓名板
                return '#showtooltip\n/cancelaura [nocombat] 树皮术\n/cast [noform:3,outdoors][noform:3,swimming] 旅行形态\n/cast [noform:2/3,indoors][form:3,noflying] 猎豹形态\n/cast [form:2,indoors] 熊形态\n'
            end
        end)(),
        ['坐骑'] = '#showtooltip\n/cast [@player] 野性印记\n/use !' .. player.recommend_mount .. '\n',
        -- 回春术和潜心并用会有bug，如果猫形态用，会卡在人形态动作条
        ['潜行'] = '#showtooltip\n/cancelaura 树皮术\n/cancelaura 星辰坠落\n/stopattack\n/cast [known:影遁,combat] !影遁\n/cast [nocombat][stealth] !潜行\n',
        ['日月'] = '#showtooltip\n/startattack\n/castsequence [known:阳炎术] reset=target,combat,9 阳炎术,月火术\n/cast [noknown:阳炎术] 月火术\n/use [combat] 13\n/use [combat] 14\n',
        -- 星涌术跟碧玉疾风一样有重置casesequence的bug
        ['星涌'] = '#showtooltip\n/startattack\n/cast [known:星涌术] 星涌术;愤怒\n',
        ['野行'] = (function()
            if player.level < 70 then
                return '#showtooltip\n/cast [nocombat,nostealth] !潜行;斜掠\n'
            else
                return '#showtooltip\n/cast [noform:2,nocombat] 猎豹形态\n/cast [form:2,nocombat,nostealth] !潜行\n/cast [form:2,stealth] 斜掠\n/cast [form:2,combat,nochanneling] 万灵之召\n'
            end
        end)(),
        ['野性'] = '#showtooltip\n/cast [nochanneling]横扫\n/startattack\n/cast [combat,nochanneling] 猛虎之怒\n/use [combat,nochanneling] 13\n/use [combat,nochanneling] 14\n/use 梦境之种\n',
        ['野终'] = '#showtooltip\n/cast [nochanneling] 原始之怒\n',
        ['守行'] = '#showtooltip\n/cancelaura [nocombat] 树皮术\n/cast [noform:2,nocombat] 猎豹形态\n/cast [form:2,nocombat,nostealth] !潜行\n/cast [form:2,stealth] 斜掠\n/cast [form:2,combat] 撕碎\n/cast [form:1,combat] 痛击\n/cast [form:1,combat] 铁鬃\n/use [combat] 13\n/use [combat] 14\n',
        ['守护'] = (function()
            if player.level > 20 then
                return '#showtooltip\n/startattack\n/cast [nocombat] 横扫\n/castsequence [combat] reset=3 !月火术,!月火术,!月火术,!痛击\n/cast [mod] 低吼\n/cast [combat] 铁鬃\n/cast [known:刺藤,combat] 树皮术\n/use [combat] 13\n/use [combat] 14\n'
            else
                return '#showtooltip\n/startattack\n/cast [nocombat] !横扫\n/castsequence [combat] reset=3 !裂伤,!横扫,!月火术,!痛击\n/cast [mod] 低吼\n/cast [combat] 铁鬃\n/cast [known:刺藤,combat] 树皮术\n/use [combat] 13\n/use [combat] 14\n'
            end
        end)(),
        -- 非守护专精，裂伤不吃急速
        ['熊'] = '#showtooltip\n/startattack\n/cast [nocombat] 横扫\n/castsequence [combat] reset=6 !痛击,!横扫,!横扫,!横扫\n/use [combat] 13\n/use [combat] 14\n',
        ['缠绕'] = '#showtooltip\n/cast [known:群体缠绕,@player] 群体缠绕\n/cast [known:乌索尔旋风,@player] 乌索尔旋风\n',
        ['自疗'] = '#showtooltip\n/cast [known:狂暴回复,form:1] 狂暴回复;/cast [known:回春术,form,@player] 回春术;愈合\n',
        ['成长'] = '#showtooltip\n/cast [@player] 野性成长\n',
        -- [stealth] 确保手动按下影遁之后能正确潜行
        -- 影遁后，宏/cast !潜行 之后跟/cast别的形态，会导致潜行失效（变暗无法点击），退出重进才能恢复
        ['鸟行'] = '#showtooltip\n/cast [combat,form:4] 熊形态\n/cast [combat,form:1] 枭兽形态\n/cast [nocombat] 猎豹形态\n',
        ['树人'] = '#showtooltip\n/cast [@player] 自然之力\n',
        -- 枭兽形态可以上飞行坐骑，而动作条会变化为驭龙术动作条
    }
end

BananaClassBar.DRUID = function(player)
    local class_bars = {
        -- 平衡
        [1] = {
            [1] = {'猎豹形态', '枭兽形态', '星辰坠落', '日光术', '跑', '清除腐蚀'},
            -- 猫形态
            [73] = {'潜行', '枭兽形态', '星辰坠落', '日光术', '跑', '清除腐蚀'},
            -- 熊形态
            [97] = {'鸟行', '痛击', '裂伤', '日光术', '跑', '清除腐蚀'},
            -- 枭兽形态
            [109] = {'鸟行', '一键辅助', '星辰坠落', '日光术', '跑', '清除腐蚀'},
            -- 左下动作条
            [61] = {'自疗', nil, nil, nil, '树皮术', nil, nil, nil, '急奔', '坐骑', '潜行'}
        },
        -- 野性
        [2] = {
            [1] = {'猎豹形态', '熊形态', '熊形态', '熊形态', '跑', '愈合', '清除腐蚀'},
            -- 猫形态
            [73] = {'野行', '野性', '野终', '迎头痛击', '跑', '愈合', '清除腐蚀'},
            -- 熊形态
            [97] = {'猎豹形态', '熊', '裂伤', '迎头痛击', '跑', '愈合', '清除腐蚀'},
            -- 枭兽形态
            [109] = {},
            -- 左下动作条
            [61] = {'自疗', '野性冲锋', '台风', nil, '树皮术', '生存本能', '狂暴', nil, '急奔', '坐骑', '潜行'}
        },
        -- 守护
        [3] = {
            [1] = {'猎豹形态', '熊形态', '熊形态', '熊形态', '跑', '自疗', '清除腐蚀'},
            -- 猫形态
            [73] = {'守行', '熊形态', '熊形态', '熊形态', '跑', '自疗', '清除腐蚀'},
            -- 熊形态
            [97] = {'守行', '守护', '月火术', '迎头痛击', '跑', '自疗', '清除腐蚀'},
            -- 左下动作条
            [61] = {'狂暴回复', '野性冲锋', '夺魂咆哮', nil, '树皮术', '生存本能', '明月普照', nil, '急奔', '坐骑', '潜行'}
        },
        -- 恢复
        [4] = {
            [1] = {'猎豹形态', '枭兽形态', '成长', '自然之愈', '跑'},
            -- 猫形态
            [73] = {'潜行', '枭兽形态', '成长', '自然之愈', '跑'},
            -- 熊形态
            [97] = {'猎豹形态', '枭兽形态', '成长', '自然之愈', '跑'},
            -- 枭兽形态
            [109] = {'猎豹形态', '一键辅助', '成长', '自然之愈', '跑'},
            -- 左下动作条
            [61] = {'愈合', nil, nil, nil, '树皮术', nil, nil, nil, '急奔', '坐骑', '潜行'}
        },
        -- 无天赋状态
        [5] = {
            [1] = {'猎豹形态', '日月', '星涌', nil, '坐骑'},
            -- 猫形态
            [73] = {'潜行', '日月', '星涌', nil, '坐骑'},
            -- 左下动作条
            [61] = {'愈合', nil}
        }
    }
    return class_bars
end
