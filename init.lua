ModMaterialsFileAdd("mods/material_pixelscene_lifetime_test/files/materials.xml")

local frame_offset
function OnPlayerSpawned(player)
    local x,y = EntityGetTransform(player)
	--EntityLoad("mods/material_pixelscene_lifetime_test/files/vl_regular.xml", x-70, y-70)
	LoadPixelScene("mods/material_pixelscene_lifetime_test/files/vl_pixelscene.png", "", x-55, y-55, "", true, nil, nil, nil, true)
    frame_offset = GameGetFrameNum() + 1
end


local last_frame = 0
function OnWorldPreUpdate()
    local frame = GameGetFrameNum()
    if frame >= 155 then
        local current_frame
        while true do
            current_frame = math.floor(GameGetRealWorldTimeSinceStarted()) - frame_offset
            if (last_frame+2) <= current_frame then break end
        end
        print("Frame passed:" .. frame)
        print("Seconds: " .. current_frame)
        last_frame = current_frame
    end
end