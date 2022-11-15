RegisterNetEvent('sl_charcreator:loadCreator')
AddEventHandler('sl_charcreator:loadCreator', function(data)

    Citizen.Wait(500)

    TriggerEvent('VexCreator:loadCreator')

end)