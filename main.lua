
--[[
    RAVIX | GitHub Loader
    Loads the latest committed RAVIX version.
]]

local URL = "https://raw.githubusercontent.com/Dynamichackuser/AOTR-HUB/main/RAVIX_V2.0.0.lua"

local success, source = pcall(function()
    return game:HttpGet(URL, true)
end)

if not success or type(source) ~= "string" or source == "" then
    warn("[RAVIX] Failed to download script: " .. tostring(source))
    return
end

local compiled, scriptFunction = pcall(loadstring, source)

if not compiled or type(scriptFunction) ~= "function" then
    warn("[RAVIX] Compilation failed: " .. tostring(scriptFunction))
    return
end

local executed, err = pcall(scriptFunction)

if not executed then
    warn("[RAVIX] Execution failed: " .. tostring(err))
    return
end

print("[RAVIX] Loaded successfully from GitHub.")

