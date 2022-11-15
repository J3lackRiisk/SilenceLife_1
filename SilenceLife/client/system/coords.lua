RegisterCommand('vec3', function(source, args, rawCommand)
    local coords = PlayerInfo.playerCoords
    local x, y, z = table.unpack(coords)
    local h = GetEntityHeading(PlayerInfo.playerPed)
    x = ESX.Math.Round(x, 2)
    y = ESX.Math.Round(y, 2)
    z = ESX.Math.Round(z, 2)
    h = ESX.Math.Round(h, 2)

    TriggerEvent("SendNUIMessage", "SL_UI_Tools", {
        type = "clipboard",
        text = "vector3(" .. x .. ", " .. y .. ", " .. z .. ")"
    })
end)