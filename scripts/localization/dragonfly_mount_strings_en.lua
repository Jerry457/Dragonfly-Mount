STRINGS.NAMES.DRAGONFLY_MOUNT = "Friendly dragonfly"

local function SetCharacterDescribe(character, prefab, data)
    STRINGS.CHARACTERS[character] = STRINGS.CHARACTERS[character] or {}
    STRINGS.CHARACTERS[character].DESCRIBE = STRINGS.CHARACTERS[character].DESCRIBE or {}
    STRINGS.CHARACTERS[character].DESCRIBE[prefab] = data
end
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLY_MOUNT = {
    BABY = "It was once a fearsome beast, but now it's just a tiny, adorable creature.",
    TEEN = "It's growing stronger, with its power emerging, yet still a bit immature.",
    ADULT = "It has fully grown, majestic and reliable, an irreplaceable companion.",
    HUNGRY = "It's hungry, it won't grow like this.",
}

STRINGS.NAMES.DRAGONFLY_MOUNT_BABY = "Baby dragonfly"
STRINGS.NAMES.DRAGONFLY_MOUNT_TEEN = "Teen dragonfly"

STRINGS.NAMES.DRAGONFLY_BELL = "Dragonfly bell"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLY_BELL = "Making friends is so easy."
STRINGS.RECIPE_DESC.DRAGONFLY_BELL = "A bell to call your friendly dragonfly."

STRINGS.NAMES.DRAGONFLY_BELL_OPAL = "Opal dragonfly bell"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLY_BELL_OPAL = "Making friends is so easy."
STRINGS.RECIPE_DESC.DRAGONFLY_BELL_OPAL = "A bell to call your friendly dragonfly."

STRINGS.NAMES.SADDLE_DRAGONFLY = "Dragonfly saddle"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.SADDLE_DRAGONFLY = "A saddle fit for a dragonfly."
STRINGS.RECIPE_DESC.SADDLE_DRAGONFLY = "Saddle up your dragonfly friend."

STRINGS.NAMES.DRAGONFLY_MOUNT_EGG = "Dragonfly egg"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLY_MOUNT_EGG = {
    GENERIC = "A mysterious dragonfly egg.",
    WAXED = "The wax sealed the shell. It'll never hatch.",
}
SetCharacterDescribe("WILSON", "DRAGONFLY_MOUNT_EGG", { WAXED = "Wax sealed the shell, no hatching now." })
SetCharacterDescribe("WILLOW", "DRAGONFLY_MOUNT_EGG", { WAXED = "Not even warm anymore. Boring." })
SetCharacterDescribe("WOLFGANG", "DRAGONFLY_MOUNT_EGG", { WAXED = "Egg not moving! Is dead? Wolfgang scared!" })
SetCharacterDescribe("WX78", "DRAGONFLY_MOUNT_EGG", { WAXED = "ORGANIC PROPERLY PRESERVED. GOOD." })
SetCharacterDescribe("WENDY", "DRAGONFLY_MOUNT_EGG", { WAXED = "Never to be born... how envious." })
SetCharacterDescribe("WICKERBOTTOM", "DRAGONFLY_MOUNT_EGG", { WAXED = "Beeswax airtight seal halted development." })
SetCharacterDescribe("WOODIE", "DRAGONFLY_MOUNT_EGG", { WAXED = "That egg ain't going nowhere, eh." })
SetCharacterDescribe("WAXWELL", "DRAGONFLY_MOUNT_EGG", { WAXED = "A prison of wax. How fitting." })
SetCharacterDescribe("WATHGRITHR", "DRAGONFLY_MOUNT_EGG", { WAXED = "The flame within has been snuffed out!" })
SetCharacterDescribe("WEBBER", "DRAGONFLY_MOUNT_EGG", { WAXED = "We can't hear anything inside anymore..." })
SetCharacterDescribe("WINONA", "DRAGONFLY_MOUNT_EGG", { WAXED = "Sealed shut. Not much we can do now." })
SetCharacterDescribe("WORTOX", "DRAGONFLY_MOUNT_EGG", { WAXED = "No soul will escape this waxy shell." })
SetCharacterDescribe("WORMWOOD", "DRAGONFLY_MOUNT_EGG", { WAXED = "Stuck. No grow. Sad little egg." })
SetCharacterDescribe("WARLY", "DRAGONFLY_MOUNT_EGG", { WAXED = "Preserved, but not in a delicious way." })
SetCharacterDescribe("WURT", "DRAGONFLY_MOUNT_EGG", { WAXED = "Glurph, egg all sealed up, no baby coming." })
SetCharacterDescribe("WALTER", "DRAGONFLY_MOUNT_EGG", { WAXED = "It's like a bug trapped in amber!" })
SetCharacterDescribe("WANDA", "DRAGONFLY_MOUNT_EGG", { WAXED = "Time stands still for this egg. Forever." })

STRINGS.NAMES.DRAGONFLY_MOUNT_EGG_CRACKED = "Dragonfly egg"
STRINGS.CHARACTERS.GENERIC.DESCRIBE.DRAGONFLY_MOUNT_EGG_CRACKED = {
    COLD = "It's getting cold, and I don't like it.",
	COMFY = "I can almost imagine it smiling.",
    GENERIC = "It's hatching!",
    WAXED = "The wax sealed the shell. It'll never hatch.",
}
SetCharacterDescribe("WILSON", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "Wax sealed the shell, no hatching now." })
SetCharacterDescribe("WILLOW", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "Not even warm anymore. Boring." })
SetCharacterDescribe("WOLFGANG", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "Egg not moving! Is dead? Wolfgang scared!" })
SetCharacterDescribe("WX78", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "ORGANIC PROPERLY PRESERVED. GOOD." })
SetCharacterDescribe("WENDY", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "Never to be born... how envious." })
SetCharacterDescribe("WICKERBOTTOM", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "Beeswax airtight seal halted development." })
SetCharacterDescribe("WOODIE", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "That egg ain't going nowhere, eh." })
SetCharacterDescribe("WAXWELL", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "A prison of wax. How fitting." })
SetCharacterDescribe("WATHGRITHR", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "The flame within has been snuffed out!" })
SetCharacterDescribe("WEBBER", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "We can't hear anything inside anymore..." })
SetCharacterDescribe("WINONA", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "Sealed shut. Not much we can do now." })
SetCharacterDescribe("WORTOX", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "No soul will escape this waxy shell." })
SetCharacterDescribe("WORMWOOD", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "Stuck. No grow. Sad little egg." })
SetCharacterDescribe("WARLY", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "Preserved, but not in a delicious way." })
SetCharacterDescribe("WURT", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "Glurph, egg all sealed up, no baby coming." })
SetCharacterDescribe("WALTER", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "It's like a bug trapped in amber!" })
SetCharacterDescribe("WANDA", "DRAGONFLY_MOUNT_EGG_CRACKED", { WAXED = "Time stands still for this egg. Forever." })

STRINGS.CHARACTERS.GENERIC.ANNOUNCE_DRAGONFLY_NEED_SADDLE = "I need to saddle it before I can ride it."
STRINGS.CHARACTERS.GENERIC.ANNOUNCE_DRAGONFLY_NEED_FOOD = "I need to feed it before I can ride it."

STRINGS.CHARACTERS.GENERIC.ANNOUNCE_NOT_DRAGONFLY_SADDLE = "This saddle won't do for a dragonfly."

STRINGS.CHARACTERS.GENERIC.ANNOUNCE_DRAGONFLY_GOTO_PLAYER = "Hey, Dragonfly, over here!"

STRINGS.DRAGONFLY_SKILLS = {
    TAUNT = "Taunt",
    TRANSFORM = "Transform",
    RAGE_METER = "Rage Meter",
}

STRINGS.SIGNS.MENU.PROMPT_DRAGONFLY = "Name This Dragonfly"

STRINGS.NAMES.DRAGONFLY_BUDDY_NAME = "{buddy}'s Dragonfly"

STRINGS.DRAGONFLYNAMING =
{
    DRAGONFLYNAMES =
    {
        "Flamewing", -- 火焰之翼
        "Scorch", -- 灼烧
        "Ember", -- 余烬
        "Pyra", -- 火焰女神
        "Blaze", -- 火焰
        "Flareon", -- 闪焰
        "Cinder", -- 煤渣
        "Ashen", -- 灰烬
        "Sizzle", -- 嘶嘶
        "Pyro", -- 火焰
        "Inferno", -- 地狱火
        "Smolder", -- 闷烧
        "Flicker", -- 闪烁
        "Glint", -- 闪光
        "Radiance", -- 光辉
        "Spark", -- 火花
        "Kindle", -- 点燃
        "Flare", -- 闪耀
        "Torch", -- 火炬
        "Emberly", -- 余烬
        "Burnie", -- 小火
        "Charcoal", -- 木炭
        "Fiero", -- 火热
    },
}
