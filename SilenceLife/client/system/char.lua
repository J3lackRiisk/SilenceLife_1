local firstspawnm is_cooking = true, false

local spawns = {
    himmel = {
        spawn = vector3(350.65, -993.55, -99.2-1),  
        heading = 178.23,
        menu = vector3(350.65, -993.55, -99.2-1),
        menu_heading = 178.23,
        editor = vector3(350.28, -997.52, -99.2),
        --exit = vector3(3036.98, -5994.75, 2502.35)
    },
    appartment = {
       -- spawn = vector3(722.7, -982.28, 24.1),
       -- heading = 307.86,
        exit = vector3(346.54, -1012.78, -99.2)
    },
    flughafen = {
        spawn = vector3(-1144.26, -2793.1, 27.71),
        heading =  222.57,
    },         
    cayo = {
        spawn = vector3(5072.59, -4566.95, 6.49-1),
        heading =  78.87,
    },
    safespawn = {
        spawn = vector3(259.48, -783.02, 30.51),
        heading = 67.72,
    }
}

local cookingPlaces = {
    appartment = vector3(0, 0, 0),
    flughafen = vector3(0, 0, 0)
}

local teleportBackCoords = spawns.himmel.spawn


Citizen.CreateThread(function()

    table.insert(markers, {
        coords = vector3(-1143.59, -2797.14, 27.71),
        range = 5.0, size= 1.0, marker = 27, rgb={r=252,g=188,b=0},
        job = "all",
        job_grade = 0,
        text = "Charcreator",
        functions = {{
            text = "zum starten",
            key = Keys["E"],
            func = function()
                exports['okokNotify']:Alert("SUCCESS", "Test", 5000, 'success')
                TriggerEvent("sl_charcreator:loadCreator", {coords = spawns.himmel.menu, heading = spawns.himmel.menu_heading})
            end
        }}
    })

    table.insert(markers,{coords = spawns.appartment.exit, range = 10.0, size= 1.0, marker = 27, rgb={r=252,g=188,b=0}, job = "all", job_grade = 0, text = "Appartment", 
        functions = {
            {
                text = "verlassen",
                key = Keys["E"], 
                func = function()                 
                    local elementsSub = {
                        { label = "zur legalen Einreise", value = "legal" },
                        { label = "zur illegalen Einreise", value = "illegal" },
                        { label = "zur Char-Erstellung", value = "editor" }
                    }
                    ESX.UI.Menu.Open("default", GetCurrentResourceName(), "namechange2", {
                        css = "garage",
                        title = "Einreise",
                        align = "top-left",
                        elements = elementsSub
                    }, function(dataSub, menuSub)
                        if dataSub.current.value == "legal" then
                            RequestCollisionAtCoord(spawns.flughafen.spawn.x, spawns.flughafen.spawn.y, spawns.flughafen.spawn.z)
                            while not HasCollisionLoadedAroundEntity(PlayerInfo.playerPed) do
                                RequestCollisionAtCoord(spawns.flughafen.spawn.x, spawns.flughafen.spawn.y, spawns.flughafen.spawn.z)
                                Citizen.Wait(500)
                            end
                            teleportBackCoords = spawns.flughafen.spawn
                            -- SetEntityCoords(PlayerPedId(), spawns.flughafen.spawn)
                            --SetEntityHeading(PlayerPedId(), spawns.flughafen.heading)
                            ESX.UI.Menu.CloseAll()
                            TriggerServerEvent("core:char:NormDim")
                        elseif dataSub.current.value == "illegal" then
                            RequestCollisionAtCoord(spawns.cayo.spawn.x, spawns.cayo.spawn.y, spawns.cayo.spawn.z)
                            while not HasCollisionLoadedAroundEntity(PlayerInfo.playerPed) do
                                RequestCollisionAtCoord(spawns.cayo.spawn.x, spawns.cayo.spawn.y, spawns.cayo.spawn.z)
                                Citizen.Wait(500)
                            end
                            ESX.UI.Menu.CloseAll()
                            TriggerServerEvent("core:char:NormDim")
                            TriggerEvent("core:char:cayo_anim")
                        elseif dataSub.current.value == "editor" then
                            teleportBackCoords = spawns.himmel.spawn
                            TriggerServerEvent("core:char:diffDim")
                            SetEntityCoords(PlayerPedId(), spawns.himmel.menu)
                            SetEntityHeading(PlayerPedId(), spawns.himmel.menu_heading)
                            TriggerEvent("lf_charcreator:loadCreator", {coords = spawns.himmel.menu, heading = spawns.himmel.menu_heading})
                            ESX.UI.Menu.CloseAll()                          
                        end
                    end, function(dataSub, menuSub)
                        menuSub.close()
                    end) 
                end
            }
        }
    })

end)



RegisterNetEvent("core:char:return")
AddEventHandler("core:char:return", function(payload)
    PlayerInfo.skin = {}
    PlayerInfo.skin_tmp = {}
    print(json.encode(payload))

    if payload.skin == nil then -- char neu oder rip
        print("testus12312222312312312312")
        teleportBackCoords = spawns.himmel.spawn
        TriggerServerEvent("sl:char:diffDim")
        SetEntityCoords(PlayerPedId(), spawns.himmel.menu)
        SetEntityHeading(PlayerPedId(), spawns.himmel.menu_heading)
        TriggerEvent("sl_ped:client:setPed", "mp_m_freemode_01")
        --Citizen.Wait(2000)
        TriggerEvent("sl_charcreator:loadCreator", {coords = spawns.himmel.menu, heading = spawns.himmel.menu_heading})
    
    elseif payload.skin ~= nil then

        if payload.ped == nil or payload.ped == "" then
            PlayerInfo.skin = payload.skin
            TriggerEvent("skinchanger:loadSkin", payload.skin)
        else
            PlayerInfo.skin = payload.ped
            -- TriggerEvent('lf_newbiestart:delSuitcase')
            TriggerEvent("sl_ped:client:setPed", payload.ped)
        end

        if payload.wl == 0 then -- ohne WL
            teleportBackCoords = spawns.appartment.spawn
            --SetEntityCoords(PlayerPedId(), spawns.appartment.spawn)
            SetEntityHeading(PlayerPedId(), spawns.appartment.heading)
            TriggerServerEvent("sl:char:diffDim")
            -- TriggerEvent("core:char:teleportBack")
        else
            --TriggerServerEvent("core:char:NormDim")
            if payload.coords ~= vector3(0.0, 0.0, 0.0) then -- regulärer spawn Stammspieler
                teleportBackCoords = nil
                SetEntityCoords(PlayerPedId(), payload.coords)
                SetEntityHeading(PlayerPedId(), payload.heading)
            else    -- safe spawn falls coords rip stammspieler
                teleportBackCoords = nil
                SetEntityCoords(PlayerPedId(), spawns.safespawn.spawn)
                SetEntityHeading(PlayerPedId(), spawns.safespawn.heading)
            end
        end
    end
    firstspawn = false
end)








AddEventHandler("playerSpawned", function()
    if firstspawn then
        firstspawn = false
        TriggerServerEvent("sl:char:spawned")
    end
end)