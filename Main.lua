local Games = {
    [""] = { 994732206, 2753915549, 85211729168715, 4442272183, 79091703265657, 7449423635, 100117331123089, 73902483975735 },
    ["ann2wv6ryq4fqbsucahc9ti4z214aau5"] = { 10774764208, 127888232241302 },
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
