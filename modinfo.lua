-- This information tells other players more about the mod
name = "Move!!Dragonfly"
version = "26.06.04"

local ZH = (locale == "zh" or locale == "zhr")

local desc_zh = "·在饥荒世界中，挑战并击败强大的BOSS——龙蝇，即可获得珍贵的龙蝇蛋。\n·收集龙蝇蛋后，你可以进行孵化，耐心等待小龙蝇破壳而出。\n·龙蝇孵化后，需要通过喂养使其逐渐成长，待龙蝇完全长大，你将可以骑乘它穿梭于饥荒世界，解锁全新的移动体验！"

local desc_en = "·Defeat the mighty Dragonfly boss to obtain a precious Dragonfly Egg.\n·Incubate the egg and wait for the baby dragonfly to hatch.\n·Feed and raise it through its growth stages. Once fully grown, ride your dragonfly across the Constant!"

description = ZH and desc_zh or desc_en
author = "WIGFRID、Guto、jerry457"

-- This is the URL name of the mod's thread on the forum; the part after the ? and before the first & in the url
forumthread = ""

folder_name = folder_name or "workshop-"
if not folder_name:find("workshop-") then
    name = name .. "-dev"
end

-- This lets other players know if your mod is out of date, update it to match the current version in the game
api_version = 10

-- Compatible with Don't Starve Together
dst_compatible = true --兼容联机

-- Not compatible with Don't Starve
dont_starve_compatible = false --不兼容原版
reign_of_giants_compatible = false --不兼容巨人DLC

-- Character mods need this set to true
all_clients_require_mod = true --所有人mod

priority = -1

icon_atlas = "modicon.xml" --mod图标
icon = "modicon.tex"

-- The mod's tags displayed on the server list
server_filter_tags = {  --服务器标签
    "dragonfly_mount",
}



local function AddSetting(name, label, hover, default, options)
    return {
        name = name,
        label = label,
        hover = hover,
        options = options,
        default = default
    }
end

local mult_options = {
    {description="0.25",data=0.25},
    {description="0.5",data=0.5},
    {description="0.75",data=0.75},
    {description="1.0",data=1.0},
    {description="1.25",data=1.25},
    {description="1.5",data=1.5},
    {description="1.75",data=1.75},
    {description="2.0",data=2.0},
}

local grow_days = {
    {description="1",data=1},
    {description="3",data=3},
    {description="5",data=5},
    {description="7",data=7},
    {description="9",data=9},
    {description="11",data=11},
}

local hunger_rate_options = {
    {description="1.0",data=1.0},
    {description="0.75",data=0.75},
    {description="0.5",data=0.5},
    {description="0.25",data=0.25},
    {description="0.1",data=0.1},
}

configuration_options = {
    ZH and
    AddSetting("damage_mult", "龙蝇伤害系数", "龙蝇的攻击伤害倍率，1.0为默认(150)", 1.0, mult_options)
    or
    AddSetting("damage_mult", "Damage Mult", "Dragonfly attack damage multiplier, 1.0 is default (150)", 1.0, mult_options)
    ,

    ZH and
    AddSetting("health_mult", "龙蝇生命系数", "龙蝇的最大生命值倍率，1.0为默认(5500)", 1.0, mult_options)
    or
    AddSetting("health_mult", "Health Mult", "Dragonfly max health multiplier, 1.0 is default (5500)", 1.0, mult_options)
    ,

    ZH and
    AddSetting("grow_days", "成长天数", "龙蝇从幼年到成年所需的游戏天数", 5, grow_days)
    or
    AddSetting("grow_days", "Grow Days", "Game days for dragonfly to grow from baby to adult", 5, grow_days)
    ,

    ZH and
    AddSetting("hunger_rate_mult", "饥饿消耗系数", "龙蝇每秒饥饿消耗速率的倍率，1.0为默认(300/天)", 1.0, hunger_rate_options)
    or
    AddSetting("hunger_rate_mult", "Hunger Rate Mult", "Dragonfly hunger drain rate multiplier, 1.0 is default (300/day)", 1.0, hunger_rate_options)
}
