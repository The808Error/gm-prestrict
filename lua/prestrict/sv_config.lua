local rawget = rawget
local function applyConfig( limits, restrictions )
    PRESTRICT.Limits = setmetatable( limits, {
        __index = function( self, k )
            return rawget( self, k ) or {}
        end
    } )

    PRESTRICT.Restrictions = restrictions
end


local CONFIG_PATH = "prestrict_config.json"

do
    local contents = file.Read( CONFIG_PATH, "DATA" )
    local config = contents and util.JSONToTable( contents ) or {}

    applyConfig(
        config.Limits or {},
        config.Restrictions or {}
    )
end


--[[
-- currently unfinished

util.AddNetworkString( "prestrict.update" )
net.Receive( "prestrict.update", function( len, ply )
    if not PRESTRICT.HasAccess( ply, "prestrict_update" ) then return end

    local data = util.Decompress( net.ReadData( len / 8 ) )
    --file.Write( CONFIG_PATH, data )

    local config = util.JSONToTable( data )
    applyConfig(
        config.Limits or {},
        config.Restrictions or {}
    )

    ply:PrintMessage( 3, "[PRESTRICT] Config updated" )
end )

util.AddNetworkString( "prestrict.send_config" )
net.Receive( "prestrict.send_config", function( len, ply )
    if not PRESTRICT.HasAccess( ply ) then return end

    net.Start( "prestrict.send_config" )
    PRESTRICT.WriteTable( {
        Limits = PRESTRICT.Limits,
        Restrictions = PRESTRICT.Restrictions
    } )
    net.Send( ply )
end )
]]
