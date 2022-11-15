RegisterNetEvent('SetNuiFocus')
AddEventHandler('SetNuiFocus', function (res, arg1, arg2)

    if res == GetCurrentResourceName() then
        SetNuiFocus(arg1, arg2)
    end

end)


RegisterNetEvent('SendNUIMessage')
AddEventHandler('SendNUIMessage', function(res, args)
    if res == GetCurrentResourceName() then
        SendNUIMessage(args)
    end
end)


RegisterNUICallback('notify', function(data)
    if not data.show then return end
    
end)