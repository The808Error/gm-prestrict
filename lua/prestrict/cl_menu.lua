local config
local function requestConfig()
    net.Start( "prestrict.send_config" )
    net.SendToServer()

    net.Receive( "prestrict.send_config", function( len )
        config = PRESTRICT.ReadTable( len )
    end )
end

local frame
concommand.Add( "prestrict", function( ply )
    if not PRESTRICT.HasAccess( ply ) then return end
    if IsValid( frame ) then return end

    frame = vgui.Create( "DFrame" )
    frame:SetSize( 800, 450 )
    frame:Center()
    frame:MakePopup()

    frame:SetTitle( "Prestrict Menu" )
    frame:SetIcon( "icon16/shield.png" )

    
    local updatePnls = {}
    
    -- sents
    do
        local pnl = vgui.Create( "DPanel" )

        pnl.UsergroupSelected = function( name )

        end

        updatePnls.sents = pnl
    end

    -- raw limits
    do
        local pnl = vgui.Create( "DPanel" )
        local dlist = vgui.Create( "DListView", pnl )
        dlist:Dock( FILL )
        dlist:AddColumn( "Limit" )
        dlist:AddColumn( "Value" )

        pnl.UsergroupSelect = function( name )
            local limits = config.Limits[name] or {}

            for limit, val in pairs( limits ) do
                dlist:AddLine( limit, val )          
            end
        end

        updatePnls.rawLimits = pnl
    end


    local tabs = vgui.Create( "DPropertySheet", frame )
    tabs:Dock( FILL )

    tabs:AddSheet( "SENTs", updatePnls.sents, "icon16/bricks.png" )
    tabs:AddSheet( "SWEPs", vgui.Create( "DPanel" ), "icon16/gun.png" )
    tabs:AddSheet( "NPCs", vgui.Create( "DPanel" ), "icon16/monkey.png" )
    tabs:AddSheet( "Tools", vgui.Create( "DPanel" ), "icon16/wrench.png" )

    tabs:AddSheet( "Raw Limits", updatePnls.rawLimits, "icon16/application_view_list.png" )


    local usergroupContainer = vgui.Create( "DPanel", frame )
    usergroupContainer:Dock( LEFT )
    usergroupContainer:SetWide( 150 )

    -- update config
    do
        local btn = vgui.Create( "DButton", usergroupContainer )
        btn:Dock( BOTTOM )
        btn:SetTall( 25 )
        btn:SetText( "Update Config" )

        btn.DoClick = function()
            if not config then return end

            Derma_Query(
                "Are you sure you want to update the restrictions and limits on the server?",
                "Update Config",
                "Yes",
                function()
                    net.Start( "prestrict.update" )
                    PRESTRICT.WriteTable( config )
                    net.SendToServer()
                end,
                "No"
            )
        end
    end

    -- request config
    do
        local btn = vgui.Create( "DButton", usergroupContainer )
        btn:Dock( BOTTOM )
        btn:SetTall( 25 )
        btn:SetText( "Request Config" )

        btn.DoClick = requestConfig
    end

    local usergroupList = vgui.Create( "DListView", usergroupContainer )
    usergroupList:Dock( FILL )
    usergroupList:AddColumn( "Usergroup" )

    local usergroups = CAMI.GetUsergroups()
    for name in SortedPairs( usergroups ) do
        usergroupList:AddLine( name ).DoClick = function()
            for _, pnl in pairs( updatePnls ) do
                pnl.UsergroupSelected( name )
            end
        end
    end
end )
