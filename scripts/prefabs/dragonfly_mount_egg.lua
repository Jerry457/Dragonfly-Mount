local assets =
{
    Asset("ANIM", "anim/dragonfly_mount_egg.zip"),
    Asset("ANIM", "anim/dragonfly_mount_baby.zip"),
}

local WAX_FADE_IN_TIME = 0.8
local WAX_FATE_TIME = 0.7
local WAX_FADE_OUT_TIME = 1.5
local WAX_DARK_MULTCOLOR = {0.2, 0.2, 0.2, 1}

local loot_cold =
{
    "rocks",
    "dragon_scales",
}

local function PlaySound(inst, sound)
    inst.SoundEmitter:PlaySound(sound)
end

local function SpawnBabyDragonfly(inst)
    if inst.dragonfly_spawned then
        return
    end
    inst.dragonfly_spawned = true

    if inst.components.lootdropper == nil then
        inst:AddComponent("lootdropper")
    end

    -- local bell = inst.components.lootdropper:SpawnLootPrefab("dragonfly_bell")

    local baby = SpawnPrefab("dragonfly_mount")
    baby.Transform:SetPosition(inst.Transform:GetWorldPosition())
    baby.components.growable:SetStage(1)
    baby.components.growable:StartGrowing()

    -- bell.components.useabletargeteditem:StartUsingItem(baby, nil)

    inst:Remove()
end

local function StartSpawn(inst)
    inst.components.inventoryitem.canbepickedup = false
    inst.AnimState:AddOverrideBuild("dragonfly_mount_baby_build")
    inst.AnimState:PlayAnimation("hatch")

    inst:DoTaskInTime(34 * FRAMES, PlaySound, "dontstarve/creatures/together/lavae/egg_bounce")
    inst:DoTaskInTime(44 * FRAMES, PlaySound, "dontstarve/creatures/together/lavae/egg_hatch")

    inst:ListenForEvent("animover", SpawnBabyDragonfly)
end

local function DropLoot(inst)
    if inst.components.lootdropper == nil then
        inst:AddComponent("lootdropper")
    end
    inst.components.lootdropper:SetLoot(loot_cold)
    inst.components.lootdropper:DropLoot()
end

local function CheckHatch(inst)
    if inst.components.playerprox ~= nil and
        inst.components.playerprox:IsPlayerClose() and
        inst.components.hatchable.state == "hatch" and
        not inst.components.inventoryitem:IsHeld() then
        StartSpawn(inst)
    end
end

local function OnDropped(inst)
    if inst.components.hatchable then
        inst.components.hatchable:StartUpdating()
        CheckHatch(inst)
    end
end

local function OnPutInInventory(inst)
    if inst.components.hatchable then
        inst.components.hatchable:StopUpdating()
    end
end

local function OnLoadPostPass(inst)
    if inst.components.inventoryitem:IsHeld() then
        OnPutInInventory(inst)
    end
end

local function OnHatchState(inst, state)
    if state == "crack" then
        local cracked = SpawnPrefab("dragonfly_mount_egg_cracked")
        cracked.Transform:SetPosition(inst.Transform:GetWorldPosition())
        cracked.AnimState:PlayAnimation("crack")
        inst:DoTaskInTime(14 * FRAMES, PlaySound, "dontstarve/creatures/together/lavae/egg_crack")
        inst:DoTaskInTime(22 * FRAMES, PlaySound, "dontstarve/creatures/together/lavae/egg_bounce")
        cracked.AnimState:PushAnimation("happy", true)
        inst:Remove()
    elseif state == "uncomfy" then
        --Lavae egg can never be too hot
        if inst.components.hatchable.toocold then
            inst.AnimState:PlayAnimation("idle_cold", true)
            inst.SoundEmitter:PlaySound("dontstarve/creatures/together/lavae/egg_shiver")
        end
    elseif state =="comfy" then
        inst.AnimState:PlayAnimation("happy", true)
    elseif state == "hatch" then
        CheckHatch(inst)
    elseif state == "dead" then
        --inst:DoTaskInTime(15 * FRAMES, PlaySound, "dontstarve/creatures/egg/egg_cold_freeze")
        inst:DoTaskInTime(16 * FRAMES, PlaySound, "dontstarve/creatures/together/lavae/egg_deathpoof")
        inst:DoTaskInTime(43 * FRAMES, PlaySound, "dontstarve/creatures/together/lavae/egg_deathcrack")
        inst:DoTaskInTime(42 * FRAMES, DropLoot)
        inst.components.inventoryitem.canbepickedup = false
        inst.persists = false
        inst.AnimState:PlayAnimation("toocold")
        inst:ListenForEvent("animover", inst.Remove)
    end
end

local function describe(inst)
    if inst:HasTag("waxedplant") then
        return "WAXED"
    end
    local state = inst.components.hatchable.state
    return (state == "uncomfy" and "COLD")
        or (state == "comfy" and "COMFY")
        or "GENERIC"
end

local function oversized_onequip(inst, owner)
	local swap = inst.components.symbolswapdata
    owner.AnimState:OverrideSymbol("swap_body", swap.build, swap.symbol)
end

local function oversized_onunequip(inst, owner)
    owner.AnimState:ClearOverrideSymbol("swap_body")
end

local OVERSIZED_PHYSICS_RADIUS = 0.1

local function OnWaxed(inst, doer, waxitem)
    if inst:HasTag("waxedplant") then
        return false
    end

    inst:AddTag("waxedplant")

    inst:RemoveTag("waxable")
    inst:RemoveTag("needswaxspray")
    inst:RemoveComponent("waxable")

    if inst.components.hatchable then
        inst.components.hatchable:StopUpdating()
    end
    inst:RemoveComponent("hatchable")
    inst:RemoveComponent("playerprox")

    inst.AnimState:PlayAnimation("idle", true)

    local fx = SpawnPrefab("beeswax_spray_fx")
    if fx ~= nil then
        fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    end

    inst:AddComponent("colourtweener")
    inst.components.colourtweener:StartTween(WAX_DARK_MULTCOLOR, WAX_FADE_IN_TIME, function()
        inst:DoTaskInTime(WAX_FATE_TIME, function()
            if inst.components.colourtweener then
                inst.components.colourtweener:StartTween({1, 1, 1, 1}, WAX_FADE_OUT_TIME, function()
                    inst:RemoveComponent("colourtweener")
                end)
            end
        end)
    end)

    return true
end

local function OnSave(inst, data)
    if inst:HasTag("waxedplant") then
        data.waxed = true
    end
end

local function OnLoad(inst, data)
    if data and data.waxed then
        inst:AddTag("waxedplant")
        inst:RemoveTag("waxable")
        inst:RemoveTag("needswaxspray")
        inst:RemoveComponent("waxable")
        if inst.components.hatchable then
            inst.components.hatchable:StopUpdating()
        end
        inst:RemoveComponent("hatchable")
        inst:RemoveComponent("playerprox")
        inst.AnimState:PlayAnimation("idle", true)
    end
end

local function onhammered(inst, worker)
    inst.AnimState:PlayAnimation("hit_break")
    inst:ListenForEvent("animover", function()
        DropLoot(inst)
        inst:Remove()
    end)
end

local function onhit(inst, worker)
    inst.AnimState:PlayAnimation("hit")
end

local function common_fn(anim, is_waxable)
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    inst:AddTag("heavy")

    if is_waxable then
        inst:AddTag("waxable")
        inst:AddTag("needswaxspray")
    end

    MakeHeavyObstaclePhysics(inst, OVERSIZED_PHYSICS_RADIUS)
    inst:SetPhysicsRadiusOverride(OVERSIZED_PHYSICS_RADIUS)

    inst.AnimState:SetBuild("dragonfly_mount_egg")
    inst.AnimState:SetBank("dragonfly_mount_egg")
    inst.AnimState:PlayAnimation(anim)

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("heavyobstaclephysics")
    inst.components.heavyobstaclephysics:SetRadius(OVERSIZED_PHYSICS_RADIUS)

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.cangoincontainer = false
    inst.components.inventoryitem:SetSinks(true)

    inst:AddComponent("equippable")
    inst.components.equippable.equipslot = EQUIPSLOTS.BODY
    inst.components.equippable:SetOnEquip(oversized_onequip)
    inst.components.equippable:SetOnUnequip(oversized_onunequip)
    inst.components.equippable.walkspeedmult = TUNING.HEAVY_SPEED_MULT

    inst:AddComponent("symbolswapdata")
    inst.components.symbolswapdata:SetData("dragonfly_mount_egg", "swap_body")

    inst:AddComponent("inspectable")
    inst.components.inspectable.getstatus = describe
    inst:AddComponent("hatchable")

    inst.components.hatchable:SetOnState(OnHatchState)
    inst.components.hatchable:SetCrackTime(TUNING.LAVAE_HATCH_CRACK_TIME)
    inst.components.hatchable:SetHatchTime(TUNING.LAVAE_HATCH_TIME)
    inst.components.hatchable:SetHatchFailTime(TUNING.LAVAE_HATCH_FAIL_TIME)
    inst.components.hatchable:SetHeaterPrefs(true, true, true)
    inst.components.hatchable:StartUpdating()

    inst.components.inventoryitem:SetOnDroppedFn(OnDropped)
    inst.components.inventoryitem:SetOnPutInInventoryFn(OnPutInInventory)

    inst.OnSave = OnSave
    inst.OnLoad = OnLoad
    inst.OnLoadPostPass = OnLoadPostPass
    inst.StartSpawn = StartSpawn
    inst.SpawnBabyDragonfly = SpawnBabyDragonfly

    return inst
end

local function default()
    local inst = common_fn("idle", true)

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("waxable")
    inst.components.waxable:SetWaxfn(OnWaxed)
    inst.components.waxable:SetNeedsSpray(true)

    inst:AddComponent("workable")
    inst.components.workable:SetWorkAction(ACTIONS.HAMMER)
    inst.components.workable:SetWorkLeft(4)
    inst.components.workable:SetOnFinishCallback(onhammered)
    inst.components.workable:SetOnWorkCallback(onhit)

    return inst
end

local function cracked()
    local inst = common_fn("happy", true)

    if not TheWorld.ismastersim then
        return inst
    end

    inst.components.symbolswapdata:SetData("dragonfly_mount_egg", "swap_body_cracked")

    inst.components.hatchable.state = "comfy"

    inst:AddComponent("playerprox")
    inst.components.playerprox:SetDist(4, 6)
    inst.components.playerprox:SetOnPlayerNear(CheckHatch)

    inst:AddComponent("waxable")
    inst.components.waxable:SetWaxfn(OnWaxed)
    inst.components.waxable:SetNeedsSpray(true)

    return inst
end

return Prefab("dragonfly_mount_egg", default, assets),
    Prefab("dragonfly_mount_egg_cracked", cracked, assets)
