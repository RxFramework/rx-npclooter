local RXCore = exports['rx-core']:GetCoreObject()
local playerCooldowns = {}

local function Notify(src, msg, notifyType)
    RXCore.Functions.Notify(src, msg, notifyType or 'error')
end

local function AddReward(src, item, amount)
    if item == 'money' or item == 'cash' then
        local player = RXCore.Functions.GetPlayer(src)
        if not player then return false end
        player.Functions.AddMoney('cash', amount, 'rx-npclooter')
        return true
    end

    return exports['rx-inventory']:AddItem(src, item, amount, false, false, 'rx-npclooter')
end

local function IsTieredPedLoot(pedLoot)
    return type(pedLoot) == 'table' and (pedLoot.NormalLoot ~= nil or pedLoot.RareLoot ~= nil)
end

local function SelectPedLootTable()
    local pedLoot = Config.PedLoot
    if not IsTieredPedLoot(pedLoot) then
        return pedLoot
    end

    local rareChance = Config.RareLootChance or 10
    if pedLoot.RareLoot and math.random(100) <= rareChance then
        return pedLoot.RareLoot
    end

    return pedLoot.NormalLoot or pedLoot.RareLoot
end

local function RollLootTable(lootTable)
    if not lootTable then return end

    for _, loot in ipairs(lootTable) do
        if math.random(100) <= loot.chance then
            return loot
        end
    end
end

local function DispatchAlert(coords)
    if not Config.DispatchEnabled then return end
    if math.random(100) > Config.PoliceAlertChance then return end

    Debug.Server('Dispatch triggered')

    local players = RXCore.Functions.GetQBPlayers()
    for _, player in pairs(players) do
        if player and player.PlayerData.job.type == 'leo' and player.PlayerData.job.onduty then
            TriggerClientEvent('police:client:policeAlert', player.PlayerData.source, coords, Config.DispatchMessage)
        end
    end
end

RegisterNetEvent('rx-npclooter:server:loot', function(netId, pedCoords, playerCoords, isAnimal)
    local src = source

    if not playerCooldowns[src] then playerCooldowns[src] = {} end

    if Config.CooldownEnabled and playerCooldowns[src][netId] then
        local remaining = playerCooldowns[src][netId] - os.time()
        if remaining > 0 then
            if Config.Debug.Enabled then
                Debug.Server(('Blocked: player %s cooldown %ss for ped %s'):format(src, remaining, netId))
            else
                Notify(src, Lang:t('error.cooldown', { value = remaining }), 'error')
            end
            return
        end
    end

    if playerCoords and #(playerCoords - pedCoords) > Config.MaxDistance then
        if Config.Debug.Enabled then
            Debug.Server('Blocked: distance exploit')
        else
            Notify(src, Lang:t('error.too_far'), 'error')
        end
        return
    end

    if Config.CooldownEnabled then
        playerCooldowns[src][netId] = os.time() + Config.Cooldown
    end

    DispatchAlert(pedCoords)

    local lootTable = isAnimal and (Config.AnimalsLoot or SelectPedLootTable()) or SelectPedLootTable()
    local loot = RollLootTable(lootTable)
    local rewarded = false

    if loot then
        local amount = math.random(loot.min, loot.max)
        if AddReward(src, loot.item, amount) then
            rewarded = true
            if Config.Debug.Enabled then
                Debug.Server(('Reward: %sx %s -> %s'):format(amount, loot.item, src))
            else
                Notify(src, Lang:t('success.received', { amount = amount, item = loot.item }), 'success')
            end
        end
    end

    if not rewarded and not Config.Debug.Enabled then
        Notify(src, Lang:t('error.nothing'), 'error')
    end
end)
