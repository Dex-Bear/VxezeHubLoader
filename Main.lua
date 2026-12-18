local Games = {
    ["ann2wv6ryq4fqbsucahc9ti4z214aau5"] = { 10774764208, 127888232241302 }, -- Anime Pixel Legends
    ["rnqrtfxkafafi08eprv8qdc1z2ad19am"] = { 3183403065, 8304191830, 8349889591, 10098525303, 11492802760, 14229762361, 14229839966, 14918509670 }, -- Anime Adventures
}

local Pid, Uid = game.PlaceId, game.GameId
if Uid == 0 then
    pcall(function()
        Uid = game:GetService("HttpService"):JSONDecode(game:HttpGet("https://apis.roblox.com/universes/v1/places/" .. Pid .. "/universe")).universeId
    end)
end

for Id, List in pairs(Games) do
    if table.find(List, Pid) or table.find(List, Uid) then
        loadstring(game:HttpGet("https://api.vxezehub.xyz/files/v3/loaders/" .. Id .. ".lua"))()
        break
    end
end
