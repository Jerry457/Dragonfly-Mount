STRINGS.SKIN_NAMES.saddle_dragonfly_yule = "冬季盛宴"
STRINGS.SKIN_NAMES.saddle_dragonfly_moonmaw = "月光龙蝇"
STRINGS.SKIN_NAMES.saddle_dragonfly_antlion = "蚁狮"

local function SetCharacterDescribe(character, prefab, data)
    STRINGS.CHARACTERS[character] = STRINGS.CHARACTERS[character] or {}
    STRINGS.CHARACTERS[character].DESCRIBE = STRINGS.CHARACTERS[character].DESCRIBE or {}
    STRINGS.CHARACTERS[character].DESCRIBE[prefab] = data
end

STRINGS.NAMES.DRAGONFLY_MOUNT = "友好龙蝇"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLY_MOUNT = {
    BABY = "它曾是个可怕的巨兽，现在却是个小小的萌物。",
    TEEN = "它正在成长，力量逐渐显现，但仍带着几分稚气。",
    ADULT = "它已完全成长，威严而可靠，是无可替代的伙伴。",
    HUNGRY = "它饿了，这样可长不大。",
}

STRINGS.NAMES.DRAGONFLY_MOUNT_BABY = "龙蝇宝宝"
STRINGS.NAMES.DRAGONFLY_MOUNT_TEEN = "青年龙蝇"

STRINGS.NAMES.DRAGONFLY_BELL = "龙铃"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLY_BELL = "交朋友好简单。"
STRINGS.RECIPE_DESC.DRAGONFLY_BELL = "一个用来召唤你友好龙蝇的铃铛。"

STRINGS.NAMES.DRAGONFLY_BELL_OPAL = "彩虹龙铃"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLY_BELL_OPAL = "交朋友好简单。"
STRINGS.RECIPE_DESC.DRAGONFLY_BELL_OPAL = "一个用来召唤你友好龙蝇的铃铛。"

STRINGS.NAMES.SADDLE_DRAGONFLY = "龙蝇鞍"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SADDLE_DRAGONFLY = "一匹适合龙蝇的鞍。"
STRINGS.RECIPE_DESC.SADDLE_DRAGONFLY = "给你的龙蝇朋友装上鞍。"

STRINGS.NAMES.DRAGONFLY_MOUNT_EGG = "龙蝇蛋"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLY_MOUNT_EGG = {
    GENERIC = "一颗神秘的龙蝇蛋。",
    WAXED = "蜡封住了蛋壳，再也不会孵化了。",
}
SetCharacterDescribe("WILSON", "DRAGONFLY_MOUNT_EGG", { WAXED = "蜡封住了蛋壳，再也不会孵化了。" })
SetCharacterDescribe("WILLOW", "DRAGONFLY_MOUNT_EGG", { WAXED = "连一点温度都没了，真没劲。" })
SetCharacterDescribe("WOLFGANG", "DRAGONFLY_MOUNT_EGG", { WAXED = "蛋不动了！蛋死了吗？害怕！" })
SetCharacterDescribe("WX78", "DRAGONFLY_MOUNT_EGG", { WAXED = "有机体已妥善保存，不错。" })
SetCharacterDescribe("WENDY", "DRAGONFLY_MOUNT_EGG", { WAXED = "永远不会降生……真令人羡慕。" })
SetCharacterDescribe("WICKERBOTTOM", "DRAGONFLY_MOUNT_EGG", { WAXED = "蜂蜡气密层中止了胚胎发育。" })
SetCharacterDescribe("WOODIE", "DRAGONFLY_MOUNT_EGG", { WAXED = "这蛋哪儿也去不了了，嗯。" })
SetCharacterDescribe("WAXWELL", "DRAGONFLY_MOUNT_EGG", { WAXED = "蜡做的牢笼，真是贴切。" })
SetCharacterDescribe("WATHGRITHR", "DRAGONFLY_MOUNT_EGG", { WAXED = "里面的火焰被掐灭了！" })
SetCharacterDescribe("WEBBER", "DRAGONFLY_MOUNT_EGG", { WAXED = "我们再也听不到里面的声音了……" })
SetCharacterDescribe("WINONA", "DRAGONFLY_MOUNT_EGG", { WAXED = "封死了，现在也没啥办法了。" })
SetCharacterDescribe("WORTOX", "DRAGONFLY_MOUNT_EGG", { WAXED = "没有灵魂能逃出这蜡壳。" })
SetCharacterDescribe("WORMWOOD", "DRAGONFLY_MOUNT_EGG", { WAXED = "卡住了。不长了。小蛋蛋好可怜。" })
SetCharacterDescribe("WARLY", "DRAGONFLY_MOUNT_EGG", { WAXED = "保存了，但不是美味的那种。" })
SetCharacterDescribe("WURT", "DRAGONFLY_MOUNT_EGG", { WAXED = "呃噗，蛋被封住了，没宝宝了。" })
SetCharacterDescribe("WALTER", "DRAGONFLY_MOUNT_EGG", { WAXED = "就像琥珀里的虫子一样！" })
SetCharacterDescribe("WANDA", "DRAGONFLY_MOUNT_EGG", { WAXED = "时间在这颗蛋上静止了。永远。" })

STRINGS.NAMES.DRAGONFLY_MOUNT_EGG_CRACKED = "龙蝇蛋"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLY_MOUNT_EGG_CRACKED = {
    COLD = "它正在变冷，我觉得这不好。",
	COMFY = "我几乎能想象它在微笑。",
    GENERIC = "它正在孵化！",
    WAXED = "蜡封住了蛋壳，再也不会孵化了。",
}
SetCharacterDescribe("WILSON", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "蜡封住了蛋壳，再也不会孵化了。" })
SetCharacterDescribe("WILLOW", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "连一点温度都没了，真没劲。" })
SetCharacterDescribe("WOLFGANG", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "蛋不动了！蛋死了吗？害怕！" })
SetCharacterDescribe("WX78", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "有机体已妥善保存，不错。" })
SetCharacterDescribe("WENDY", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "永远不会降生……真令人羡慕。" })
SetCharacterDescribe("WICKERBOTTOM", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "蜂蜡气密层中止了胚胎发育。" })
SetCharacterDescribe("WOODIE", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "这蛋哪儿也去不了了，嗯。" })
SetCharacterDescribe("WAXWELL", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "蜡做的牢笼，真是贴切。" })
SetCharacterDescribe("WATHGRITHR", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "里面的火焰被掐灭了！" })
SetCharacterDescribe("WEBBER", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "我们再也听不到里面的声音了……" })
SetCharacterDescribe("WINONA", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "封死了，现在也没啥办法了。" })
SetCharacterDescribe("WORTOX", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "没有灵魂能逃出这蜡壳。" })
SetCharacterDescribe("WORMWOOD", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "卡住了。不长了。小蛋蛋好可怜。" })
SetCharacterDescribe("WARLY", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "保存了，但不是美味的那种。" })
SetCharacterDescribe("WURT", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "呃噗，蛋被封住了，没宝宝了。" })
SetCharacterDescribe("WALTER", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "就像琥珀里的虫子一样！" })
SetCharacterDescribe("WANDA", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "时间在这颗蛋上静止了。永远。" })

STRINGS.CHARACTERS.GENERIC.ANNOUNCE_DRAGONFLY_NEED_SADDLE = "我需要给它装上鞍才能骑乘它。"
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_DRAGONFLY_NEED_FOOD = "我需要给它喂食才能骑乘它。"

STRINGS.CHARACTERS.GENERIC.ANNOUNCE_NOT_DRAGONFLY_SADDLE = "这个鞍不适合龙蝇。"

STRINGS.CHARACTERS.GENERIC.ANNOUNCE_DRAGONFLY_GOTO_PLAYER = "龙龙过来这儿！"

STRINGS.DRAGONFLY_SKILLS = {
    TAUNT = "暴怒",
    TRANSFORM = "浴火",
    RAGE_METER = "怒气",
}

STRINGS.SIGNS.MENU.PROMPT_DRAGONFLY = "为这只龙蝇命名"

STRINGS.NAMES.DRAGONFLY_BUDDY_NAME = "{buddy}的龙蝇"

STRINGS.DRAGONFLYNAMING =
{
    DRAGONFLYNAMES =
    {
        "龙龙",
        "龙当劳",
        "龙德基",
        "火翼",
        "炽焰",
        "蝇蝇",
        "火花",
        "飞天小火龙",
        "龙大了",
        "焰主",
        "炎龙",
        "大火龙",
        "火火的龙",
        "暴怒龙",
        "火焰使者",
        "燃烧者",
        "大巴掌",
        "小翅膀",
        "火焰宝宝",
        "龙傲天",
        "火焰小子",
        "龙娘",
        "龙袍",
        "奶龙",
        "哈基龙",
        "火龙果",
        "大蚊子",
        "大苍蝇",
        "大开门",
        "呆龙",
        "棘背龙",
        "大威天龙",
        "蝇雄联盟",
        "无牙仔",
        "龙王",
        "喷火龙",
    },
}
