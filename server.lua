AddEventHandler('playerConnecting', function(name, setKickReason, deferrals)
    local src = source
    local discordId = nil

    deferrals.defer()
    Wait(0)
    deferrals.update(Config.Messages.Checking)

    -- 1. หา Discord ID ของคนที่จะเข้า
    for _, id in ipairs(GetPlayerIdentifiers(src)) do
        if string.sub(id, 1, 8) == "discord:" then
            discordId = string.sub(id, 9)
            break
        end
    end

    if not discordId then
        return deferrals.done(Config.Messages.NoDiscord)
    end

    -- 2. เช็คใน Database ว่าสถานะผ่าน (approved) หรือไม่
    local result = MySQL.single.await('SELECT status FROM lavan_whitelist WHERE discord_id = ?', {discordId})

    if not result or result.status ~= 'approved' then
        return deferrals.done(Config.Messages.NoWhitelist)
    end

    -- 3. เช็คยศใน Discord จริงๆ (Real-time API)
    local endpoint = ("https://discord.com/api/v10/guilds/%s/members/%s"):format(Config.GuildId, discordId)
    
    PerformHttpRequest(endpoint, function(status, body, headers)
        if status == 200 then
            local data = json.decode(body)
            local hasRole = false
            
            for _, roleId in ipairs(data.roles) do
                if roleId == Config.WhitelistRoleId then
                    hasRole = true
                    break
                end
            end

            if hasRole then
                print("[Lavan Whitelist] ^2ALLOW: ^7" .. name .. " (ID:" .. discordId .. ")")
                deferrals.done() 
            else
                print("[Lavan Whitelist] ^1REJECT (No Role): ^7" .. name)
                deferrals.done(Config.Messages.NoRole)
            end
        else
            print("[Lavan Whitelist] ^1API ERROR: ^7Status " .. status)
            deferrals.done(Config.Messages.ApiError)
        end
    end, 'GET', '', {
        ['Content-Type'] = 'application/json',
        ['Authorization'] = 'Bot ' .. Config.BotToken
    })
end)