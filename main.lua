local success, err = pcall(function()
    loadstring(game:HttpGet(
        "https://raw.githubusercontent.com/Dynamichackuser/AOTR-HUB/main/RAVIX_V2.0.0.lua"
    ))()
end)

if not success then
    warn("[RAVIX] Failed to load: " .. tostring(err))
end
