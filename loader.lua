local checkUrl = "https://raw.githubusercontent.com/AdmBoostScripts/BoostScript/main/status.txt"
local protectedScript = "https://raw.githubusercontent.com/montesalondan2015-blip/Script.lua/refs/heads/main/Main.lua"
local cacheBuster = tostring(os.time()) .. tostring(math.random(1000, 9999))
local urlWithCache = checkUrl .. "?t=" .. cacheBuster

local success, result = pcall(function()
    return game:HttpGet(urlWithCache, true)
end)

if success and result and result:lower():find("active") then
    print("Script activado")
    loadstring(game:HttpGet(protectedScript))()
else
    warn("Script bloqueado")
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "Script Bloqueado",
        Text = "No tienes acceso",
        Duration = 5
    })
end
