local var_0_0 = class("Dorm3dHxHelper")

function var_0_0.Ctor(arg_1_0)
	arg_1_0.materialsBySkin = {}
	arg_1_0.loadedGroups = {}
	arg_1_0.loadingGroups = {}
	arg_1_0.appliedMaterials = setmetatable({}, {
		__mode = "k"
	})
end

local function var_0_1(arg_2_0)
	local var_2_0 = pg.dorm3d_resource[arg_2_0].hx_material

	return type(var_2_0) == "table" and var_2_0 or {}
end

local function var_0_2(arg_3_0)
	return string.lower((string.gsub(arg_3_0, "%s*%(Instance%)$", "")))
end

function var_0_0.GetMaterialResources(arg_4_0)
	local var_4_0 = {}

	if not HXSet.isHx() then
		return var_4_0
	end

	for iter_4_0, iter_4_1 in ipairs(pg.dorm3d_resource.get_id_list_by_ship_group[arg_4_0] or {}) do
		for iter_4_2, iter_4_3 in ipairs(var_0_1(iter_4_1)) do
			if not table.contains(var_4_0, iter_4_3[1]) then
				table.insert(var_4_0, iter_4_3[1])
			end
		end
	end

	return var_4_0
end

function var_0_0.LoadMaterials(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	if not HXSet.isHx() or arg_5_0.loadedGroups[arg_5_2] then
		existCall(arg_5_3)

		return
	end

	if arg_5_0.loadingGroups[arg_5_2] then
		table.insert(arg_5_0.loadingGroups[arg_5_2], arg_5_3)

		return
	end

	arg_5_0.loadingGroups[arg_5_2] = {
		arg_5_3
	}

	local var_5_0 = {}
	local var_5_1 = {}

	for iter_5_0, iter_5_1 in ipairs(pg.dorm3d_resource.get_id_list_by_ship_group[arg_5_2] or {}) do
		var_5_0[iter_5_1] = {}

		for iter_5_2, iter_5_3 in ipairs(var_0_1(iter_5_1)) do
			local var_5_2, var_5_3 = unpack(iter_5_3)

			var_5_1[var_5_2] = var_5_1[var_5_2] or {}

			table.insert(var_5_1[var_5_2], {
				iter_5_1,
				var_5_3
			})
		end
	end

	local var_5_4 = {}

	for iter_5_4, iter_5_5 in pairs(var_5_1) do
		table.insert(var_5_4, function(arg_6_0)
			arg_5_1:StoreBundle(iter_5_4, function()
				for iter_7_0, iter_7_1 in ipairs(iter_5_5) do
					local var_7_0, var_7_1 = unpack(iter_7_1)
					local var_7_2 = AssetBundleHelper.LoadAsset(iter_5_4, var_7_1, typeof(Material))

					assert(not IsNil(var_7_2), string.format("Failed to load Dorm3D HX material: skin=%s bundle=%s asset=%s", var_7_0, iter_5_4, var_7_1))

					var_5_0[var_7_0][var_0_2(var_7_2.name)] = var_7_2
				end

				arg_6_0()
			end)
		end)
	end

	parallelAsync(var_5_4, function()
		for iter_8_0, iter_8_1 in pairs(var_5_0) do
			arg_5_0.materialsBySkin[iter_8_0] = iter_8_1
		end

		arg_5_0.loadedGroups[arg_5_2] = true

		local var_8_0 = arg_5_0.loadingGroups[arg_5_2]

		arg_5_0.loadingGroups[arg_5_2] = nil

		for iter_8_2, iter_8_3 in ipairs(var_8_0) do
			iter_8_3()
		end
	end)
end

function var_0_0.ReplaceMaterials(arg_9_0, arg_9_1, arg_9_2)
	if not HXSet.isHx() or IsNil(arg_9_1) then
		return false
	end

	arg_9_2 = arg_9_2 or var_0_0.GetSkinIdByModelName(arg_9_1.name)

	if not arg_9_2 then
		return false
	end

	local var_9_0 = arg_9_0.materialsBySkin[arg_9_2]

	if not var_9_0 then
		if #var_0_1(arg_9_2) > 0 then
			error("Dorm3D HX materials are not loaded for skin: " .. tostring(arg_9_2))
		end

		return false
	end

	if not next(var_9_0) then
		return false
	end

	local var_9_1 = {}
	local var_9_2 = arg_9_1:GetComponentsInChildren(typeof(Renderer), true)

	table.IpairsCArray(var_9_2, function(arg_10_0, arg_10_1)
		local var_10_0 = arg_10_1.sharedMaterials
		local var_10_1 = arg_9_0.appliedMaterials[arg_10_1]
		local var_10_2 = false

		table.IpairsCArray(var_10_0, function(arg_11_0, arg_11_1)
			if IsNil(arg_11_1) then
				return
			end

			local var_11_0 = var_9_0[var_0_2(arg_11_1.name)]

			if not var_11_0 or arg_11_1 == var_11_0 then
				return
			end

			if var_10_1 and var_10_1.skinId == arg_9_2 and var_10_1.materials[arg_11_0] == arg_11_1 then
				return
			end

			var_10_0[arg_11_0] = var_11_0
			var_10_2 = true

			warning("DORM3D HX REPLACE MATERIAL", arg_11_1.name)
		end)

		if var_10_2 then
			arg_10_1.sharedMaterials = var_10_0

			table.insert(var_9_1, arg_10_1)
		end
	end)

	if #var_9_1 == 0 then
		return false
	end

	GraphicsInterface.Instance:UpdateCharacterMaterialLst(go(arg_9_1))

	for iter_9_0, iter_9_1 in ipairs(var_9_1) do
		arg_9_0.appliedMaterials[iter_9_1] = {
			skinId = arg_9_2,
			materials = iter_9_1.sharedMaterials
		}
	end

	return true
end

function var_0_0.Apply(arg_12_0, arg_12_1, arg_12_2)
	if not HXSet.isHx() or IsNil(arg_12_1) then
		return false
	end

	if var_0_0.ReplaceCharacterParts(arg_12_1, arg_12_2) then
		return true
	end

	return arg_12_0:ReplaceMaterials(arg_12_1, arg_12_2)
end

function var_0_0.GetTimelineMainCharacter()
	local var_13_0 = GameObject.Find("[actor]").transform
	local var_13_1

	table.IpairsCArray(var_13_0:GetComponentsInChildren(typeof("BLHXCharacterPropertiesController")), function(arg_14_0, arg_14_1)
		if arg_14_0 == 0 or var_0_0.GetSkinIdByModelName(arg_14_1.gameObject.name) then
			var_13_1 = arg_14_1.transform
		end
	end)

	return var_13_1
end

function var_0_0.GetSkinIdByModelName(arg_15_0)
	arg_15_0 = string.gsub(arg_15_0, "%s*%(Clone%)$", "")

	for iter_15_0, iter_15_1 in ipairs(pg.dorm3d_resource.all) do
		local var_15_0 = pg.dorm3d_resource[iter_15_1]

		if var_15_0.origin_model == arg_15_0 or var_15_0.model_id == arg_15_0 then
			return iter_15_1
		end
	end

	return nil
end

function var_0_0.ReplaceCharacterParts(arg_16_0, arg_16_1)
	if not HXSet.isHx() then
		return false
	end

	arg_16_1 = arg_16_1 or var_0_0.GetSkinIdByModelName(arg_16_0.name)

	if not arg_16_1 then
		return false
	end

	local var_16_0 = pg.dorm3d_resource[arg_16_1].hx_component

	if not var_16_0 or var_16_0 == "" or #var_16_0 == 0 then
		return false
	end

	local var_16_1 = false

	_.each(var_16_0, function(arg_17_0)
		if not checkABExist(arg_17_0) then
			warning("要替换的部件不存在", arg_17_0)

			return
		end

		GraphicsInterface.Instance:LoadCharacterComponent(go(arg_16_0), arg_17_0)
		warning("ReplaceCharacterPart", arg_17_0)

		var_16_1 = true
	end)

	return var_16_1
end

function var_0_0.ShowHolyLight(arg_18_0, arg_18_1, arg_18_2)
	for iter_18_0, iter_18_1 in ipairs(arg_18_0) do
		if iter_18_1 then
			GetOrAddComponent(iter_18_1, typeof(DormAnimationEventDispatcher))
		end
	end

	if not HXSet.isHx() then
		return false
	end

	arg_18_2 = arg_18_2 or false

	local var_18_0 = {}

	for iter_18_2, iter_18_3 in ipairs(arg_18_0) do
		if iter_18_3 then
			local var_18_1 = var_0_0.GetSkinIdByModelName(iter_18_3.name)

			if var_18_1 then
				for iter_18_4, iter_18_5 in ipairs(pg.dorm3d_holylight.get_id_list_by_skin_id[var_18_1] or {}) do
					table.insert(var_18_0, {
						iter_18_3,
						pg.dorm3d_holylight[iter_18_5]
					})
				end
			end
		end
	end

	UIItemList.StaticAlign(arg_18_1, arg_18_1:GetChild(0), #var_18_0, function(arg_19_0, arg_19_1, arg_19_2)
		local var_19_0, var_19_1 = unpack(var_18_0[arg_19_1 + 1])
		local var_19_2 = arg_19_2:GetComponent(typeof(HolyLightController))

		var_19_2.targetBone = var_19_0:Find(var_19_1.target_bone)
		var_19_2.localAxis = Vector3(unpack(var_19_1.axis))
		var_19_2.invertAxis = var_19_1.invert ~= 0
		var_19_2.defaultAxisThreshold = var_19_1.default_threshold
		var_19_2.axisThreshold = var_19_2.defaultAxisThreshold
		var_19_2.rotationOffset = Vector3(unpack(var_19_1.rotation_offset))

		LoadSpriteAsync(var_19_1.texture, "", function(arg_20_0)
			local var_20_0 = arg_19_2:GetComponent(typeof(Image))

			var_20_0.sprite = arg_20_0
			var_20_0.color = Color.New(unpack(var_19_1.color))
		end)

		var_19_2.baseSize = Vector2(unpack(var_19_1.base_size))
		var_19_2.useRaycastOcclusion = arg_18_2
		var_19_2.targetDispatcher = GetOrAddComponent(var_19_0, typeof(DormAnimationEventDispatcher))
	end)
end

function var_0_0.SetModelHolyLightActive(arg_21_0, arg_21_1, arg_21_2)
	if not HXSet.isHx() or IsNil(arg_21_0) then
		return false
	end

	local var_21_0 = false

	for iter_21_0 = 0, arg_21_1.childCount - 1 do
		local var_21_1 = arg_21_1:GetChild(iter_21_0)
		local var_21_2 = var_21_1:GetComponent(typeof(HolyLightController)).targetBone

		if not IsNil(var_21_2) and var_21_2:IsChildOf(arg_21_0) then
			setActive(var_21_1, arg_21_2)

			var_21_0 = true
		end
	end

	return var_21_0
end

function var_0_0.GetHolyLightScreenShotInfo(arg_22_0)
	local var_22_0 = {}
	local var_22_1 = {}

	for iter_22_0 = 0, arg_22_0.childCount - 1 do
		local var_22_2 = arg_22_0:GetChild(iter_22_0).gameObject

		if isActive(var_22_2) then
			local var_22_3, var_22_4, var_22_5 = var_22_2:GetComponent(typeof(HolyLightController)):GetScreenShotInfo(nil, nil)

			if var_22_3 then
				table.insert(var_22_0, var_22_4)
				table.insert(var_22_1, var_22_5)
			end
		end
	end

	return var_22_1, var_22_0
end

function var_0_0.HideCharacterPart(arg_23_0, arg_23_1, arg_23_2)
	local var_23_0 = var_0_0.GetSkinIdByModelName(arg_23_0.name)

	warning("HideCharacterPart skinId", var_23_0)

	if not var_23_0 then
		return
	end

	local var_23_1 = Dorm3dSkin.New({
		configId = var_23_0
	})

	if arg_23_2 and not var_23_1:ShouldApplyHiddenPartInTimeline() then
		return
	end

	local var_23_2 = var_23_1:GetGroupId()

	arg_23_1 = arg_23_1 or getProxy(ApartmentProxy):getApartment(var_23_2):GetHiddenParts(var_23_0)

	local var_23_3, var_23_4 = var_23_1:GetActiveAndHiddenPartNames(arg_23_1)

	_.each(var_23_3, function(arg_24_0)
		setActive(arg_23_0:Find(arg_24_0), true)
	end)
	_.each(var_23_4, function(arg_25_0)
		setActive(arg_23_0:Find(arg_25_0), false)
	end)
end

return var_0_0
