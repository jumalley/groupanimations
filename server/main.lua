RegisterNetEvent('ox_group_anims:requestGroupAnimation')
AddEventHandler('ox_group_anims:requestGroupAnimation', function(selectedKey, playerIds, sourcePlayer, animationName)
    for _, playerId in ipairs(playerIds) do
        local accepted = lib.callback.await('ox_group_anims:showAnimationRequest', playerId, false, selectedKey, animationName)
        if accepted then
            TriggerClientEvent('ox_group_anims:playEmote', playerId, selectedKey)
            if sourcePlayer then
                TriggerClientEvent('ox_group_anims:playEmote', sourcePlayer, selectedKey)
            end
        end
    end
end)
