PRESTRICT = PRESTRICT or {}

function PRESTRICT.HasAccess( ply )
    return ply:IsSuperAdmin()
end

function PRESTRICT.WriteTable( tbl )
    local data = util.Compress( util.TableToJSON( tbl ) )

    net.WriteData( data, #data )
end

function PRESTRICT.ReadTable( len )
    local data = util.Decompress( net.ReadData( len / 8 ) )

    return util.JSONToTable( data )
end


if SERVER then
    --AddCSLuaFile( "prestrict/cl_menu.lua" )

    include( "prestrict/sv_config.lua" )
    include( "prestrict/sv_core.lua" )
else
    --include( "prestrict/cl_menu.lua" )
end
