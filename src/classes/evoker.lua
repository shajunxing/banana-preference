BananaClassTalent.EVOKER = function(player)
    return {
        -- 湮灭
        'CsbBV7//nP39x/JJympTqouKSAAAAAAAAAAAAzMmhxsMzMYmxMMmZyYmpZYWmxMzMzMsNDgZwMDGDAYwGsMGNWGQmJAbYG',
        -- 恩护
        'CwbBV7//nP39x/JJympTqouKSAAAAAAmZmZMMzMMzMYmhNjhBAAYmxMMmx0YmZAAAAmZmmhZmBjBAG2GziFWswAzMN0MGWMA',
        ''
    }
end

BananaClassMacro.EVOKER = function(player)
    return {
        ['跑'] = '#showtooltip\n/cast [known:青铜龙的祝福,nocombat,outdoors] 青铜龙的祝福\n/use [nocombat,outdoors] !' .. player.recommend_mount .. '\n/cast [combat][indoors] 悬空\n',
        ['自疗'] = '#showtooltip\n/cast [@player] 活化烈焰\n',
        ['翡翠'] = '#showtooltip\n/cast [@player] 翡翠之花\n',
        ['活化'] = '#showtooltip\n/targetenemy [noharm][dead]\n/startattack\n/cast [nochanneling] 活化烈焰\n',
        ['裂解'] = '#showtooltip\n/targetenemy [noharm][dead]\n/startattack\n/cast [nochanneling] 裂解\n',
        ['吐息'] = '#showtooltip\n/cast [channeling:火焰吐息] 火焰吐息\n/cast [channeling:永恒之涌] 永恒之涌\n/cast [channeling:梦境吐息] 梦境吐息\n/castsequence [known:永恒之涌] reset=30 火焰吐息,永恒之涌\n/castsequence [known:梦境吐息] reset=30 火焰吐息,梦境吐息\n/cast 火焰吐息\n'
    }
end

BananaClassBar.EVOKER = function(player)
    local class_bars = {
        -- 湮灭
        [1] = {
            [1] = {'火焰吐息', '碧蓝打击', '葬火', '镇压', '跑', '悬空'},
            [61] = {'自疗', '翡翠', '深呼吸', '狂龙之怒', '黑曜鳞片', '扫尾', '飞翼打击'}
        },
        -- 恩护
        [2] = {
            [1] = {'火焰吐息', '活化烈焰', '深呼吸', '镇压', '跑', '自然平衡', '微风', nil, nil, '翱翔', '扫尾', '飞翼打击'},
            [61] = {'活化烈焰', '翡翠', '梦境吐息', '青翠之拥', '灼烧之焰', '回溯', '守护巨龙之怒', nil, nil, '青铜龙的祝福', '幻容', '面随心动'}
        },
        -- 增辉
        [3] = {
            [1] = {'山崩', '一键辅助', '深呼吸', '镇压', '跑', '悬空'},
            [61] = {'自疗', '翡翠', nil, nil, '黑曜鳞片'}
        },
        -- 无天赋状态
        [5] = {}
    }
    return class_bars
end
