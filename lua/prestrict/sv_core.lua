local MSG_FORMAT = "%s '%s' is restricted from your group."
local function sendMessage( ply, type, class )
    ply:PrintMessage( 3, string.format( MSG_FORMAT, type, class ) )
end


local GetUserGroup = FindMetaTable( "Player" ).GetUserGroup
local PRESTRICT = PRESTRICT

local DEFAULT_RESTRICTIONS = {
    sents = {},
    sweps = {},
    npcs = {},
    tools = {}
}

local function getRestrictions( ply )
    return PRESTRICT.Restrictions[GetUserGroup( ply )] or DEFAULT_RESTRICTIONS
end

local function checkSENT( ply, class )
    if getRestrictions( ply ).sents[class] == nil then return end
    sendMessage( ply, "SENT", class )

    return false
end

local function checkSWEP( ply, class )
    if getRestrictions( ply ).sweps[class] == nil then return end
    sendMessage( ply, "Weapon", class )

    return false
end

local function checkNPC( ply, class )
    if getRestrictions( ply ).npcs[class] == nil then return end
    sendMessage( ply, "NPC", class )

    return false
end

local function checkTool( ply, _, tool )
    if getRestrictions( ply ).tools[tool] == nil then return end
    sendMessage( ply, "Tool", tool )

    return false
end

local function checkLimit( ply, limitName, current )
    local limit = PRESTRICT.Limits[GetUserGroup( ply )][limitName]
    if not limit then return end

    return limit == -1 or current < limit
end

hook.Add( "PlayerCheckLimit", "PRESTRICT.CheckLimit", checkLimit )

hook.Add( "PlayerSpawnSENT", "PRESTRICT.CheckRestriction", checkSENT )
hook.Add( "PlayerSpawnSWEP", "PRESTRICT.CheckRestriction", checkSWEP )
hook.Add( "PlayerGiveSWEP", "PRESTRICT.CheckRestriction", checkSWEP )
hook.Add( "PlayerSpawnNPC", "PRESTRICT.CheckRestriction", checkNPC )
hook.Add( "CanTool", "PRESTRICT.CheckRestriction", checkTool )
