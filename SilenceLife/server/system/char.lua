RegisterNetEvent("sl:char:spawned")
AddEventHandler("sl:char:spawned", function()
    local source = source
    local xPlayer = ESX.GetPlayerFromId(source)

    MySQL.Async.fetchAll("SELECT skin, ped, position FROM users WHERE `identifier` LIKE '"..xPlayer.identifier.."'", {}, function(result)
        local crds = json.decode(result[1].position) or {x = 350.65, y = -993.55, z = -99.2}
        local payload = {
            skin = json.decode(result[1].skin),
            ped = result[1].ped,
            coords = vector3(crds.x,crds.y,crds.z),
            wl = tonumber(MySQL.Sync.fetchAll("select IFNULL((select state from whitelist where steamid = '"..xPlayer.identifier.."'),0) as state")[1].state)
        }        
        TriggerClientEvent("sl:char:return", source, payload)
        print("Payload: "..payload.skin.." "..payload.ped.." "..payload.coords.." "..payload.wl)
    end)
end)

RegisterServerEvent('sl:char:diffDim')
AddEventHandler('sl:char:diffDim', function()
    -- if GetConvar('debugmode', 'false') then print('triggered:vehicleshop.dim') end --debugging
    local src = source
    if GetPlayerRoutingBucket(src) ~= src then
        SetPlayerRoutingBucket(src, src)
        print("Dimension settet to " .. src .. " ")
    end

end)

RegisterServerEvent('sl:char:NormDim')
AddEventHandler('sl:char:NormDim', function()
    -- if GetConvar('debugmode', 'false') then print('triggered:vehicleshop.dim2') end --debugging
    local src = source
    if GetPlayerRoutingBucket(src) ~= 0 then
        SetPlayerRoutingBucket(src, 0)
        print("Dimension settet to " .. src .. " ")
    end
end)