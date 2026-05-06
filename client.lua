local isRestricted = false

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(1000) 


        local aspectRatio = GetAspectRatio(false)
        

        if aspectRatio < 1.5 then
            if not isRestricted then
                isRestricted = true
                

                SendNUIMessage({ type = "show" })
                

                FreezeEntityPosition(PlayerPedId(), true)
            end
        else

            if isRestricted then
                isRestricted = false
                

                SendNUIMessage({ type = "hide" })
                

                FreezeEntityPosition(PlayerPedId(), false)
            end
        end
    end
end)