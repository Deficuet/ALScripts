local var_0_0 = singletonClass("PoolMgr")

pg = pg or {}
pg.PoolMgr = var_0_0
var_0_0.IsDebug = false
var_0_0.RETURN_COUNT_LIMIT = 25

function var_0_0.Ctor(arg_1_0)
	arg_1_0.root = GameObject.New("__Pool__").transform
	arg_1_0.pools = {}
	arg_1_0.keepDic = {}
	arg_1_0.poolMarkDic = {}
	arg_1_0.mark = 0
	arg_1_0.returnCount = 0
	arg_1_0.poolHeaps = {}
	arg_1_0.keepUIs = {
		"ResPanel",
		"WorldResPanel",
		"NewMainUI",
		"DockyardUI",
		"AwardInfoUI",
		"SkillInfoUI",
		"ItemInfoUI",
		"ShipDetailView",
		"LevelFleetSelectView",
		"Loading",
		"WorldUI"
	}
	arg_1_0.storeDic = {
		["ui/share/msgbox_atlas"] = 1,
		["shipyardicon/unknown"] = 1,
		["ui/commonui_atlas"] = 1,
		shipframeb = 1,
		skillframe = 1,
		energy = 1,
		["painting/mat"] = 1,
		shipstatus = 1,
		["ui/story_atlas"] = 1,
		["ui/guide_atlas"] = 1,
		["ui/share/world_common_atlas"] = 1,
		weaponframes = 1,
		attricon = 1,
		skinicon = 1,
		channel = 1,
		custom_builtin = 1,
		shiptype = 1,
		shipframe = 1
	}
	arg_1_0.excessInfos = {
		["char/"] = {
			checkFunc = function(arg_2_0)
				return string.sub(arg_2_0, 1, 5) == "char/"
			end,
			overFunc = function(arg_3_0)
				return arg_3_0:GetLength() > 12
			end
		},
		["painting/"] = {
			checkFunc = function(arg_4_0)
				return string.sub(arg_4_0, 1, 9) == "painting/"
			end,
			overFunc = function(arg_5_0)
				return arg_5_0:GetLength() > 12
			end
		},
		["live2d/"] = {
			checkFunc = function(arg_6_0)
				return string.sub(arg_6_0, 1, 7) == "live2d/"
			end,
			overFunc = function(arg_7_0)
				return arg_7_0:GetLength() > 1
			end
		},
		["spinepainting/"] = {
			checkFunc = function(arg_8_0)
				return string.sub(arg_8_0, 1, 14) == "spinepainting/"
			end,
			overFunc = function(arg_9_0)
				return (ApartmentProxy.CheckDeviceRAMEnough() and 6 or 2) < arg_9_0:GetLength()
			end
		},
		["ui/"] = {
			checkFunc = function(arg_10_0)
				return arg_1_0.pools[arg_10_0].isPrefab and string.sub(arg_10_0, 1, 3) == "ui/"
			end,
			overFunc = function(arg_11_0)
				return arg_11_0:GetLength() > 10
			end
		},
		Sprite = {
			checkFunc = function(arg_12_0)
				return arg_1_0.pools[arg_12_0].type == tostring(typeof(Sprite))
			end,
			overFunc = function(arg_13_0)
				local var_13_0 = arg_1_0:SpriteMemUsage()
				local var_13_1 = 24

				if var_0_0.IsDebug then
					print(string.format("cached sprite size: %.1f/%.1fMB", math.ceil(var_13_0 * 10) / 10, var_13_1))
				end

				return var_13_1 < var_13_0
			end
		},
		NoControl = {
			checkFunc = function(arg_14_0)
				return false
			end,
			overFunc = function(arg_15_0)
				if var_0_0.IsDebug then
					warning("NoControl pool count:" .. arg_15_0:GetLength())
				end

				return arg_15_0:GetLength() > 150
			end
		}
	}
	arg_1_0.excessHeaps = {}

	for iter_1_0, iter_1_1 in pairs(arg_1_0.excessInfos) do
		arg_1_0.excessHeaps[iter_1_0] = Heap.New({}, function(arg_16_0)
			assert(arg_1_0.poolMarkDic[arg_16_0], "key not found in poolMarkDic: " .. arg_16_0)

			return arg_1_0.poolMarkDic[arg_16_0] or 0
		end)
	end
end

function var_0_0.Init(arg_17_0, arg_17_1)
	print("initializing pool manager...")

	for iter_17_0, iter_17_1 in ipairs(arg_17_0.keepUIs) do
		pg.PoolMgr.GetInstance():KeepAssetCache("ui/" .. iter_17_1, "", true)
	end

	local var_17_0 = {}

	for iter_17_2, iter_17_3 in pairs(arg_17_0.storeDic) do
		table.insert(var_17_0, function(arg_18_0)
			AssetBundleHelper.StoreAssetBundle(iter_17_2, arg_18_0)
		end)
	end

	parallelAsync(var_17_0, arg_17_1)
end

function var_0_0.GetKey(arg_19_0, arg_19_1, arg_19_2)
	arg_19_1 = string.lower(arg_19_1)

	return string.format("%s|%s", arg_19_1, arg_19_2), arg_19_1, arg_19_2
end

local var_0_1 = {
	{
		"ui/respanel",
		3
	},
	{
		"ui/worldrespanel",
		3
	},
	{
		"chapter/",
		64
	},
	{
		"emoji/",
		64
	},
	{
		"world/",
		64
	}
}

function var_0_0.GetCapacity(arg_20_0, arg_20_1)
	for iter_20_0, iter_20_1 in ipairs(var_0_1) do
		if string.sub(arg_20_1, 1, #iter_20_1[1]) == iter_20_1[1] then
			return iter_20_1[2]
		end
	end

	return 1
end

function var_0_0.GetPoolAsset(arg_21_0, arg_21_1, arg_21_2, arg_21_3, arg_21_4, arg_21_5)
	arg_21_0:GetOrCreatePool(arg_21_1, arg_21_2, arg_21_3, arg_21_4, function(arg_22_0)
		existCall(arg_21_5, arg_22_0 and arg_22_0:Dequeue() or nil)
	end)
end

function var_0_0.LoadPoolAsset(arg_23_0, arg_23_1, arg_23_2, arg_23_3)
	local var_23_0 = arg_23_0:GetOrCreatePool(arg_23_1, arg_23_2, arg_23_3, false, nil)

	return var_23_0 and var_23_0:NewItem() or nil
end

function var_0_0.LoadPoolAssetAsync(arg_24_0, arg_24_1, arg_24_2, arg_24_3, arg_24_4)
	arg_24_0:GetOrCreatePool(arg_24_1, arg_24_2, arg_24_3, true, function(arg_25_0)
		existCall(arg_24_4, arg_25_0 and arg_25_0:NewItem() or nil)
	end)
end

function var_0_0.ReturnPoolAsset(arg_26_0, arg_26_1, arg_26_2, arg_26_3)
	if arg_26_0.returnCount < 0 then
		-- block empty
	else
		if arg_26_0.returnCount < var_0_0.RETURN_COUNT_LIMIT then
			arg_26_0.returnCount = arg_26_0.returnCount + 1
		else
			arg_26_0.returnCount = -1

			gcAll(false)
		end

		if var_0_0.IsDebug then
			warning("returnCount:" .. arg_26_0.returnCount)
		end
	end

	local var_26_0, var_26_1, var_26_2 = arg_26_0:GetKey(arg_26_1, arg_26_2)

	if IsNil(arg_26_3) then
		Debugger.LogError(debug.traceback("empty obj: " .. var_26_0))
	elseif arg_26_0.pools[var_26_0] then
		arg_26_0.pools[var_26_0]:Enqueue(arg_26_3, true)
		arg_26_0:CheckPoolClear(var_26_0)
	else
		PoolUtil.Destroy(arg_26_3)
	end
end

function var_0_0.GetOrCreatePool(arg_27_0, arg_27_1, arg_27_2, arg_27_3, arg_27_4, arg_27_5)
	local var_27_0 = {}
	local var_27_1, var_27_2, var_27_3 = arg_27_0:GetKey(arg_27_1, arg_27_2)
	local var_27_4 = arg_27_0.pools[var_27_1]

	if not var_27_4 then
		if not arg_27_4 then
			table.insert(var_27_0, function(arg_28_0)
				arg_28_0(AssetBundleHelper.LoadAsset(var_27_2, var_27_3, arg_27_3))
			end)
		else
			table.insert(var_27_0, function(arg_29_0)
				AssetBundleHelper.LoadAssetAsync(var_27_2, var_27_3, arg_27_3, arg_29_0)
			end)
		end

		table.insert(var_27_0, function(arg_30_0, arg_30_1)
			var_27_4 = arg_27_0.pools[var_27_1]

			if not arg_30_1 then
				warning("load asset failed: " .. var_27_2 .. "|" .. var_27_3)
			elseif var_27_4 then
				PoolUtil.Destroy(arg_30_1)
			else
				var_27_4 = arg_27_0:NewPool(var_27_1, arg_30_1)
			end

			arg_30_0()
		end)
	end

	seriesAsync(var_27_0, function()
		if not var_27_4 then
			print("pool asset not exist: " .. var_27_2 .. "|" .. var_27_3)
		else
			arg_27_0:UpdatePoolMark(var_27_1)
		end

		existCall(arg_27_5, var_27_4)
	end)

	return var_27_4
end

function var_0_0.NewPool(arg_32_0, arg_32_1, arg_32_2)
	assert(not arg_32_0.pools[arg_32_1])

	local var_32_0 = PoolUtil.New(arg_32_2, arg_32_0:GetCapacity(arg_32_1), arg_32_0.root)

	var_32_0:SetKeep(tobool(arg_32_0.keepDic[arg_32_1]))

	arg_32_0.pools[arg_32_1] = var_32_0

	arg_32_0:CheckPoolHeaps(arg_32_1)

	return var_32_0
end

function var_0_0.ClearPool(arg_33_0, arg_33_1)
	local var_33_0 = arg_33_0.pools[arg_33_1]

	if not var_33_0 then
		return
	end

	var_33_0:Clear()

	arg_33_0.pools[arg_33_1] = nil

	arg_33_0:RemovePoolHeaps(arg_33_1)
end

function var_0_0.GetPool(arg_34_0, arg_34_1, arg_34_2)
	local var_34_0, var_34_1, var_34_2 = arg_34_0:GetKey(arg_34_1, arg_34_2)

	return arg_34_0.pools[var_34_0]
end

function var_0_0.UpdatePoolMark(arg_35_0, arg_35_1)
	if arg_35_0.keepDic[arg_35_1] then
		return
	end

	arg_35_0.mark = arg_35_0.mark + 1
	arg_35_0.poolMarkDic[arg_35_1] = arg_35_0.mark

	for iter_35_0, iter_35_1 in ipairs(arg_35_0.poolHeaps[arg_35_1]) do
		arg_35_0.excessHeaps[iter_35_1]:UpdateValue(arg_35_1)
	end
end

function var_0_0.CheckPoolHeaps(arg_36_0, arg_36_1)
	if not arg_36_0.poolHeaps[arg_36_1] then
		arg_36_0.poolHeaps[arg_36_1] = {}

		for iter_36_0, iter_36_1 in pairs(arg_36_0.excessHeaps) do
			if arg_36_0.excessInfos[iter_36_0].checkFunc(arg_36_1) then
				table.insert(arg_36_0.poolHeaps[arg_36_1], iter_36_0)
			end
		end

		if #arg_36_0.poolHeaps[arg_36_1] == 0 then
			table.insert(arg_36_0.poolHeaps[arg_36_1], "NoControl")
		end
	end

	arg_36_0:UpdatePoolMark(arg_36_1)

	if not arg_36_0.poolMarkDic[arg_36_1] then
		return
	end

	for iter_36_2, iter_36_3 in ipairs(arg_36_0.poolHeaps[arg_36_1]) do
		local var_36_0 = arg_36_0.excessHeaps[iter_36_3]

		var_36_0:PUSH(arg_36_1)

		local var_36_1 = arg_36_0.excessInfos[iter_36_3]

		while var_36_0:GetLength() > 0 and var_36_1.overFunc(var_36_0) do
			local var_36_2 = var_36_0:GetTop()

			arg_36_0:ClearPool(var_36_2.element)
		end
	end
end

function var_0_0.RemovePoolHeaps(arg_37_0, arg_37_1)
	if not arg_37_0.poolMarkDic[arg_37_1] then
		return
	end

	for iter_37_0, iter_37_1 in ipairs(arg_37_0.poolHeaps[arg_37_1]) do
		arg_37_0.excessHeaps[iter_37_1]:POP(arg_37_1)
	end

	arg_37_0.poolMarkDic[arg_37_1] = nil
end

function var_0_0.KeepAssetCache(arg_38_0, arg_38_1, arg_38_2, arg_38_3)
	local var_38_0, var_38_1, var_38_2 = arg_38_0:GetKey(arg_38_1, arg_38_2)

	arg_38_0.keepDic[var_38_0] = arg_38_3 or nil

	if arg_38_0.pools[var_38_0] then
		arg_38_0.pools[var_38_0]:SetKeep(tobool(arg_38_0.keepDic[var_38_0]))

		if arg_38_3 then
			arg_38_0:RemovePoolHeaps(var_38_0)
		elseif arg_38_0:CheckPoolClear(var_38_0) then
			-- block empty
		else
			arg_38_0:CheckPoolHeaps(var_38_0)
		end
	end
end

function var_0_0.CheckPoolClear(arg_39_0, arg_39_1, arg_39_2)
	local var_39_0 = arg_39_0.pools[arg_39_1]

	if not var_39_0 then
		return true
	end

	if not arg_39_0.keepDic[arg_39_1] and (arg_39_2 or var_39_0:AllReturned() and arg_39_0.poolHeaps[arg_39_1][1] == "NoControl") then
		arg_39_0:ClearPool(arg_39_1)

		return true
	end

	return false
end

function var_0_0.PreloadAsset(arg_40_0, arg_40_1, arg_40_2, arg_40_3, arg_40_4, arg_40_5)
	local var_40_0 = {}
	local var_40_1, var_40_2, var_40_3 = arg_40_0:GetKey(arg_40_1, arg_40_2)

	if not arg_40_0.pools[var_40_1] then
		table.insert(var_40_0, function(arg_41_0)
			arg_40_0:GetOrCreatePool(var_40_2, var_40_3, arg_40_3, arg_40_4, arg_41_0)
		end)
	end

	seriesAsync(var_40_0, arg_40_5)
end

function var_0_0.SpriteMemUsage(arg_42_0)
	local var_42_0 = 0
	local var_42_1 = 9.5367431640625e-07
	local var_42_2 = arg_42_0.excessHeaps.Sprite

	for iter_42_0, iter_42_1 in ipairs(var_42_2.array) do
		local var_42_3 = arg_42_0.pools[iter_42_1].origin.texture
		local var_42_4 = var_42_3 and var_42_3.format
		local var_42_5 = 4

		if IsNil(var_42_3) then
			Debugger.LogError(debug.traceback("empty texture: " .. iter_42_1))

			var_42_5 = 4
		elseif var_42_4 == TextureFormat.RGB24 then
			var_42_5 = 3
		elseif var_42_4 == TextureFormat.ARGB4444 or var_42_4 == TextureFormat.RGBA4444 then
			var_42_5 = 2
		elseif var_42_4 == TextureFormat.DXT5 or var_42_4 == TextureFormat.ASTC_4x4 or var_42_4 == TextureFormat.ETC2_RGBA8 then
			var_42_5 = 1
		elseif var_42_4 == TextureFormat.PVRTC_RGB4 or var_42_4 == TextureFormat.PVRTC_RGBA4 or var_42_4 == TextureFormat.ETC_RGB4 or var_42_4 == TextureFormat.ETC2_RGB or var_42_4 == TextureFormat.ASTC_6x6 or var_42_4 == TextureFormat.DXT1 then
			var_42_5 = 0.5
		end

		var_42_0 = var_42_0 + var_42_3.width * var_42_3.height * var_42_5 * var_42_1 / 8
	end

	return var_42_0
end

function var_0_0.ClearAllSprite(arg_43_0)
	local var_43_0 = arg_43_0.excessHeaps.Sprite

	while var_43_0:GetLength() > 0 do
		local var_43_1 = var_43_0:GetTop()

		arg_43_0:ClearPool(var_43_1.element)
	end
end

function var_0_0.ClearAllHeaps(arg_44_0)
	for iter_44_0, iter_44_1 in pairs(arg_44_0.excessHeaps) do
		while iter_44_1:GetLength() > 0 do
			local var_44_0 = iter_44_1:GetTop()

			arg_44_0:ClearPool(var_44_0.element)
		end
	end
end

function var_0_0.GCHandle(arg_45_0)
	arg_45_0.returnCount = 0

	AssetBundleHelper.UnloadUnusedAssetBundles()
	AssetBundleHelper.ResUnloadAsync()
end

return var_0_0
