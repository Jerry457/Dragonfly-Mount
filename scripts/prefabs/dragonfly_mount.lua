local assets =
{
    -- bank
    Asset("ANIM", "anim/dragonfly_mount_baby.zip"),
    Asset("ANIM", "anim/dragonfly_mount_teen.zip"),
    Asset("ANIM", "anim/dragonfly_mount.zip"),
    --
    Asset("ANIM", "anim/dragonfly_mount_grow.zip"),
    -- build
    -- symbols: fire_engulf, small_puff_fx
    -- only used for adult state
    Asset("ANIM", "anim/dragonfly_mount_transform_fx.zip"),
}

local AnimSet = {
    baby = {
        skin_mode = "baby_skin",
        build = "dragonfly_mount_baby_build",
        bank = "dragonfly_mount_baby"
    },
    teen = {
        skin_mode = "teen_skin",
        build = "dragonfly_mount_teen_build",
        bank = "dragonfly_mount_teen"
    },
    adult = {
        skin_mode = "normal_skin",
        fire_skin_mode = "fire_skin",
        build = "dragonfly_mount_build",
        fire_build = "dragonfly_mount_fire_build",
        bank = "dragonfly_mount"
    }
}

local function PotentialRiderTest(inst, potential_rider)
    local talker = potential_rider.components.talker

    if not inst.components.rideable:IsSaddled() then
        if talker then
            talker:Say(GetString(potential_rider, "ANNOUNCE_DRAGONFLY_NEED_SADDLE"))
        end
        return false
    end

    local hungry = inst.components.hunger:GetPercent() <= 0
    if hungry then
        if talker then
            talker:Say(GetString(potential_rider, "ANNOUNCE_DRAGONFLY_NEED_FOOD"))
        end
        return false
    end

    local leader = inst.components.follower.leader -- Getting leader directly special case.
    if leader == nil or leader.components.inventoryitem == nil then
        return true
    end

    local leader_owner = leader.components.inventoryitem:GetGrandOwner()
    return (leader_owner == nil or leader_owner == potential_rider)
end

local function ApplyBuildOverrides(inst, animstate)
    local override_build = inst.AnimState:GetBuild()

    if animstate ~= nil and animstate ~= inst.AnimState then
        animstate:SetBank("wilsondragonfly")
        animstate:AddOverrideBuild(override_build)
        animstate:AddOverrideBuild("dragonfly_mount_transform_fx")
        inst.AnimState:SetSymbolHue("fire_engulf", inst.fire_hue or 0)
        if inst.fire_bloom then
            inst.AnimState:SetSymbolBloom("fire_engulf")
        else
            inst.AnimState:ClearSymbolBloom("fire_engulf")
        end
    end

end

local function ClearBuildOverrides(inst, animstate)
    local override_build = inst.AnimState:GetBuild()

    if animstate ~= nil and animstate ~= inst.AnimState then
        animstate:ClearOverrideBuild(override_build)
        animstate:ClearOverrideBuild("dragonfly_mount_transform_fx")
    end
end

local WRITE_TIMEOUT = 20

local function SetDragonflyBellOwner(inst, bell, bell_user)
    if inst.components.follower:GetLeader() == nil and bell ~= nil and bell.components.leader ~= nil then
        bell.components.leader:AddFollower(inst)
        inst.components.rideable:SetShouldSave(false)
        inst:ListenForEvent("onremove", inst._BellRemoveCallback, bell)

        inst.persists = false
        inst:UpdateDomestication()
        -- inst.components.knownlocations:ForgetLocation("herd")

        if bell_user ~= nil then
            inst.is_writing = true
            inst.components.writeable:BeginWriting(bell_user)
            inst:DoTaskInTime(WRITE_TIMEOUT, function(inst)
                inst.is_writing = false
            end)
        end

        return true
    else
        return false, "ALREADY_USED"
    end
end

local function UpdateDomestication(inst)
    -- inst.components.dragonfly_domesticatable
end

local function OnNamedByWriteable(inst, new_name, writer)
    inst.is_writing = false
    if inst.components.named ~= nil then
        inst.components.named:SetName(new_name, writer ~= nil and writer.userid or nil)
    end
end

local function OnWritingEnded(inst)
    inst.is_writing = false
    if not inst.components.writeable:IsWritten() then
        local leader = inst.components.follower:GetLeader()
        if leader ~= nil and leader.components.inventoryitem ~= nil then
            inst.components.follower:SetLeader(nil)
        end
    end
end

local function RemoveName(inst)
    inst.components.writeable:SetText(nil)
    inst.components.named:SetName(nil)
end

local function ClearBellOwner(inst)
    if inst._marked_for_despawn then
        -- We're marked for despawning, so don't disconnect anything,
        -- in case we get saved for real i.e. when despawning in caves.
        return
    end

    RemoveName(inst)

    local bell_leader = inst.components.follower:GetLeader()
    inst:RemoveEventCallback("onremove", inst._BellRemoveCallback, bell_leader)

    inst.components.follower:SetLeader(nil)
    inst.components.rideable:SetShouldSave(true)

    inst.persists = true

    inst:UpdateDomestication()

    inst.components.knownlocations:RememberLocation("spawnpoint", inst:GetPosition())
end

local function GetDragonflyBellOwner(inst)
    local leader = inst.components.follower:GetLeader()
    return (leader ~= nil
        and leader.components.inventoryitem ~= nil
        and leader.components.inventoryitem:GetGrandOwner())
        or nil
end

local TWEEN_TARGET = {0, 0, 0, 1}
local TWEEN_TIME = 13 * FRAMES
local function OnDespawnRequest(inst)
    local fx = SpawnPrefab("spawn_fx_medium")
    fx.Transform:SetPosition(inst.Transform:GetWorldPosition())
    inst._marked_for_despawn = true
    inst.components.colourtweener:StartTween(TWEEN_TARGET, TWEEN_TIME, inst.Remove)
end

local COMBAT_MUSHAVE_TAGS = { "_combat", "_health" }
local COMBAT_CANTHAVE_TAGS = { "INLIMBO", "noauradamage", "companion" }

local function CommonRetarget(inst, v)
    return v ~= inst and not v:HasTag("player") and v.entity:IsVisible()
            and inst.components.combat:CanTarget(v)
            and v.components.minigame_participator == nil
end

local function RetargetFn(inst)
    local leader = inst.components.follower:GetLeader()
    if leader and leader.components.inventoryitem then
        leader = leader.components.inventoryitem:GetGrandOwner()
    end

    local ix, iy, iz = inst.Transform:GetWorldPosition()
    local entities_near_me = TheSim:FindEntities(
        ix, iy, iz, TUNING.ABIGAIL_COMBAT_TARGET_DISTANCE,
        COMBAT_MUSHAVE_TAGS, COMBAT_CANTHAVE_TAGS, nil
    )

    for _, entity_near_me in ipairs(entities_near_me) do
        if CommonRetarget(inst, entity_near_me) then
            local combat = entity_near_me.components.combat
            if combat and ((leader and combat.target == leader) or combat.target == inst) then
                return entity_near_me
            end
        end
    end

    return nil
end

local function KeepTargetFn(inst, target)
    return inst.components.combat:CanTarget(target)
end

local function OnRiderChanged(inst, data)
    inst.components.combat:SetTarget(nil)

    local newrider = data.newrider
    inst.dragonfly_classified:SetTarget(newrider or inst)

    inst._rider:set(newrider)

    if inst.transform_normal_task then
        inst.transform_normal_task:Cancel()
        inst.transform_normal_task = nil
    end
    if newrider == nil then
        inst.transform_normal_task = inst:DoTaskInTime(5, function()
            if not inst.components.rideable:IsBeingRidden() then
                inst:StartTransformNormal()
            end
            inst.transform_normal_task = nil
        end)
    end

    if inst.components.health:IsDead() then
        if inst.sg.currentstate.name ~= "death" then
            inst.sg:GoToState("death")
        end
    end
end

-- only used for mount
local sounds =
{
    walk = "dontstarve/beefalo/walk",
    grunt = "dontstarve_DLC001/creatures/dragonfly/sleep_pre",
    yell = "dontstarve_DLC001/creatures/dragonfly/angry",
    swish = "dontstarve_DLC001/creatures/dragonfly/sleep_pre",
    curious = "dontstarve_DLC001/creatures/dragonfly/sleep_pre",
    angry = "dontstarve_DLC001/creatures/dragonfly/angry",
    sleep = "dontstarve/beefalo/sleep",
}

local brain = require("brains/dragonfly_mount_brain")

local SetupDragonflyMountSpell = require("utils/dragonfly_mount_skills").SetupDragonflyMountSpell

local function OnSave(inst, data)

end

local function OnLoad(inst, data)

end

local function GrowTime()
    return TUNING.DRAGONFLY_MOUNT_GROW_DAYS * TUNING.TOTAL_DAY_TIME
    -- return 5
end

local DRAGONFLY_SCALE = 1
local DRAGONFLY_RADIUS = 1
local SHADOW_SIZE_X = 6
local SHADOW_SIZE_Y = 3.5
local DRAGONFLY_DAMAGE = 150 * TUNING.DRAGONFLY_MOUNT_DAMAGE_MULT
local DRAGONFLY_ATTACK_RANGE = 5
local DRAGONFLY_HIT_RANGE = 6
local DRAGONFLY_HEALTH = 5500 * TUNING.DRAGONFLY_MOUNT_HEALTH_MULT
local DRAGONFLY_WALK_SPEED = 6
local DRAGONFLY_RUN_SPEED = 8

local function Grow(inst)
    inst.sg:GoToState("grow_pre")
end

local LootSet = {
    baby = {
        "meat","meat",
        "dragon_scales",
    },
    teen = {
        "meat","meat","meat","meat",
        "dragon_scales","dragon_scales",
    },
    adult = {
        "meat","meat","meat","meat","meat","meat",
        "dragon_scales","dragon_scales","dragon_scales",
    }
}

local function SetBaby(inst)
    local mult = 0.35

    inst.components.lootdropper:SetLoot(LootSet["baby"])

    -- inst.AnimState:SetScale(DRAGONFLY_SCALE * mult, DRAGONFLY_SCALE * mult)
    inst.components.skinner:SetSkinMode(AnimSet["baby"].skin_mode, AnimSet["baby"].build)
    inst.AnimState:SetBank(AnimSet["baby"].bank)
    inst.AnimState:ClearOverrideBuild("dragonfly_mount_transform_fx")

    inst.DynamicShadow:SetSize(SHADOW_SIZE_X * mult, SHADOW_SIZE_Y * mult)
    inst.Physics:SetCapsule(DRAGONFLY_RADIUS * mult, 1)

    inst.components.rideable.canride = false
    inst.components.rideable:SetSaddleable(false)

    inst.components.combat:SetDefaultDamage(DRAGONFLY_DAMAGE * mult)
    inst.components.combat:SetRange(DRAGONFLY_ATTACK_RANGE * mult, DRAGONFLY_HIT_RANGE * mult)

    inst.components.health:SetMaxHealth(DRAGONFLY_HEALTH * mult)

    local speed_mult = 0.8
    inst.components.locomotor.walkspeed = DRAGONFLY_WALK_SPEED * speed_mult
    inst.components.locomotor.runspeed = DRAGONFLY_RUN_SPEED * speed_mult

    local named = inst.components.named
    if named and named.name == nil then
        named:SetName(STRINGS.NAMES.DRAGONFLY_MOUNT_BABY, nil)
    end

    inst:AddTag("baby")
    inst:RemoveTag("teen")
    inst:RemoveTag("adult")
end

local function SetTeen(inst)
    local mult = 0.65

    inst.components.lootdropper:SetLoot(LootSet["teen"])

    -- inst.AnimState:SetScale(DRAGONFLY_SCALE * mult, DRAGONFLY_SCALE * mult)
    inst.components.skinner:SetSkinMode(AnimSet["teen"].skin_mode, AnimSet["teen"].build)
    inst.AnimState:SetBank(AnimSet["teen"].bank)
    inst.AnimState:ClearOverrideBuild("dragonfly_mount_transform_fx")

    inst.DynamicShadow:SetSize(SHADOW_SIZE_X * mult, SHADOW_SIZE_Y * mult)
    inst.Physics:SetCapsule(DRAGONFLY_RADIUS * mult, 1)

    inst.components.rideable.canride = false
    inst.components.rideable:SetSaddleable(false)

    inst.components.combat:SetDefaultDamage(DRAGONFLY_DAMAGE * mult)
    inst.components.combat:SetRange(DRAGONFLY_ATTACK_RANGE * mult, DRAGONFLY_HIT_RANGE * mult)

    inst.components.health:SetMaxHealth(DRAGONFLY_HEALTH * mult)

    local speed_mult = 0.9
    inst.components.locomotor.walkspeed = DRAGONFLY_WALK_SPEED * speed_mult
    inst.components.locomotor.runspeed = DRAGONFLY_RUN_SPEED * speed_mult

    local named = inst.components.named
    if named and named.name == STRINGS.NAMES.DRAGONFLY_MOUNT_BABY then
        named:SetName(STRINGS.NAMES.DRAGONFLY_MOUNT_TEEN, nil)
    end

    inst:AddTag("teen")
    inst:RemoveTag("baby")
    inst:RemoveTag("adult")
end

local function SetAdult(inst)
    inst.components.growable:StopGrowing()

    inst.components.lootdropper:SetLoot(LootSet["adult"])

    -- inst.AnimState:SetScale(DRAGONFLY_SCALE, DRAGONFLY_SCALE)
    inst.components.skinner:SetSkinMode(AnimSet["adult"].skin_mode, AnimSet["adult"].build)
    inst.AnimState:SetBank(AnimSet["adult"].bank)
    inst.AnimState:AddOverrideBuild("dragonfly_mount_transform_fx")

    inst.DynamicShadow:SetSize(SHADOW_SIZE_X, SHADOW_SIZE_Y)
    inst.Physics:SetCapsule(DRAGONFLY_RADIUS, 1)

    inst.components.rideable.canride = true
    inst.components.rideable:SetSaddleable(true)

    inst.components.combat:SetDefaultDamage(DRAGONFLY_DAMAGE)
    inst.components.combat:SetRange(DRAGONFLY_ATTACK_RANGE, DRAGONFLY_HIT_RANGE)

    inst.components.health:SetMaxHealth(DRAGONFLY_HEALTH)

    inst.components.locomotor.walkspeed = DRAGONFLY_WALK_SPEED
    inst.components.locomotor.runspeed = DRAGONFLY_RUN_SPEED

    local named = inst.components.named
    if named and named.name == STRINGS.NAMES.DRAGONFLY_MOUNT_TEEN then
        named:SetName(STRINGS.NAMES.DRAGONFLY_MOUNT, nil)
    end

    inst:AddTag("adult")
    inst:RemoveTag("baby")
    inst:RemoveTag("teen")
end

local dragonfly_stages =
{
    { name = "baby", time = GrowTime, fn = SetBaby },
    { name = "teen", time = GrowTime, fn = SetTeen, growfn = Grow },
    { name = "adult", fn = SetAdult, growfn = Grow },
}

-- client safe
local function GetStage(inst)
    if inst:HasTag("baby") then
        return "BABY"
    elseif inst:HasTag("teen") then
        return "TEEN"
    else
        return "ADULT"
    end
end

local function GetStatus(inst)
    local stage = GetStage(inst)
    if stage == "ADULT" then
        return stage
    end
    local hungry = inst.components.hunger:GetPercent() <= 0
    if hungry then
        return "HUNGRY"
    end
    return stage
end

local SoundLookup = {
    BABY = {
        ["dontstarve_DLC001/creatures/dragonfly/angry"] = "dragonfly_mount/baby/angry",
        -- ["dontstarve_DLC001/creatures/dragonfly/blink"] = "dragonfly_mount/baby/blink",
        ["dontstarve_DLC001/creatures/dragonfly/death"] = "dragonfly_mount/baby/death",
        ["dontstarve_DLC001/creatures/dragonfly/swipe"] = "dragonfly_mount/baby/swipe",
    },
    TEEN = {},
    ADULT = {},
}

local function HookSoundEmitter(inst)
    inst._SoundEmitter = inst.SoundEmitter
    inst.SoundEmitter = {}
    local meta = {
        __index = function(t, k)
            local fn = SoundEmitter[k]
            if fn then
                return function(tab, ...)
                    return fn(inst._SoundEmitter, ...)
                end
            end
        end
    }
    setmetatable(inst.SoundEmitter, meta)

    local _PlaySound = inst.SoundEmitter.PlaySound
    inst.SoundEmitter.PlaySound = function(self, path, ...)
        local stage = GetStage(inst)
        local sound = SoundLookup[stage][path]
        if sound then
            -- print("Replace", path, "  To  ", sound)
            path = sound
        end
        return _PlaySound(self, path, ...)
    end
end

local function ShowHungryIcon(inst)
    inst.hungry_icon:Show()

    if inst.clear_hungry_task then
        inst.clear_hungry_task:Cancel()
    end

    inst.clear_hungry_task = inst:DoTaskInTime(8, function()
        inst.hungry_icon:Hide()
        inst.clear_hungry_task = nil
    end)
end

local function HideHungryIcon(inst)
    inst.hungry_icon:Hide()

    if inst.clear_hungry_task then
        inst.clear_hungry_task:Cancel()
        inst.clear_hungry_task = nil
    end
end

local function OnStarving(inst, dt)
    if GetStage(inst) ~= "ADULT" and inst.components.growable:IsGrowing() then
        inst.components.growable:Pause("hungry")
    end
end

local function OnEat(inst, food, feeder)
    inst:PushEvent("eat", { food = food })

    if GetStage(inst) ~= "ADULT" then
        inst.components.growable:Resume("hungry")
    end

    inst:HideHungryIcon()
end

local function ShouldAcceptItem(inst, item, giver, count)
    local full = inst.components.hunger:GetPercent() >= 0.95
    return not full and inst.components.eater:CanEat(item) and not inst.components.combat:HasTarget()
end

local function OnGetItemFromPlayer(inst, giver, item)
    if inst.components.eater:CanEat(item) then
        inst.components.eater:Eat(item, giver)

        if item:IsValid() then -- HACK: For the case of tea which can be eaten multiple times
            Launch2(item, inst, 1, 1, .1, .1)
        end
    end
end

local function OnRefuseItem(inst, giver, item)
    inst:PushEvent("refuse")
end

local function StartTransformFire(inst)
    if GetStage(inst) ~= "ADULT" then
        return
    end
    inst:PushEvent("transform", {
        transformstate = "fire"
    })
end

local function TransformFire(inst)
    local saddle = inst.components.rideable.saddle
    if saddle then
        local swapbuild = saddle.components.saddler.swapbuild .. "_fire"
        inst.AnimState:OverrideSymbol("swap_saddle", swapbuild, saddle.components.saddler.swapsymbol)
    end

    inst.components.skinner:SetSkinMode(AnimSet["adult"].fire_skin_mode, AnimSet["adult"].fire_build)
    inst.enraged = true
    inst:AddTag("enraged")
    if not inst:IsInLimbo() then
        inst.Light:Enable(true)
    end

    inst.components.combat:SetDefaultDamage(DRAGONFLY_DAMAGE * 1.5)
end

local function StartTransformNormal(inst)
    if GetStage(inst) ~= "ADULT" then
        return
    end
    inst:PushEvent("transform", {
        transformstate = "normal"
    })
end

local function TransformNormal(inst)
    local saddle = inst.components.rideable.saddle
    if saddle then
        inst.AnimState:OverrideSymbol("swap_saddle", saddle.components.saddler.swapbuild, saddle.components.saddler.swapsymbol)
    end
    inst.components.skinner:SetSkinMode(AnimSet["adult"].skin_mode, AnimSet["adult"].build)
    inst.enraged = false
    inst:RemoveTag("enraged")
    inst.Light:Enable(false)

    inst.components.combat:SetDefaultDamage(DRAGONFLY_DAMAGE)
end

local function AttachClassified(inst, classified)
    inst.dragonfly_classified = classified
    inst.ondetachclassified = function() inst:DetachClassified() end
    inst:ListenForEvent("onremove", inst.ondetachclassified, classified)
end

local function DetachClassified(inst)
    inst.dragonfly_classified = nil
    inst.ondetachclassified = nil
end

local function OnRemoveEntity(inst)
    if inst.dragonfly_classified ~= nil then
        if TheWorld.ismastersim then
            inst.dragonfly_classified:Remove()
            inst.dragonfly_classified = nil
        else
            inst.dragonfly_classified._parent = nil
            inst:RemoveEventCallback("onremove", inst.ondetachclassified, inst.dragonfly_classified)
            inst:DetachClassified()
        end
    end
end

local function ShouldSleep(inst)
    return false
end

local function ShouldWake(inst)
    return true
end

local function OnDeath(inst, data)
    inst:AddTag("NOCLICK")
    inst.persists = false

    if inst.components.rideable:IsBeingRidden() then
        --SG won't handle "death" event while we're being ridden
        --SG is forced into death state AFTER dismounting (OnRiderChanged)
        inst.components.rideable:Buck(true)
    end
end

local function DoRecallDespawn(inst)
    local leader = inst.components.follower and inst.components.follower.leader
    if leader and leader.OnRecallFinished then
        leader:OnRecallFinished(inst)
    end
    inst:Remove()
end

local function SkinOnLoad(self, data)
    if data.skin_name == "NON_PLAYER" then
		self:SetupNonPlayerData()
    else
		local skin_name = self.inst.prefab.."_none"
		if data.skin_name ~= nil and
			data.skin_name ~= skin_name and data.skin_name ~= ""
		then
			-- load base skin (check that it hasn't been traded away)
			skin_name = data.skin_name
		end
        if self.useskintypeonload then
            self.skintype = data.skin_mode
        end
		self:SetSkinName(skin_name, true)
	end
end

local GroundPounder = require("components/groundpounder")

local function SpawnFireFxHook(fn, self, ...)
    local _SpawnPrefab = SpawnPrefab
    SpawnPrefab = function(name, ...)
        local fx = _SpawnPrefab(name, ...)
        if fx.SetHue then
            fx:SetHue(self.inst.fire_hue or 0)
        end
        return fx
    end
    local ret = {fn(self, ...)}

    SpawnPrefab = _SpawnPrefab

    return unpack(ret)
end

local function DestroyRing(self, ...)
    return SpawnFireFxHook(GroundPounder.DestroyRing, self, ...)
end

local function GroundPound(self, ...)
    return SpawnFireFxHook(GroundPounder.GroundPound, self, ...)
end

local function fn()
    local inst = CreateEntity()

    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddDynamicShadow()
    inst.entity:AddMiniMapEntity()
    inst.entity:AddLight()
    inst.entity:AddNetwork()

    -- HookSoundEmitter(inst)

    inst.DynamicShadow:SetSize(SHADOW_SIZE_X, SHADOW_SIZE_Y)
    inst.Transform:SetSixFaced()

    MakeFlyingGiantCharacterPhysics(inst, 500, DRAGONFLY_RADIUS)

    inst:AddTag("dragonfly_mount")
    inst:AddTag("ignorewalkableplatformdrowning")
    inst:AddTag("adult")
    inst:AddTag("flying")

    --trader (from trader component) added to pristine state for optimization
    inst:AddTag("trader")

    --saddleable (from rideable component) added to pristine state for optimization
    inst:AddTag("saddleable")

    inst.AnimState:SetBuild(AnimSet["adult"].build)
    inst.AnimState:SetBank(AnimSet["adult"].bank)
    inst.AnimState:PlayAnimation("idle", true)

    inst.Light:Enable(false)
    inst.Light:SetRadius(2)
    inst.Light:SetFalloff(0.5)
    inst.Light:SetIntensity(0.75)

    inst.light_color = {235/255, 121/255, 12/255} -- 和player.lua里面保持一致
    inst.Light:SetColour(unpack(inst.light_color))

    inst.SoundEmitter:PlaySound("dontstarve_DLC001/creatures/dragonfly/fly", "flying")

    inst.sounds = sounds

    SetupDragonflyMountSpell(inst)

    inst.AttachClassified = AttachClassified
    inst.DetachClassified = DetachClassified
    inst.OnRemoveEntity = OnRemoveEntity

    inst._rider = net_entity(inst.GUID, "dragonfly_mount.rider")

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("dragonfly_anger")

    inst.dragonfly_classified = SpawnPrefab("dragonfly_classified")
    inst.dragonfly_classified.entity:SetParent(inst.entity)
    inst.dragonfly_classified._parent = inst
    inst.dragonfly_classified:SetTarget(inst)

    inst.hungry_icon = SpawnPrefab("emoji_hungry")                              -- layer face
    inst.hungry_icon.Follower:FollowSymbol(inst.GUID, "dragonfly_head", 0, 0, 0, true, false)
    inst.hungry_icon:Hide()

    inst.ShowHungryIcon = ShowHungryIcon
    inst.HideHungryIcon = HideHungryIcon

    inst:AddComponent("inspectable")
    inst.components.inspectable.getstatus = GetStatus

    inst.prefab = "dragonfly_mount"
    inst:AddComponent("skinner")
    -- inst.components.skinner.useskintypeonload = true
    inst.components.skinner.OnLoad = SkinOnLoad

    local combat = inst:AddComponent("combat")
    local groundpounder = inst:AddComponent("groundpounder")
    local health = inst:AddComponent("health")

    combat:SetDefaultDamage(DRAGONFLY_DAMAGE)
    combat:SetAttackPeriod(2)
    combat.playerdamagepercent = 0.5
    combat:SetRange(DRAGONFLY_ATTACK_RANGE, DRAGONFLY_HIT_RANGE)
    combat:SetRetargetFunction(3, RetargetFn)
    combat:SetKeepTargetFunction(KeepTargetFn)
    combat.battlecryenabled = false
    combat.hiteffectsymbol = "dragonfly_body"
    combat:SetHurtSound("dontstarve_DLC001/creatures/dragonfly/hurt")
    combat:AddNoAggroTag("player")

    local _CanTarget = combat.CanTarget
    combat.CanTarget = function(self, target, ...)
        local can = _CanTarget(self, target, ...)
        if not can then
            return false
        end
        if target then
            local leader = self.inst.components.follower and self.inst.components.follower:GetLeader()
            if leader and leader.components.combat and leader.components.combat:IsAlly(target) then
                return false
            end
        end
        return true
    end

    groundpounder:UseRingMode()
    groundpounder.numRings = 3
    groundpounder.initialRadius = 1.5
    groundpounder.radiusStepDistance = 2
    groundpounder.ringWidth = 2
    groundpounder.damageRings = 2
    groundpounder.destructionRings = 3
    groundpounder.platformPushingRings = 3
    groundpounder.fxRings = 2
    groundpounder.fxRadiusOffset = 1.5
    groundpounder.burner = true
    groundpounder.groundpoundfx = "dragonfly_mount_firesplash_fx"
    groundpounder.groundpounddamagemult = 0.5
    groundpounder.groundpoundringfx = "dragonfly_mount_firering_fx"
    groundpounder.DestroyRing = DestroyRing
    groundpounder.GroundPound = GroundPound
    table.insert(groundpounder.noTags, "player")

    health:SetMaxHealth(DRAGONFLY_HEALTH)
    health.nofadeout = true --Handled in death state instead
    health.fire_damage_scale = 0 -- Take no damage from fire
    health:StartRegen(TUNING.BEEFALO_HEALTH_REGEN, TUNING.BEEFALO_HEALTH_REGEN_PERIOD)
    inst:ListenForEvent("death", OnDeath) -- need to handle this due to being mountable

    inst:AddComponent("hunger")
    inst.components.hunger:SetMax(TUNING.BEEFALO_HUNGER)
    inst.components.hunger:SetRate(TUNING.BEEFALO_HUNGER_RATE * TUNING.DRAGONFLY_MOUNT_HUNGER_RATE_MULT)
    inst.components.hunger:SetPercent(0.05)
    inst.components.hunger:SetOverrideStarveFn(OnStarving)

    inst:AddComponent("eater")
    inst.components.eater:SetDiet({ FOODTYPE.MEAT, FOODTYPE.BURNT }, { FOODTYPE.MEAT, FOODTYPE.BURNT })
    inst.components.eater:SetAbsorptionModifiers(4,2,1)
    inst.components.eater:SetOnEatFn(OnEat)

    inst:AddComponent("trader")
    inst.components.trader:SetAcceptTest(ShouldAcceptItem)
    inst.components.trader.onaccept = OnGetItemFromPlayer
    inst.components.trader.onrefuse = OnRefuseItem
    inst.components.trader.deleteitemonaccept = false

    inst:AddComponent("lootdropper")

    inst:AddComponent("locomotor")
    inst.components.locomotor:EnableGroundSpeedMultiplier(false)
    inst.components.locomotor:SetTriggersCreep(false)
    inst.components.locomotor.pathcaps = { ignorewalls = true, allowocean = true }
    inst.components.locomotor.walkspeed = DRAGONFLY_WALK_SPEED
    inst.components.locomotor.runspeed = DRAGONFLY_RUN_SPEED

    inst:AddComponent("timer")

    inst:AddComponent("follower")
    inst.components.follower.maxfollowtime = TUNING.BEEFALO_FOLLOW_TIME
    inst.components.follower.canaccepttarget = false

    inst:AddComponent("rideable")
    inst.components.rideable.canride = true
    inst.components.rideable:SetSaddleable(true)
    inst.components.rideable:SetCustomRiderTest(PotentialRiderTest)

    inst:AddComponent("knownlocations")

    inst:AddComponent("dragonfly_domesticatable")

    inst:AddComponent("named")

    inst:AddComponent("writeable")
    inst.components.writeable:SetDefaultWriteable(false)
    inst.components.writeable:SetAutomaticDescriptionEnabled(false)
    inst.components.writeable:SetWriteableDistance(TUNING.BEEFALO_NAMING_DIST)
    inst.components.writeable:SetOnWrittenFn(OnNamedByWriteable)
    inst.components.writeable:SetOnWritingEndedFn(OnWritingEnded)

    inst:AddComponent("colourtweener")

    inst:AddComponent("growable")
    inst.components.growable.stages = dragonfly_stages
    -- 默认为成年形态，避免因growable和rideable组建OnLoad顺序问题导致鞍具在加载时被甩下
    inst.components.growable:SetStage(3)
    inst.components.growable.growonly = true -- 在SG里设置下一阶段stage

    local propagator = MakeLargePropagator(inst)
    propagator.decayrate = 0

    local freezable = MakeHugeFreezableCharacter(inst)
    freezable:SetResistance(TUNING.DRAGONFLY_FREEZE_THRESHOLD)
    freezable.damagetobreak = TUNING.DRAGONFLY_FREEZE_RESIST
    freezable.diminishingreturns = true

    local sleeper = inst:AddComponent("sleeper")
    sleeper:SetResistance(4)
    sleeper:SetSleepTest(ShouldSleep)
    sleeper:SetWakeTest(ShouldWake)
    sleeper.diminishingreturns = true

    inst.ApplyBuildOverrides = ApplyBuildOverrides
    inst.ClearBuildOverrides = ClearBuildOverrides
    inst.SetDragonflyBellOwner = SetDragonflyBellOwner
    inst.UpdateDomestication = UpdateDomestication

    inst.StartTransformFire = StartTransformFire
    inst.StartTransformNormal = StartTransformNormal
    inst.TransformFire = TransformFire
    inst.TransformNormal = TransformNormal

    inst.OnSave = OnSave
    inst.OnLoad = OnLoad

    inst.DoRecallDespawn = DoRecallDespawn

    inst:ListenForEvent("despawn", OnDespawnRequest)
    inst:ListenForEvent("stopfollowing", ClearBellOwner)
    inst:ListenForEvent("riderchanged", OnRiderChanged)

    inst._BellRemoveCallback = function(bell)
        ClearBellOwner(inst)
    end

    inst:SetStateGraph("SGdragonfly")

    inst:SetBrain(brain)

    return inst
end

return Prefab("dragonfly_mount", fn, assets)
