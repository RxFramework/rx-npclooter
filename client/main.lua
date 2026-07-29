local RXCore = exports['rx-core']:GetCoreObject()
local lootedPeds = {}
local lootablePedModels = {}

local function addLootableModel(model)
    if type(model) == 'string' then
        lootablePedModels[joaat(model)] = true
    elseif type(model) == 'number' then
        lootablePedModels[model] = true
    end
end

local function buildLootablePedModels()
    lootablePedModels = {}
    for key, value in pairs(Config.LootablePeds or {}) do
        if type(key) == 'string' then
            addLootableModel(key)
        end
        if type(value) == 'string' or type(value) == 'number' then
            addLootableModel(value)
        end
    end
end

buildLootablePedModels()

local function IsLootablePedModel(ped)
    if IsPedAPlayer(ped) then return false end
    if not next(lootablePedModels) then return true end
    return lootablePedModels[GetEntityModel(ped)] == true
end

local function Notify(msg, notifyType)
    RXCore.Functions.Notify(msg, notifyType or 'error')
end

RegisterNetEvent('rx-npclooter:client:notify', function(msg, notifyType)
    Notify(msg, notifyType)
end)

local function Progress(cb)
    RXCore.Functions.Progressbar(
        'npc_loot',
        Lang:t('progress.searching'),
        Config.SearchTime,
        false,
        true,
        {},
        {},
        {},
        {},
        cb
    )
end

local function CanLoot(ped)
    if not IsEntityDead(ped) then return false end
    if GetEntityHealth(ped) > 0 then return false end
    if not IsLootablePedModel(ped) then return false end

    local pedType = GetPedType(ped)
    if (pedType == 28 or pedType == 29) and not Config.LootAnimals then
        return false
    end

    return not lootedPeds[PedToNet(ped)]
end

local function LootPed(ped)
    local netId = PedToNet(ped)
    local pedType = GetPedType(ped)
    local isAnimal = pedType == 28 or pedType == 29

    lootedPeds[netId] = true
    Debug.Client(('Looting ped NetID: %s (animal=%s)'):format(netId, isAnimal))

    TaskStartScenarioInPlace(PlayerPedId(), 'PROP_HUMAN_BUM_BIN', 0, true)

    Progress(function()
        ClearPedTasks(PlayerPedId())
        TriggerServerEvent(
            'rx-npclooter:server:loot',
            netId,
            GetEntityCoords(ped),
            GetEntityCoords(PlayerPedId()),
            isAnimal
        )
    end)
end

local function GetClosestLootablePed()
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    local interactDist = 2.0
    local closestPed
    local closestDist

    for _, ped in ipairs(GetGamePool('CPed')) do
        if ped ~= playerPed and CanLoot(ped) then
            local dist = #(GetEntityCoords(ped) - playerCoords)
            if dist <= interactDist and (not closestDist or dist < closestDist) then
                closestPed = ped
                closestDist = dist
            end
        end
    end

    return closestPed
end

if Config.UseTarget then
    CreateThread(function()
        if GetResourceState('rx-target') ~= 'started' then
            print('^1[rx-npclooter]^7 Config.UseTarget is true but rx-target is not started')
            return
        end

        exports['rx-target']:AddGlobalPed({
            options = {
                {
                    icon = 'fas fa-hand',
                    label = Lang:t('target.loot_npc'),
                    action = function(entity)
                        if CanLoot(entity) then LootPed(entity) end
                    end,
                    canInteract = CanLoot,
                },
            },
            distance = 2.0,
        })

        Debug.Client('Registered global ped target')
    end)
else
    CreateThread(function()
        local showingText = false

        while true do
            local sleep = 500
            local ped = GetClosestLootablePed()

            if ped then
                sleep = 0
                if not showingText then
                    exports['rx-core']:DrawText(Lang:t('drawtext.loot_npc'), 'left')
                    showingText = true
                end

                if IsControlJustPressed(0, 38) then
                    exports['rx-core']:KeyPressed()
                    LootPed(ped)
                    exports['rx-core']:HideText()
                    showingText = false
                    Wait(500)
                end
            elseif showingText then
                exports['rx-core']:HideText()
                showingText = false
            end

            Wait(sleep)
        end
    end)

    Debug.Client('Using drawtext interaction (UseTarget disabled)')
end
