local Games = {
    ["ann2wv6ryq4fqbsucahc9ti4z214aau5"] = { 10774764208, 127888232241302 }, -- Anime Pixel Legends
    ["551g7j16woq1wq4dy7z3esg5kd2ju424"] = { 3183403065, 8304191830, 8349889591, 10098525303, 11492802760, 14229762361, 14229839966, 14918509670 }, -- Anime Adventures
    ["5782wio6pzcv40ezu2oaty96z8n87q77"] = { 994732206, 2753915549, 85211729168715, 4442272183, 79091703265657, 7449423635, 100117331123089, 73902483975735 } -- Blox Fruits
}

local Pid, Uid = game.PlaceId, game.GameId
if Uid == 0 then
    local OkU, ResU = pcall(function()
        return game:GetService("HttpService"):JSONDecode(game:HttpGet("https://apis.roblox.com/universes/v1/places/" .. Pid .. "/universe")).universeId
    end)
    if OkU and type(ResU) == "number" then
        Uid = ResU
    end
end

local Supported = false
for Id, List in Games do
    if table.find(List, Pid) or table.find(List, Uid) then
        Supported = true
        local LoadFn = loadstring or load
        local OkR, Body = pcall(function()
            return game:HttpGet("https://api.vxezehub.xyz/files/v4/loaders/" .. Id .. ".lua?t=" .. os.time())
        end)
        if OkR and type(Body) == "string" and #Body > 0 and type(LoadFn) == "function" then
            local Fn = LoadFn(Body)
            if type(Fn) == "function" then
                Fn()
            end
        end
        break
    end
end

if not Supported then
    pcall(function()
        local Plr = game:GetService("Players").LocalPlayer
        if Plr then
            Plr:Kick("[ LCR ] This game is not supported!")
        end
    end)
end
