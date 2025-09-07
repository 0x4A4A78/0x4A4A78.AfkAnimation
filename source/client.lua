local isAFK = false
local afkTime = 0

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000)
        local ped = PlayerPedId()
        if IsPedStill(ped) then
            afkTime = afkTime + 1
        else
            afkTime = 0
            if isAFK then
                isAFK = false
                ClearPedTasks(ped) 
            end
        end
        if afkTime >= Config.AFKTime and not isAFK then
            isAFK = true
            local dict = Config.AFKAnim.dict
            local name = Config.AFKAnim.name

            RequestAnimDict(dict)
            while not HasAnimDictLoaded(dict) do
                Citizen.Wait(10)
            end

            TaskPlayAnim(ped, dict, name, 3.0, -1, -1, 49, 0, 0, 0, 0)
        end
    end
end)
