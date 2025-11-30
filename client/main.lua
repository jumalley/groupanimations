local function GetPlayersIdInRadius(x, y, z, radius)
    local currentPlayerId = cache.serverId
    local nearbyPlayers = {}
    
    for i = 0, GetNumPlayerIndices() - 1 do
        local playerIndex = GetPlayerFromIndex(i)
        
        if NetworkIsPlayerActive(playerIndex) then
            local playerPed = GetPlayerPed(playerIndex)
            local playerId = GetPlayerServerId(playerIndex)
            
            if playerId ~= currentPlayerId and not nearbyPlayers[playerId] then
                local playerCoords = GetEntityCoords(playerPed, false)
                local distance = #(vector3(x, y, z) - playerCoords)
                
                if distance <= radius then
                    table.insert(nearbyPlayers, playerId)
                end
            end
        end
    end
    
    return nearbyPlayers
end

local function notify(type, title, message)
    lib.notify({
        title = title,
        description = message,
        type = type,
        style = Config.NotificationStyle
    })
end

local function locale(key)
    return lib.getLocale(key)
end

-- Ox Target integration
if Config.UseOxTarget then
    local optionsGroupAnims = {
        label = locale('target_label'),
        name = 'ox_group_anims',
        icon = Config.TargetIcon,
        onSelect = function()
            ShowGroupAnimationDialog()
        end,
        canInteract = function(entity, distance, coords, name, bone)
            if Config.CheckDeathStatus then
                local playerStatus = exports[Config.DeathResource]:isPlayerDead()
                return playerStatus ~= "laststand" and playerStatus ~= "dead"
            end
            return true
        end
    }
    
    exports.ox_target:addGlobalPlayer(optionsGroupAnims)
end

function ShowGroupAnimationDialog()
    local input = lib.inputDialog(locale('dialog_title'), {
        {
            type = 'number',
            label = locale('distance_label'),
            description = locale('distance_description'),
            icon = 'ruler',
            required = true,
            min = Config.MinRadius,
            max = Config.MaxRadius,
            default = Config.DefaultRadius
        },
    })
    
    if not input then return end
    local distance = input[1]
    ChooseGroupAnimationDialog(distance)
end

function ChooseGroupAnimationDialog(distance)
    local coords = cache.coords
    local sourcePlayer = cache.serverId
    
    local nearbyPlayers = GetPlayersIdInRadius(coords.x, coords.y, coords.z, distance)
    
    if #nearbyPlayers == 0 then
        notify('error', locale('group_animation'), locale('no_players_nearby'))
        return
    end
    
    local popularEmotes = {}
    for _, emote in ipairs(Config.PopularEmotes) do
        table.insert(popularEmotes, {
            value = emote.value,
            label = locale('emote_' .. emote.value) or emote.label
        })
    end
    
    local userInput = lib.inputDialog(locale('choose_animation'), {
        {
            type = 'select',
            label = locale('popular_emotes'),
            options = popularEmotes,
            default = 'dance'
        },
        {
            type = 'input',
            label = locale('custom_emote_label'),
            description = locale('custom_emote_description'),
            placeholder = 'twerk'
        }
    })
    
    if not userInput then return end
    
    local selectedEmoteKey = (userInput[2] ~= '' and userInput[2]) or userInput[1]
    local animationName = selectedEmoteKey
    
    notify('info', locale('group_animation'), locale('sending_invitations'))
    
    TriggerServerEvent('ox_group_anims:requestGroupAnimation', selectedEmoteKey, nearbyPlayers, sourcePlayer, animationName)
end

lib.callback.register('ox_group_anims:showAnimationRequest', function(sourcePlayer, selectedKey, animationName)
    local headerText = locale('invitation_header')
    local contentText = locale('invitation_content'):format(animationName)
    
    local result = lib.alertDialog({
        header = headerText,
        content = contentText,
        centered = true,
        cancel = true,
        labels = {
            confirm = locale('yes'),
            cancel = locale('no')
        }
    })
    
    if result == 'confirm' then
        ExecuteCommand(('e %s'):format(selectedKey))
        return true
    else
        return false
    end
end)

RegisterNetEvent('ox_group_anims:playEmote')
AddEventHandler('ox_group_anims:playEmote', function(selectedKey)
    ExecuteCommand(('e %s'):format(selectedKey))
end)

RegisterNetEvent('ox_group_anims:syncGroupAnimation')
AddEventHandler('ox_group_anims:syncGroupAnimation', function(animationData)
    if animationData and animationData.dict and animationData.anim then
        RequestAnimDict(animationData.dict)
        while not HasAnimDictLoaded(animationData.dict) do
            Wait(10)
        end
        
        local flags = animationData.flags or 0
        TaskPlayAnim(cache.ped, animationData.dict, animationData.anim, 8.0, -8.0, -1, flags, 0, false, false, false)
    else
        ExecuteCommand(('e %s'):format(animationData.emote))
    end
end)
