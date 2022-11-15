local loadout = {}

RegisterNetEvent("sl_ped:client:setPed", function(model, cb)
    loadout = PlayerInfo.ESX.loadout

    -- DoScreenFadeOut(500)
    -- Citizen.Wait(500)

    local hash = GetHashKey(model)
    RequestModel(hash)

    while not HasModelLoaded(hash) do
        RequestModel(hash)
        Citizen.Wait(0)
    end

    SetPlayerModel(PlayerId(), hash)
    SetPedDefaultComponentVariation(PlayerPedId())
    SetModelAsNoLongerNeeded(hash)

    TriggerEvent("lf_globals:skinType", "ped")

    Citizen.Wait(500)

    -- Citizen.Wait(500)
    -- DoScreenFadeIn(500)

    for _, v in ipairs(loadout) do
        local weaponhash = GetHashKey(v.name)

        if not HasPedGotWeapon(PlayerPedId(), weaponhash, false) and v.name ~= 'WEAPON_UNARMED' then
            GiveWeaponToPed(PlayerPedId(), weaponhash, v.ammo, false, false)
        end

        for _, v2 in ipairs(v.components) do
            if not HasPedGotWeaponComponent(PlayerPedId(), weaponHash, v2.hash) then
                GiveWeaponComponentToPed(PlayerPedId(), weaponHash, v2.hash)
            end
        end
    end
    print("ja")
    TriggerEvent("vehicleshop.vehiclesInfos")

    loadout = {}

    if cb ~= nil then
		cb()
	end
end)