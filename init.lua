ModMaterialsFileAdd("mods/material_pixelscene_lifetime_test/files/materials.xml")

function OnPlayerSpawned(player)
    local x,y = EntityGetTransform(player)
	EntityLoad("mods/material_pixelscene_lifetime_test/files/checker.xml", x-130, y-130)
end