local entity_id = GetUpdatedEntityID()
local tracker_varcomp
local frame = GameGetFrameNum()

for _, varcomp in ipairs(EntityGetComponent(entity_id, "VariableStorageComponent") or {}) do
	if ComponentGetValue2(varcomp, "name") == "tracker" then
		tracker_varcomp = varcomp
		break
	end
end

if not tracker_varcomp then return end

local function summon_new_test()
	local x,y = EntityGetTransform(entity_id)
	local current_value = ComponentGetValue2(tracker_varcomp, "value_string")
	if current_value == "1" then
		ComponentSetValue2(tracker_varcomp, "value_string", "2")
		LoadPixelScene("mods/material_pixelscene_lifetime_test/files/vl_pixelscene.png",
			"", x-55, y-55, "", true, nil, nil, nil, true)
		print("PIXEL SCENE:")
	else
		ComponentSetValue2(tracker_varcomp, "value_string", "1")
		EntityLoad("mods/material_pixelscene_lifetime_test/files/vl_regular.xml",x,y)
		print("PARTICLE EMITTER:")
	end
end


function material_area_checker_failed(x, y)
	print("FAIL")
	local frames = ComponentGetValue2(tracker_varcomp, "value_int")
	if ComponentGetValue2(tracker_varcomp, "value_bool") == true then
		--print("FAILED AFTER " .. frames .. " FRAMES")
		ComponentSetValue2(tracker_varcomp, "value_bool", false)
		ComponentSetValue2(tracker_varcomp, "value_int", 0)
		frames = 0
	end

	if frames % 15 == 0 and frames < 361 then
		--print(("FAIL AT [%d,%d] FOR [%d]"):format(x,y, frames)) --print 4 times a second
		if frames == 300 then --swap after 6 seconds of failure
			summon_new_test()
		elseif frames == 360 then --print error 1 second later if swap failed
			print("shit broke :/")
			print("shit broke :/")
			print("shit broke :/")
			print("shit broke :/")
			print("shit broke :/")
			print("shit broke :/")
		end
	end
	ComponentSetValue2(tracker_varcomp, "value_int", frames + 1)
end


function material_area_checker_success(x, y)
	print("PASS")
	local frames = ComponentGetValue2(tracker_varcomp, "value_int")
	if ComponentGetValue2(tracker_varcomp, "value_bool") == false then
		--print("SUCCEEDED AFTER " .. frames .. " FRAMES")
		ComponentSetValue2(tracker_varcomp, "value_bool", true)
		ComponentSetValue2(tracker_varcomp, "value_int", 0)
		frames = 0
	end

	if frame % 15 == 0 then
		--print(("SUCCESS AT [%d,%d] FOR [%d]"):format(x,y, frames))
	end
	ComponentSetValue2(tracker_varcomp, "value_int", frames + 1)
end