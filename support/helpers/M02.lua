local var_0_0 = UnityEngine

function flog(arg_1_0, arg_1_1)
	if arg_1_0 and arg_1_1 and pg.ConnectionMgr.GetInstance():isConnected() then
		pg.m02:sendNotification(GAME.SEND_CMD, {
			cmd = "log",
			arg1 = arg_1_0,
			arg2 = arg_1_1
		})
	end
end

function throttle(arg_2_0, arg_2_1, arg_2_2)
	local var_2_0
	local var_2_1
	local var_2_2
	local var_2_3 = 0

	local function var_2_4()
		var_2_3 = arg_2_2 and Time.unscaledTime or 0
		var_2_0 = nil
		var_2_2 = arg_2_0(unpackEx(var_2_1))

		if not var_2_0 then
			var_2_1 = nil
		end
	end

	return function(...)
		local var_4_0 = Time.unscaledTime

		if not var_2_3 and not arg_2_2 then
			var_2_3 = var_4_0
		end

		local var_4_1 = arg_2_1 - (var_4_0 - var_2_3)

		var_2_1 = packEx(...)

		if var_4_1 <= 0 or var_4_1 > arg_2_1 then
			if var_2_0 then
				var_2_0:Stop()

				var_2_0 = nil
			end

			var_2_3 = var_4_0
			var_2_2 = arg_2_0(unpackEx(var_2_1))

			if not var_2_0 then
				var_2_1 = nil
			end
		elseif not var_2_0 and arg_2_2 then
			var_2_0 = Timer.New(var_2_4, var_4_1, 1)

			var_2_0:Start()
		end

		return var_2_2
	end
end

function debounce(arg_5_0, arg_5_1, arg_5_2)
	local var_5_0
	local var_5_1
	local var_5_2
	local var_5_3
	local var_5_4

	local function var_5_5()
		local var_6_0 = Time.unscaledTime - var_5_2

		if var_6_0 < arg_5_1 and var_6_0 > 0 then
			var_5_0 = Timer.New(var_5_5, arg_5_1 - var_6_0, 1)

			var_5_0:Start()
		else
			var_5_0 = nil

			if not arg_5_2 then
				var_5_3 = arg_5_0(unpackEx(var_5_1))

				if not var_5_0 then
					var_5_1 = nil
				end
			else
				arg_5_2 = false
			end
		end
	end

	return function(...)
		var_5_1 = packEx(...)
		var_5_2 = Time.unscaledTime

		local var_7_0 = arg_5_2 and not var_5_0

		if not var_5_0 then
			var_5_0 = Timer.New(var_5_5, arg_5_1, 1)

			var_5_0:Start()
		end

		if var_7_0 then
			var_5_3 = arg_5_0(unpackEx(var_5_1))
			var_5_1 = nil
		end

		return var_5_3
	end
end

function createLog(arg_8_0, arg_8_1)
	if LOG and arg_8_1 then
		return function(...)
			print(arg_8_0 .. ": ", ...)
		end
	else
		print(arg_8_0 .. ": log disabled")

		return function()
			return
		end
	end
end

function getProxy(arg_11_0)
	assert(pg.m02, "game is not started")

	return pg.m02:retrieveProxy(arg_11_0.__cname)
end

function LoadAndInstantiateAsync(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4)
	arg_12_4 = defaultValue(arg_12_4, true)
	arg_12_3 = defaultValue(arg_12_3, true)
	arg_12_0, arg_12_1 = HXSet.autoHxShift(arg_12_0 .. "/", arg_12_1)

	ResourceMgr.Inst:getAssetAsync(arg_12_0 .. arg_12_1, "", var_0_0.Events.UnityAction_UnityEngine_Object(function(arg_13_0)
		local var_13_0 = Instantiate(arg_13_0)

		arg_12_2(var_13_0)
	end), arg_12_3, arg_12_4)
end

function LoadAndInstantiateSync(arg_14_0, arg_14_1, arg_14_2, arg_14_3)
	arg_14_3 = defaultValue(arg_14_3, true)
	arg_14_2 = defaultValue(arg_14_2, true)
	arg_14_0, arg_14_1 = HXSet.autoHxShift(arg_14_0 .. "/", arg_14_1)

	local var_14_0 = ResourceMgr.Inst:getAssetSync(arg_14_0 .. arg_14_1, "", arg_14_2, arg_14_3)

	return (Instantiate(var_14_0))
end

local var_0_1 = {}

function LoadSprite(arg_15_0, arg_15_1)
	return LoadAny(arg_15_0, arg_15_1, typeof(Sprite))
end

function LoadSpriteAtlasAsync(arg_16_0, arg_16_1, arg_16_2)
	LoadAnyAsync(arg_16_0, arg_16_1, typeof(Sprite), arg_16_2)
end

function LoadSpriteAsync(arg_17_0, arg_17_1)
	LoadSpriteAtlasAsync(arg_17_0, "", arg_17_1)
end

function LoadAny(arg_18_0, arg_18_1, arg_18_2)
	arg_18_0, arg_18_1 = HXSet.autoHxShiftPath(arg_18_0, arg_18_1)

	return AssetBundleHelper.LoadAsset(arg_18_0, arg_18_1, arg_18_2, false, nil, true)
end

function LoadAnyAsync(arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	arg_19_0, arg_19_1 = HXSet.autoHxShiftPath(arg_19_0, arg_19_1)

	AssetBundleHelper.LoadAsset(arg_19_0, arg_19_1, arg_19_2, true, arg_19_3, true)
end

function LoadImageSpriteAtlasAsync(arg_20_0, arg_20_1, arg_20_2, arg_20_3)
	local var_20_0 = arg_20_2:GetComponent(typeof(Image))

	var_20_0.enabled = false
	var_0_1[var_20_0] = arg_20_0

	LoadSpriteAtlasAsync(arg_20_0, arg_20_1, function(arg_21_0)
		if not IsNil(var_20_0) and var_0_1[var_20_0] == arg_20_0 then
			var_0_1[var_20_0] = nil
			var_20_0.enabled = true
			var_20_0.sprite = arg_21_0

			if arg_20_3 then
				var_20_0:SetNativeSize()
			end
		end
	end)
end

function LoadImageSpriteAsync(arg_22_0, arg_22_1, arg_22_2)
	LoadImageSpriteAtlasAsync(arg_22_0, nil, arg_22_1, arg_22_2)
end

function GetSpriteFromAtlas(arg_23_0, arg_23_1)
	local var_23_0

	arg_23_0, arg_23_1 = HXSet.autoHxShiftPath(arg_23_0, arg_23_1)

	PoolMgr.GetInstance():GetSprite(arg_23_0, arg_23_1, false, function(arg_24_0)
		var_23_0 = arg_24_0
	end)

	return var_23_0
end

function GetSpriteFromAtlasAsync(arg_25_0, arg_25_1, arg_25_2)
	arg_25_0, arg_25_1 = HXSet.autoHxShiftPath(arg_25_0, arg_25_1)

	PoolMgr.GetInstance():GetSprite(arg_25_0, arg_25_1, true, function(arg_26_0)
		arg_25_2(arg_26_0)
	end)
end

function GetImageSpriteFromAtlasAsync(arg_27_0, arg_27_1, arg_27_2, arg_27_3)
	arg_27_0, arg_27_1 = HXSet.autoHxShiftPath(arg_27_0, arg_27_1)

	local var_27_0 = arg_27_2:GetComponent(typeof(Image))

	var_27_0.enabled = false
	var_0_1[var_27_0] = arg_27_0 .. arg_27_1

	GetSpriteFromAtlasAsync(arg_27_0, arg_27_1, function(arg_28_0)
		if not IsNil(var_27_0) and var_0_1[var_27_0] == arg_27_0 .. arg_27_1 then
			var_0_1[var_27_0] = nil
			var_27_0.enabled = true
			var_27_0.sprite = arg_28_0

			if arg_27_3 then
				var_27_0:SetNativeSize()
			end
		end
	end)
end

function GetPrefabFromAtlasAsync(arg_29_0, arg_29_1, arg_29_2)
	local var_29_0 = pg.PoolMgr.GetInstance()

	var_0_1[arg_29_1] = arg_29_0

	var_29_0:GetPrefab(arg_29_0, "", true, function(arg_30_0)
		if IsNil(arg_29_1) or var_0_1[arg_29_1] ~= arg_29_0 then
			var_29_0:ReturnPrefab(arg_29_0, "", arg_30_0)

			return
		elseif tf(arg_29_1):Find(arg_30_0.name) then
			var_29_0:ReturnPrefab(arg_29_0, "", arg_30_0)

			arg_30_0 = tf(arg_29_1):Find(arg_30_0.name).gameObject
		else
			setParent(arg_30_0, arg_29_1)
		end

		var_0_1[arg_29_1] = nil

		arg_29_2(arg_30_0)
	end)
end

function SetAction(arg_31_0, arg_31_1, arg_31_2)
	local var_31_0 = GetComponent(arg_31_0, "SkeletonGraphic").AnimationState

	var_31_0:SetAnimation(0, arg_31_1, defaultValue(arg_31_2, true))
	var_31_0:Update(Time.deltaTime)
end

function SetActionCallback(arg_32_0, arg_32_1)
	GetOrAddComponent(arg_32_0, typeof(SpineAnimUI)):SetActionCallBack(arg_32_1)
end

function emojiText(arg_33_0, arg_33_1)
	local var_33_0 = GetComponent(arg_33_0, "TextMesh")
	local var_33_1 = GetComponent(arg_33_0, "MeshRenderer")
	local var_33_2 = Shader.Find("UI/Unlit/Transparent")
	local var_33_3 = var_33_1.materials
	local var_33_4 = {
		var_33_3[0]
	}
	local var_33_5 = {}
	local var_33_6 = 0
	local var_33_7 = {}
	local var_33_8 = string.gsub(arg_33_1, "#(%d+)#", function(arg_34_0)
		if not var_33_5[arg_34_0] then
			var_33_6 = var_33_6 + 1
			var_33_7["emoji" .. arg_34_0] = Material.New(var_33_2)

			table.insert(var_33_4, mat)

			var_33_5[arg_34_0] = var_33_6

			local var_34_0 = var_33_6
		end

		return "<quad material=" .. var_33_6 .. " />"
	end)
	local var_33_9 = AssetBundleHelper.LoadManyAssets("emojis", underscore.keys(var_33_7), nil, false, nil, true)

	for iter_33_0, iter_33_1 in pairs(var_33_7) do
		iter_33_1.mainTexture = var_33_9[iter_33_0]
	end

	var_33_0.text = var_33_8
	var_33_1.materials = var_33_4
end

function setPaintingImg(arg_35_0, arg_35_1)
	local var_35_0 = LoadSprite("painting/" .. arg_35_1) or LoadSprite("painting/unknown")

	setImageSprite(arg_35_0, var_35_0)
	resetAspectRatio(arg_35_0)
end

function setPaintingPrefab(arg_36_0, arg_36_1, arg_36_2, arg_36_3, arg_36_4, arg_36_5)
	local var_36_0 = findTF(arg_36_0, "fitter")

	assert(var_36_0, "请添加子物体fitter")
	removeAllChildren(var_36_0)

	local var_36_1 = GetOrAddComponent(var_36_0, "PaintingScaler")

	var_36_1.FrameName = arg_36_2 or ""
	var_36_1.Tween = 1

	local var_36_2 = arg_36_1

	if not arg_36_3 and checkABExist("painting/" .. arg_36_1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. arg_36_1, 0) ~= 0 then
		arg_36_1 = arg_36_1 .. "_n"
	end

	PoolMgr.GetInstance():GetPainting(arg_36_1, false, function(arg_37_0)
		setParent(arg_37_0, var_36_0, false)

		local var_37_0 = findTF(arg_37_0, "Touch")

		if not IsNil(var_37_0) then
			setActive(var_37_0, false)
		end

		local var_37_1 = findTF(arg_37_0, "hx")

		if not IsNil(var_37_1) then
			setActive(var_37_1, HXSet.isHx())
		end

		ShipExpressionHelper.SetExpression(var_36_0:GetChild(0), var_36_2)
		existCall(arg_36_5)
	end)
	PaintingShiftTransform(var_36_0, arg_36_2, arg_36_4)
end

local var_0_2 = {}

function setPaintingPrefabAsync(arg_38_0, arg_38_1, arg_38_2, arg_38_3, arg_38_4)
	local var_38_0 = arg_38_1

	if checkABExist("painting/" .. arg_38_1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. arg_38_1, 0) ~= 0 then
		arg_38_1 = arg_38_1 .. "_n"
	end

	LoadPaintingPrefabAsync(arg_38_0, var_38_0, arg_38_1, arg_38_2, arg_38_3, arg_38_4)
end

function LoadPaintingPrefabAsync(arg_39_0, arg_39_1, arg_39_2, arg_39_3, arg_39_4, arg_39_5)
	local var_39_0 = findTF(arg_39_0, "fitter")

	assert(var_39_0, "请添加子物体fitter")
	removeAllChildren(var_39_0)

	local var_39_1 = GetOrAddComponent(var_39_0, "PaintingScaler")

	var_39_1.FrameName = arg_39_3 or ""
	var_39_1.Tween = 1
	var_0_2[arg_39_0] = arg_39_2

	PoolMgr.GetInstance():GetPainting(arg_39_2, true, function(arg_40_0)
		if IsNil(arg_39_0) or var_0_2[arg_39_0] ~= arg_39_2 then
			PoolMgr.GetInstance():ReturnPainting(arg_39_2, arg_40_0)

			return
		else
			setParent(arg_40_0, var_39_0, false)

			var_0_2[arg_39_0] = nil

			ShipExpressionHelper.SetExpression(arg_40_0, arg_39_1)
		end

		local var_40_0 = findTF(arg_40_0, "Touch")

		if not IsNil(var_40_0) then
			setActive(var_40_0, false)
		end

		local var_40_1 = findTF(arg_40_0, "Drag")

		if not IsNil(var_40_1) then
			setActive(var_40_1, false)
		end

		local var_40_2 = findTF(arg_40_0, "hx")

		if not IsNil(var_40_2) then
			setActive(var_40_2, HXSet.isHx())
		end

		if arg_39_4 then
			arg_39_4(arg_40_0)
		end
	end)
	PaintingShiftTransform(var_39_0, arg_39_3, arg_39_5)
end

local var_0_3 = {
	pifu = "skin_card_shift",
	biandui = "formation_shift"
}

function PaintingShiftTransform(arg_41_0, arg_41_1, arg_41_2)
	local var_41_0 = arg_41_0.parent:GetComponent(typeof(RectTransform))
	local var_41_1 = var_0_3[arg_41_1]

	if var_41_1 ~= nil and arg_41_2 ~= nil then
		local var_41_2 = pg.ship_skin_newmainui_shift[arg_41_2.skinID]

		if var_41_2 then
			local var_41_3 = var_41_2[var_41_1]

			var_41_0.localEulerAngles = Vector3(0, 0, var_41_3[5] and var_41_3[5] or 0)

			return
		end
	end

	var_41_0.localEulerAngles = Vector3(0, 0, 0)
end

function retPaintingPrefab(arg_42_0, arg_42_1, arg_42_2)
	if arg_42_0 and arg_42_1 then
		local var_42_0 = findTF(arg_42_0, "fitter")

		if var_42_0 and var_42_0.childCount > 0 then
			local var_42_1 = var_42_0:GetChild(0)

			if not IsNil(var_42_1) then
				local var_42_2 = findTF(var_42_1, "Touch")

				if not IsNil(var_42_2) then
					eachChild(var_42_2, function(arg_43_0)
						local var_43_0 = arg_43_0:GetComponent(typeof(Button))

						if not IsNil(var_43_0) then
							removeOnButton(arg_43_0)
						end
					end)
				end

				if not arg_42_2 then
					PoolMgr.GetInstance():ReturnPainting(string.gsub(var_42_1.name, "%(Clone%)", ""), var_42_1.gameObject)
				else
					PoolMgr.GetInstance():ReturnPaintingWithPrefix(string.gsub(var_42_1.name, "%(Clone%)", ""), var_42_1.gameObject, arg_42_2)
				end
			end
		end

		var_0_2[arg_42_0] = nil
	end
end

function checkPaintingPrefab(arg_44_0, arg_44_1, arg_44_2, arg_44_3, arg_44_4)
	local var_44_0 = findTF(arg_44_0, "fitter")

	assert(var_44_0, "请添加子物体fitter")
	removeAllChildren(var_44_0)

	local var_44_1 = GetOrAddComponent(var_44_0, "PaintingScaler")

	var_44_1.FrameName = arg_44_2 or ""
	var_44_1.Tween = 1

	local var_44_2 = arg_44_4 or "painting/"
	local var_44_3 = arg_44_1

	if not arg_44_3 and checkABExist(var_44_2 .. arg_44_1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. arg_44_1, 0) ~= 0 then
		arg_44_1 = arg_44_1 .. "_n"
	end

	return var_44_0, arg_44_1, var_44_3
end

function onLoadedPaintingPrefab(arg_45_0)
	local var_45_0 = arg_45_0.paintingTF
	local var_45_1 = arg_45_0.fitterTF
	local var_45_2 = arg_45_0.defaultPaintingName

	setParent(var_45_0, var_45_1, false)

	local var_45_3 = findTF(var_45_0, "Touch")

	if not IsNil(var_45_3) then
		setActive(var_45_3, false)
	end

	local var_45_4 = findTF(var_45_0, "hx")

	if not IsNil(var_45_4) then
		setActive(var_45_4, HXSet.isHx())
	end

	ShipExpressionHelper.SetExpression(var_45_1:GetChild(0), var_45_2)
end

function onLoadedPaintingPrefabAsync(arg_46_0)
	local var_46_0 = arg_46_0.paintingTF
	local var_46_1 = arg_46_0.fitterTF
	local var_46_2 = arg_46_0.objectOrTransform
	local var_46_3 = arg_46_0.paintingName
	local var_46_4 = arg_46_0.defaultPaintingName
	local var_46_5 = arg_46_0.callback

	if IsNil(var_46_2) or var_0_2[var_46_2] ~= var_46_3 then
		PoolMgr.GetInstance():ReturnPainting(var_46_3, var_46_0)

		return
	else
		setParent(var_46_0, var_46_1, false)

		var_0_2[var_46_2] = nil

		ShipExpressionHelper.SetExpression(var_46_0, var_46_4)
	end

	local var_46_6 = findTF(var_46_0, "Touch")

	if not IsNil(var_46_6) then
		setActive(var_46_6, false)
	end

	local var_46_7 = findTF(var_46_0, "hx")

	if not IsNil(var_46_7) then
		setActive(var_46_7, HXSet.isHx())
	end

	if var_46_5 then
		var_46_5()
	end
end

function setCommanderPaintingPrefab(arg_47_0, arg_47_1, arg_47_2, arg_47_3)
	local var_47_0, var_47_1, var_47_2 = checkPaintingPrefab(arg_47_0, arg_47_1, arg_47_2, arg_47_3)

	PoolMgr.GetInstance():GetPaintingWithPrefix(var_47_1, false, function(arg_48_0)
		local var_48_0 = {
			paintingTF = arg_48_0,
			fitterTF = var_47_0,
			defaultPaintingName = var_47_2
		}

		onLoadedPaintingPrefab(var_48_0)
	end, "commanderpainting/")
end

function setCommanderPaintingPrefabAsync(arg_49_0, arg_49_1, arg_49_2, arg_49_3, arg_49_4)
	local var_49_0, var_49_1, var_49_2 = checkPaintingPrefab(arg_49_0, arg_49_1, arg_49_2, arg_49_4)

	var_0_2[arg_49_0] = var_49_1

	PoolMgr.GetInstance():GetPaintingWithPrefix(var_49_1, true, function(arg_50_0)
		local var_50_0 = {
			paintingTF = arg_50_0,
			fitterTF = var_49_0,
			objectOrTransform = arg_49_0,
			paintingName = var_49_1,
			defaultPaintingName = var_49_2,
			callback = arg_49_3
		}

		onLoadedPaintingPrefabAsync(var_50_0)
	end, "commanderpainting/")
end

function retCommanderPaintingPrefab(arg_51_0, arg_51_1)
	retPaintingPrefab(arg_51_0, arg_51_1, "commanderpainting/")
end

function setMetaPaintingPrefab(arg_52_0, arg_52_1, arg_52_2, arg_52_3)
	local var_52_0, var_52_1, var_52_2 = checkPaintingPrefab(arg_52_0, arg_52_1, arg_52_2, arg_52_3)

	PoolMgr.GetInstance():GetPaintingWithPrefix(var_52_1, false, function(arg_53_0)
		local var_53_0 = {
			paintingTF = arg_53_0,
			fitterTF = var_52_0,
			defaultPaintingName = var_52_2
		}

		onLoadedPaintingPrefab(var_53_0)
	end, "metapainting/")
end

function setMetaPaintingPrefabAsync(arg_54_0, arg_54_1, arg_54_2, arg_54_3, arg_54_4)
	local var_54_0, var_54_1, var_54_2 = checkPaintingPrefab(arg_54_0, arg_54_1, arg_54_2, arg_54_4)

	var_0_2[arg_54_0] = var_54_1

	PoolMgr.GetInstance():GetPaintingWithPrefix(var_54_1, true, function(arg_55_0)
		local var_55_0 = {
			paintingTF = arg_55_0,
			fitterTF = var_54_0,
			objectOrTransform = arg_54_0,
			paintingName = var_54_1,
			defaultPaintingName = var_54_2,
			callback = arg_54_3
		}

		onLoadedPaintingPrefabAsync(var_55_0)
	end, "metapainting/")
end

function retMetaPaintingPrefab(arg_56_0, arg_56_1)
	retPaintingPrefab(arg_56_0, arg_56_1, "metapainting/")
end

function setGuildPaintingPrefab(arg_57_0, arg_57_1, arg_57_2, arg_57_3)
	local var_57_0, var_57_1, var_57_2 = checkPaintingPrefab(arg_57_0, arg_57_1, arg_57_2, arg_57_3)

	PoolMgr.GetInstance():GetPaintingWithPrefix(var_57_1, false, function(arg_58_0)
		local var_58_0 = {
			paintingTF = arg_58_0,
			fitterTF = var_57_0,
			defaultPaintingName = var_57_2
		}

		onLoadedPaintingPrefab(var_58_0)
	end, "guildpainting/")
end

function setGuildPaintingPrefabAsync(arg_59_0, arg_59_1, arg_59_2, arg_59_3, arg_59_4)
	local var_59_0, var_59_1, var_59_2 = checkPaintingPrefab(arg_59_0, arg_59_1, arg_59_2, arg_59_4)

	var_0_2[arg_59_0] = var_59_1

	PoolMgr.GetInstance():GetPaintingWithPrefix(var_59_1, true, function(arg_60_0)
		local var_60_0 = {
			paintingTF = arg_60_0,
			fitterTF = var_59_0,
			objectOrTransform = arg_59_0,
			paintingName = var_59_1,
			defaultPaintingName = var_59_2,
			callback = arg_59_3
		}

		onLoadedPaintingPrefabAsync(var_60_0)
	end, "guildpainting/")
end

function retGuildPaintingPrefab(arg_61_0, arg_61_1)
	retPaintingPrefab(arg_61_0, arg_61_1, "guildpainting/")
end

function setShopPaintingPrefab(arg_62_0, arg_62_1, arg_62_2, arg_62_3)
	local var_62_0, var_62_1, var_62_2 = checkPaintingPrefab(arg_62_0, arg_62_1, arg_62_2, arg_62_3)

	PoolMgr.GetInstance():GetPaintingWithPrefix(var_62_1, false, function(arg_63_0)
		local var_63_0 = {
			paintingTF = arg_63_0,
			fitterTF = var_62_0,
			defaultPaintingName = var_62_2
		}
		local var_63_1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		local var_63_2 = findTF(arg_63_0, "exchange_hx_ch" .. var_63_1)

		if not IsNil(var_63_2) then
			setActive(var_63_2, HXSet.isHx())
		end

		onLoadedPaintingPrefab(var_63_0)
	end, "shoppainting/")
end

function retShopPaintingPrefab(arg_64_0, arg_64_1)
	retPaintingPrefab(arg_64_0, arg_64_1, "shoppainting/")
end

function setBuildPaintingPrefabAsync(arg_65_0, arg_65_1, arg_65_2, arg_65_3, arg_65_4)
	local var_65_0, var_65_1, var_65_2 = checkPaintingPrefab(arg_65_0, arg_65_1, arg_65_2, arg_65_4)

	var_0_2[arg_65_0] = var_65_1

	PoolMgr.GetInstance():GetPaintingWithPrefix(var_65_1, true, function(arg_66_0)
		local var_66_0 = {
			paintingTF = arg_66_0,
			fitterTF = var_65_0,
			objectOrTransform = arg_65_0,
			paintingName = var_65_1,
			defaultPaintingName = var_65_2,
			callback = arg_65_3
		}

		onLoadedPaintingPrefabAsync(var_66_0)
	end, "buildpainting/")
end

function retBuildPaintingPrefab(arg_67_0, arg_67_1)
	retPaintingPrefab(arg_67_0, arg_67_1, "buildpainting/")
end

function setColorCount(arg_68_0, arg_68_1, arg_68_2)
	setText(arg_68_0, string.format(arg_68_1 < arg_68_2 and "<color=" .. COLOR_RED .. ">%d</color>/%d" or "%d/%d", arg_68_1, arg_68_2))
end

function customColorCount(arg_69_0, arg_69_1, arg_69_2, arg_69_3, arg_69_4)
	arg_69_0.text = _customColorCount(arg_69_1, arg_69_2, arg_69_3, arg_69_4)
end

function _customColorCount(arg_70_0, arg_70_1, arg_70_2, arg_70_3)
	local var_70_0 = arg_70_0 < arg_70_1 and arg_70_3 or arg_70_2

	return string.format("<color=" .. var_70_0 .. ">%d</color>/%d" or "%d/%d", arg_70_0, arg_70_1)
end

function setColorStr(arg_71_0, arg_71_1)
	return "<color=" .. arg_71_1 .. ">" .. arg_71_0 .. "</color>"
end

function setSizeStr(arg_72_0, arg_72_1)
	local var_72_0, var_72_1 = string.gsub(arg_72_0, "[<]size=%d+[>]", "<size=" .. arg_72_1 .. ">")

	if var_72_1 == 0 then
		var_72_0 = "<size=" .. arg_72_1 .. ">" .. var_72_0 .. "</size>"
	end

	return var_72_0
end

function getBgm(arg_73_0, arg_73_1)
	local var_73_0 = pg.voice_bgm[arg_73_0]

	if pg.CriMgr.GetInstance():IsDefaultBGM() then
		return var_73_0 and var_73_0.default_bgm or nil
	elseif var_73_0 then
		if var_73_0.special_bgm and type(var_73_0.special_bgm) == "table" and #var_73_0.special_bgm > 0 and _.all(var_73_0.special_bgm, function(arg_74_0)
			return type(arg_74_0) == "table" and #arg_74_0 > 2 and type(arg_74_0[2]) == "number"
		end) then
			local var_73_1 = Clone(var_73_0.special_bgm)

			table.sort(var_73_1, function(arg_75_0, arg_75_1)
				return arg_75_0[2] > arg_75_1[2]
			end)

			local var_73_2 = ""

			_.each(var_73_1, function(arg_76_0)
				if var_73_2 ~= "" then
					return
				end

				local var_76_0 = arg_76_0[1]
				local var_76_1 = arg_76_0[3]

				switch(var_76_0, {
					function()
						local var_77_0 = var_76_1[1]
						local var_77_1 = var_76_1[2]

						if #var_77_0 == 1 then
							if var_77_0[1] ~= "always" then
								return
							end
						elseif not pg.TimeMgr.GetInstance():inTime(var_77_0) then
							return
						end

						_.each(var_77_1, function(arg_78_0)
							if var_73_2 ~= "" then
								return
							end

							if #arg_78_0 == 2 and pg.TimeMgr.GetInstance():inPeriod(arg_78_0[1]) then
								var_73_2 = arg_78_0[2]
							elseif #arg_78_0 == 3 and pg.TimeMgr.GetInstance():inPeriod(arg_78_0[1], arg_78_0[2]) then
								var_73_2 = arg_78_0[3]
							end
						end)
					end,
					function()
						local var_79_0 = false
						local var_79_1 = ""

						_.each(var_76_1, function(arg_80_0)
							if #arg_80_0 ~= 2 or var_79_0 then
								return
							end

							if pg.NewStoryMgr.GetInstance():IsPlayed(arg_80_0[1]) then
								var_73_2 = arg_80_0[2]

								if var_73_2 ~= "" then
									var_79_1 = var_73_2
								else
									var_73_2 = var_79_1
								end
							else
								var_79_0 = true
							end
						end)
					end,
					function()
						if not arg_73_1 then
							return
						end

						_.each(var_76_1, function(arg_82_0)
							if #arg_82_0 == 2 and arg_82_0[1] == arg_73_1 then
								var_73_2 = arg_82_0[2]

								return
							end
						end)
					end
				})
			end)

			return var_73_2 ~= "" and var_73_2 or var_73_0.bgm
		else
			return var_73_0 and var_73_0.bgm or nil
		end
	else
		return nil
	end
end

function playStory(arg_83_0, arg_83_1)
	pg.NewStoryMgr.GetInstance():Play(arg_83_0, arg_83_1)
end

function errorMessage(arg_84_0)
	local var_84_0 = ERROR_MESSAGE[arg_84_0]

	if var_84_0 == nil then
		var_84_0 = ERROR_MESSAGE[9999] .. ":" .. arg_84_0
	end

	return var_84_0
end

function errorTip(arg_85_0, arg_85_1, ...)
	local var_85_0 = pg.gametip[arg_85_0 .. "_error"]
	local var_85_1

	if var_85_0 then
		var_85_1 = var_85_0.tip
	else
		var_85_1 = pg.gametip.common_error.tip
	end

	local var_85_2 = arg_85_0 .. "_error_" .. arg_85_1

	if pg.gametip[var_85_2] then
		local var_85_3 = i18n(var_85_2, ...)

		return var_85_1 .. var_85_3
	else
		local var_85_4 = "common_error_" .. arg_85_1

		if pg.gametip[var_85_4] then
			local var_85_5 = i18n(var_85_4, ...)

			return var_85_1 .. var_85_5
		else
			local var_85_6 = errorMessage(arg_85_1)

			return var_85_1 .. arg_85_1 .. ":" .. var_85_6
		end
	end
end

function colorNumber(arg_86_0, arg_86_1)
	local var_86_0 = "@COLOR_SCOPE"
	local var_86_1 = {}

	arg_86_0 = string.gsub(arg_86_0, "<color=#%x+>", function(arg_87_0)
		table.insert(var_86_1, arg_87_0)

		return var_86_0
	end)
	arg_86_0 = string.gsub(arg_86_0, "%d+%.?%d*%%*", function(arg_88_0)
		return "<color=" .. arg_86_1 .. ">" .. arg_88_0 .. "</color>"
	end)

	if #var_86_1 > 0 then
		local var_86_2 = 0

		return (string.gsub(arg_86_0, var_86_0, function(arg_89_0)
			var_86_2 = var_86_2 + 1

			return var_86_1[var_86_2]
		end))
	else
		return arg_86_0
	end
end

function getBounds(arg_90_0)
	local var_90_0 = LuaHelper.GetWorldCorners(rtf(arg_90_0))
	local var_90_1 = Bounds.New(var_90_0[0], Vector3.zero)

	var_90_1:Encapsulate(var_90_0[2])

	return var_90_1
end

local function var_0_4(arg_91_0, arg_91_1)
	arg_91_0.localScale = Vector3.one
	arg_91_0.anchorMin = Vector2.zero
	arg_91_0.anchorMax = Vector2.one
	arg_91_0.offsetMin = Vector2(arg_91_1[1], arg_91_1[2])
	arg_91_0.offsetMax = Vector2(-arg_91_1[3], -arg_91_1[4])
end

local var_0_5 = {
	frame4_0 = {
		-8,
		-8.5,
		-8,
		-8
	},
	frame5_0 = {
		-8,
		-8.5,
		-8,
		-8
	},
	frame4_1 = {
		-8,
		-8.5,
		-8,
		-8
	},
	frame_design = {
		-16.5,
		-2.5,
		-3.5,
		-16.5
	},
	frame_skin = {
		-16.5,
		-2.5,
		-3.5,
		-16.5
	},
	frame_npc = {
		-4,
		-4,
		-4,
		-4
	},
	frame_store = {
		-17,
		-3,
		-3,
		-18
	},
	frame_prop = {
		-11,
		-12,
		-14,
		-14
	},
	frame_prop_meta = {
		-11,
		-12,
		-14,
		-14
	},
	frame_battle_ui = {
		-16,
		-3.4,
		-2.6,
		-31
	},
	other = {
		-2.5,
		-4.5,
		-3,
		-4.5
	},
	frame_dorm = {
		-16.5,
		-2.5,
		-3.5,
		-16.5
	}
}
local var_0_6 = {
	["IconColorful(Clone)"] = 1,
	["Item_duang5(Clone)"] = 99,
	specialFrame = 2
}

function setFrame(arg_92_0, arg_92_1, arg_92_2)
	arg_92_1 = tostring(arg_92_1)

	local var_92_0, var_92_1 = unpack((string.split(arg_92_1, "_")))

	if var_92_1 or tonumber(var_92_0) > 5 then
		arg_92_2 = arg_92_2 or "frame" .. arg_92_1
	end

	GetImageSpriteFromAtlasAsync("weaponframes", "frame", arg_92_0)

	local var_92_2 = arg_92_2 and Color.white or Color.NewHex(ItemRarity.Rarity2FrameHexColor(var_92_0 and tonumber(var_92_0) or ItemRarity.Gray))

	setImageColor(arg_92_0, var_92_2)

	local var_92_3 = findTF(arg_92_0, "specialFrame")

	if arg_92_2 then
		if var_92_3 then
			setActive(var_92_3, true)
		else
			var_92_3 = cloneTplTo(arg_92_0, arg_92_0, "specialFrame")

			removeAllChildren(var_92_3)
		end

		var_0_4(var_92_3, var_0_5[arg_92_2] or var_0_5.other)
		GetImageSpriteFromAtlasAsync("weaponframes", arg_92_2, var_92_3)
	elseif var_92_3 then
		setActive(var_92_3, false)
	end
end

local var_0_7 = setmetatable({}, {
	__mode = "k"
})

function setIconColorful(arg_93_0, arg_93_1, arg_93_2, arg_93_3)
	arg_93_3 = arg_93_3 or {
		[ItemRarity.SSR] = {
			name = "IconColorful",
			active = function(arg_94_0, arg_94_1)
				return not arg_94_1.noIconColorful and arg_94_0 == ItemRarity.SSR
			end
		}
	}

	local var_93_0 = findTF(arg_93_0, "icon_bg/frame")

	var_0_7[var_93_0] = var_0_7[var_93_0] or {}

	local var_93_1 = var_0_7[var_93_0]

	for iter_93_0, iter_93_1 in pairs(arg_93_3) do
		local var_93_2 = iter_93_1.name
		local var_93_3 = iter_93_1.active(arg_93_1, arg_93_2)

		var_93_1[var_93_2] = var_93_3 and true or false

		local var_93_4 = var_93_0:Find(var_93_2 .. "(Clone)")

		if var_93_4 then
			setActive(var_93_4, var_93_3)
		elseif var_93_3 then
			LoadAndInstantiateAsync("ui", string.lower(var_93_2), function(arg_95_0)
				if IsNil(arg_93_0) or var_93_0:Find(var_93_2 .. "(Clone)") then
					Object.Destroy(arg_95_0)
				else
					local var_95_0 = var_0_6[arg_95_0.name] or 999
					local var_95_1 = underscore.range(var_93_0.childCount):chain():map(function(arg_96_0)
						return var_93_0:GetChild(arg_96_0 - 1)
					end):map(function(arg_97_0)
						return var_0_6[arg_97_0.name] or 0
					end):value()
					local var_95_2 = 0

					for iter_95_0 = #var_95_1, 1, -1 do
						if var_95_0 > var_95_1[iter_95_0] then
							var_95_2 = iter_95_0

							break
						end
					end

					setParent(arg_95_0, var_93_0)
					tf(arg_95_0):SetSiblingIndex(var_95_2)

					local var_95_3 = var_0_7[var_93_0]

					setActive(arg_95_0, var_95_3 ~= nil and var_95_3[var_93_2] == true)
				end
			end)
		end
	end
end

function setIconStars(arg_98_0, arg_98_1, arg_98_2)
	local var_98_0 = findTF(arg_98_0, "icon_bg/startpl")
	local var_98_1 = findTF(arg_98_0, "icon_bg/stars")

	if var_98_1 and var_98_0 then
		setActive(var_98_1, false)
		setActive(var_98_0, false)
	end

	if not var_98_1 or not arg_98_1 then
		return
	end

	for iter_98_0 = 1, math.max(arg_98_2, var_98_1.childCount) do
		setActive(iter_98_0 > var_98_1.childCount and cloneTplTo(var_98_0, var_98_1) or var_98_1:GetChild(iter_98_0 - 1), iter_98_0 <= arg_98_2)
	end

	setActive(var_98_1, true)
end

local function var_0_8(arg_99_0, arg_99_1)
	local var_99_0 = findTF(arg_99_0, "icon_bg/slv")

	if not IsNil(var_99_0) then
		setActive(var_99_0, arg_99_1 > 0)
		setText(findTF(var_99_0, "Text"), arg_99_1)
	end
end

function setIconName(arg_100_0, arg_100_1, arg_100_2)
	local var_100_0 = findTF(arg_100_0, "name")

	if not IsNil(var_100_0) then
		setText(var_100_0, arg_100_1)
		setTextAlpha(var_100_0, (arg_100_2.hideName or arg_100_2.anonymous) and 0 or 1)
	end
end

function setIconCount(arg_101_0, arg_101_1)
	local var_101_0 = findTF(arg_101_0, "icon_bg/count")

	if not IsNil(var_101_0) then
		setText(var_101_0, arg_101_1 and (type(arg_101_1) ~= "number" or arg_101_1 > 0) and arg_101_1 or "")
	end
end

function updateEquipment(arg_102_0, arg_102_1, arg_102_2)
	arg_102_2 = arg_102_2 or {}

	assert(arg_102_1, "equipmentVo can not be nil.")

	local var_102_0 = EquipmentRarity.Rarity2Print(arg_102_1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_102_0, findTF(arg_102_0, "icon_bg"))
	setFrame(findTF(arg_102_0, "icon_bg/frame"), var_102_0)

	local var_102_1 = findTF(arg_102_0, "icon_bg/icon")

	var_0_4(var_102_1, {
		16,
		16,
		16,
		16
	})
	GetImageSpriteFromAtlasAsync("equips/" .. arg_102_1:getConfig("icon"), "", var_102_1)
	setIconStars(arg_102_0, true, arg_102_1:getConfig("rarity"))
	var_0_8(arg_102_0, arg_102_1:getConfig("level") - 1)
	setIconName(arg_102_0, arg_102_1:getConfig("name"), arg_102_2)
	setIconCount(arg_102_0, arg_102_1.count)
	setIconColorful(arg_102_0, arg_102_1:getConfig("rarity") - 1, arg_102_2)
end

function updateItem(arg_103_0, arg_103_1, arg_103_2)
	arg_103_2 = arg_103_2 or {}

	local var_103_0 = ItemRarity.Rarity2Print(arg_103_1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_103_0, findTF(arg_103_0, "icon_bg"))

	local var_103_1

	if arg_103_1:getConfig("type") == 9 then
		var_103_1 = "frame_design"
	elseif arg_103_1:getConfig("type") == 100 then
		var_103_1 = "frame_dorm"
	elseif arg_103_1.id == 44004 then
		var_103_1 = "frame8_1"
	elseif arg_103_2.frame then
		var_103_1 = arg_103_2.frame
	end

	setFrame(findTF(arg_103_0, "icon_bg/frame"), var_103_0, var_103_1)

	local var_103_2 = findTF(arg_103_0, "icon_bg/icon")
	local var_103_3 = arg_103_1.icon or arg_103_1:getConfig("icon")

	if arg_103_1:getConfig("type") == Item.LOVE_LETTER_TYPE then
		assert(arg_103_1.extra, "without extra data")

		var_103_3 = "SquareIcon/" .. ShipGroup.getDefaultSkin(arg_103_1.extra).painting
	end

	GetImageSpriteFromAtlasAsync(var_103_3, "", var_103_2)
	setIconStars(arg_103_0, false)
	setIconName(arg_103_0, arg_103_1:getName(), arg_103_2)
	setIconColorful(arg_103_0, arg_103_1:getConfig("rarity"), arg_103_2)
end

function updateIslandUnlock(arg_104_0, arg_104_1)
	local var_104_0 = arg_104_1:getConfigTable().cmd_icon

	setIslandRarityFrame(arg_104_0, arg_104_1)
	setActive(findTF(arg_104_0, "icon_bg/count_bg"), false)
	GetImageSpriteFromAtlasAsync("island/" .. var_104_0, "", findTF(arg_104_0, "icon_bg/icon"))
	setIconName(arg_104_0, "", {})
end

function updateIslandInvitation(arg_105_0, arg_105_1)
	local var_105_0 = pg.island_chara_template[arg_105_1.id].invite_item
	local var_105_1 = pg.island_item_data_template[var_105_0].icon

	setIslandRarityFrame(arg_105_0, arg_105_1)
	setActive(findTF(arg_105_0, "icon_bg/count_bg"), arg_105_1.count > 0)
	setText(findTF(arg_105_0, "icon_bg/count_bg/count"), arg_105_1.count)
	GetImageSpriteFromAtlasAsync("island/" .. var_105_1, "", findTF(arg_105_0, "icon_bg/icon"))
	setIconName(arg_105_0, "", {})
end

function updateIslandItem(arg_106_0, arg_106_1)
	local var_106_0 = arg_106_1:getConfigTable().icon
	local var_106_1 = arg_106_1:getConfigTable().name

	setIslandRarityFrame(arg_106_0, arg_106_1)
	setActive(findTF(arg_106_0, "icon_bg/count_bg"), arg_106_1.count > 0)
	setText(findTF(arg_106_0, "icon_bg/count_bg/count"), arg_106_1.count)
	GetImageSpriteFromAtlasAsync("island/" .. var_106_0, "", findTF(arg_106_0, "icon_bg/icon"))
	setIconName(arg_106_0, var_106_1, {})
end

function updateIslandFurniture(arg_107_0, arg_107_1)
	local var_107_0 = arg_107_1:getConfigTable().rarity
	local var_107_1 = arg_107_1:getConfigTable().icon
	local var_107_2 = arg_107_1:getConfigTable().name

	setIslandRarityFrame(arg_107_0, arg_107_1)
	setActive(findTF(arg_107_0, "icon_bg/count_bg"), arg_107_1.count > 0)
	setText(findTF(arg_107_0, "icon_bg/count_bg/count"), arg_107_1.count)
	GetImageSpriteFromAtlasAsync("island/IslandFurnitureIcon/" .. var_107_1, "", findTF(arg_107_0, "icon_bg/icon"))
	setIconName(arg_107_0, var_107_2, {})
end

function updateDefaultIconTpl(arg_108_0, arg_108_1, arg_108_2)
	arg_108_2 = arg_108_2 or {}

	local var_108_0 = arg_108_1:getDropRarity()
	local var_108_1 = ItemRarity.Rarity2Print(var_108_0)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_108_1, arg_108_0:Find("icon_bg"))
	setFrame(arg_108_0:Find("icon_bg/frame"), var_108_1)

	local var_108_2 = arg_108_0:Find("icon_bg/icon")

	for iter_108_0, iter_108_1 in ipairs({
		arg_108_1:getIcon(),
		arg_108_1:getDefaultIcon()
	}) do
		if noEmptyStr(iter_108_1) and checkABExist(iter_108_1) then
			GetImageSpriteFromAtlasAsync(iter_108_1, "", var_108_2)

			break
		end
	end

	setIconStars(arg_108_0, false)
	setIconName(arg_108_0, arg_108_1:getName(), arg_108_2)
	setIconColorful(arg_108_0, var_108_0, arg_108_2)
end

function updateIslandDefaultIconTpl(arg_109_0, arg_109_1, arg_109_2)
	GetImageSpriteFromAtlasAsync(arg_109_1:getIcon(), "", findTF(arg_109_0, "icon_bg/icon"))
	setActive(findTF(arg_109_0, "icon_bg/count_bg"), arg_109_1.count > 0)
	setText(findTF(arg_109_0, "icon_bg/count_bg/count"), arg_109_1.count)
	setIconName(arg_109_0, arg_109_1:getName(), {})
	setIslandRarityFrame(arg_109_0, arg_109_1)
end

function setIslandRarityFrame(arg_110_0, arg_110_1)
	local var_110_0 = arg_110_1:getIslandRarity()
	local var_110_1 = IslandItemRarity.Rarity2FrameName(var_110_0)

	GetImageSpriteFromAtlasAsync("island/islandframe", var_110_1, findTF(arg_110_0, "icon_bg"))

	if not IsNil(findTF(arg_110_0, "icon_bg/frame")) then
		GetImageSpriteFromAtlasAsync("island/islandframe", var_110_1, findTF(arg_110_0, "icon_bg/frame"))
	end
end

function getIslandSeasonPtInfo()
	local var_111_0 = pg.island_set.season_pt_show.key_value_int
	local var_111_1 = pg.island_item_data_template[var_111_0]

	return {
		name = var_111_1.name,
		icon = var_111_1.icon
	}
end

function updateIslandSeasonPt(arg_112_0, arg_112_1)
	local var_112_0 = Drop.New({
		type = DROP_TYPE_ISLAND_ITEM,
		id = pg.island_set.season_pt_show.key_value_int,
		count = arg_112_1.count
	})

	updateIslandItem(arg_112_0, var_112_0)
end

function updateIslandCardDiy(arg_113_0, arg_113_1)
	GetImageSpriteFromAtlasAsync(arg_113_1:getIcon(), "", findTF(arg_113_0, "icon_bg/icon"))
	setActive(findTF(arg_113_0, "icon_bg/count_bg"), arg_113_1.count > 0)
	setText(findTF(arg_113_0, "icon_bg/count_bg/count"), arg_113_1.count)
	setIconName(arg_113_0, arg_113_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_113_0, arg_113_1)
end

function updateIslandSpeedupTicket(arg_114_0, arg_114_1)
	local var_114_0 = arg_114_1:getConfigTable().icon

	GetImageSpriteFromAtlasAsync("island/" .. var_114_0, "", findTF(arg_114_0, "icon_bg/icon"))
	setActive(findTF(arg_114_0, "icon_bg/count_bg"), arg_114_1.count > 0)
	setText(findTF(arg_114_0, "icon_bg/count_bg/count"), arg_114_1.count)
	setIconName(arg_114_0, arg_114_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_114_0, arg_114_1)
end

function updateIslandSkin(arg_115_0, arg_115_1)
	local var_115_0 = arg_115_1:getConfigTable().icon

	GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. var_115_0, "", findTF(arg_115_0, "icon_bg/icon"))
	setActive(findTF(arg_115_0, "icon_bg/count_bg"), arg_115_1.count > 0)
	setText(findTF(arg_115_0, "icon_bg/count_bg/count"), arg_115_1.count)
	setIconName(arg_115_0, arg_115_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_115_0, arg_115_1)
end

function updateIslandDress(arg_116_0, arg_116_1)
	local var_116_0 = arg_116_1:getConfigTable().icon

	GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. var_116_0, "", findTF(arg_116_0, "icon_bg/icon"))
	setActive(findTF(arg_116_0, "icon_bg/count_bg"), arg_116_1.count > 0)
	setText(findTF(arg_116_0, "icon_bg/count_bg/count"), arg_116_1.count)
	setIconName(arg_116_0, arg_116_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_116_0, arg_116_1)
end

function updateIslandWatherCollect(arg_117_0, arg_117_1)
	local var_117_0 = arg_117_1:getConfigTable().icon
	local var_117_1 = arg_117_1:getConfigTable().name

	setText(findTF(arg_117_0, "icon_bg/count"), arg_117_1.count)
	GetImageSpriteFromAtlasAsync("island/" .. var_117_0, "", findTF(arg_117_0, "icon_bg/icon"))
	setIconName(arg_117_0, var_117_1, {})
	setIslandRarityFrame(arg_117_0, arg_117_1)
end

function updateWorldItem(arg_118_0, arg_118_1, arg_118_2)
	arg_118_2 = arg_118_2 or {}

	local var_118_0 = ItemRarity.Rarity2Print(arg_118_1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_118_0, findTF(arg_118_0, "icon_bg"))
	setFrame(findTF(arg_118_0, "icon_bg/frame"), var_118_0)

	local var_118_1 = findTF(arg_118_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(arg_118_1.icon or arg_118_1:getConfig("icon"), "", var_118_1)
	setIconStars(arg_118_0, false)
	setIconName(arg_118_0, arg_118_1:getConfig("name"), arg_118_2)

	if arg_118_1.id == 101 then
		originalPrint(" >>>>>>>>>> setting 101")
	end

	setIconColorful(arg_118_0, arg_118_1:getConfig("rarity"), arg_118_2)
end

function updateWorldCollection(arg_119_0, arg_119_1, arg_119_2)
	arg_119_2 = arg_119_2 or {}

	assert(arg_119_1:getConfigTable(), "world_collection_file_template 和 world_collection_record_template 表中找不到配置: " .. arg_119_1.id)

	local var_119_0 = arg_119_1:getDropRarity()
	local var_119_1 = ItemRarity.Rarity2Print(var_119_0)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_119_1, findTF(arg_119_0, "icon_bg"))
	setFrame(findTF(arg_119_0, "icon_bg/frame"), var_119_1)

	local var_119_2 = findTF(arg_119_0, "icon_bg/icon")
	local var_119_3 = WorldCollectionProxy.GetCollectionType(arg_119_1.id) == WorldCollectionProxy.WorldCollectionType.FILE and "shoucangguangdie" or "shoucangjiaojuan"

	GetImageSpriteFromAtlasAsync("props/" .. var_119_3, "", var_119_2)
	setIconStars(arg_119_0, false)
	setIconName(arg_119_0, arg_119_1:getName(), arg_119_2)
	setIconColorful(arg_119_0, var_119_0, arg_119_2)
end

function updateWorldBuff(arg_120_0, arg_120_1, arg_120_2)
	arg_120_2 = arg_120_2 or {}

	local var_120_0 = pg.world_SLGbuff_data[arg_120_1]

	assert(var_120_0, "找不到大世界buff配置: " .. arg_120_1)

	local var_120_1 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_120_1, findTF(arg_120_0, "icon_bg"))
	setFrame(findTF(arg_120_0, "icon_bg/frame"), var_120_1)

	local var_120_2 = findTF(arg_120_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("world/buff/" .. var_120_0.icon, "", var_120_2)

	local var_120_3 = arg_120_0:Find("icon_bg/stars")

	if not IsNil(var_120_3) then
		setActive(var_120_3, false)
	end

	local var_120_4 = findTF(arg_120_0, "name")

	if not IsNil(var_120_4) then
		setText(var_120_4, var_120_0.name)
	end

	local var_120_5 = findTF(arg_120_0, "icon_bg/count")

	if not IsNil(var_120_5) then
		SetActive(var_120_5, false)
	end
end

function updateShip(arg_121_0, arg_121_1, arg_121_2)
	arg_121_2 = arg_121_2 or {}

	local var_121_0 = arg_121_1:rarity2bgPrint()
	local var_121_1 = arg_121_1:getPainting()

	if arg_121_2.anonymous then
		var_121_0 = "1"
		var_121_1 = "unknown"
	end

	if arg_121_2.unknown_small then
		var_121_1 = "unknown_small"
	end

	local var_121_2 = findTF(arg_121_0, "icon_bg/new")

	if var_121_2 then
		if arg_121_2.isSkin then
			setActive(var_121_2, not arg_121_2.isTimeLimit and arg_121_2.isNew)
		else
			setActive(var_121_2, arg_121_1.virgin)
		end
	end

	local var_121_3 = findTF(arg_121_0, "icon_bg/timelimit")

	if var_121_3 then
		setActive(var_121_3, arg_121_2.isTimeLimit)
	end

	local var_121_4 = findTF(arg_121_0, "icon_bg")

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. (arg_121_2.isSkin and "_skin" or var_121_0), var_121_4)

	local var_121_5 = findTF(arg_121_0, "icon_bg/frame")
	local var_121_6

	if arg_121_1.isNpc then
		var_121_6 = "frame_npc"
	elseif arg_121_1:ShowPropose() then
		var_121_6 = "frame_prop"

		if arg_121_1:isMetaShip() then
			var_121_6 = var_121_6 .. "_meta"
		end
	elseif arg_121_2.isSkin then
		var_121_6 = "frame_skin"
	end

	setFrame(var_121_5, var_121_0, var_121_6)

	if arg_121_2.gray then
		setGray(var_121_4, true, true)
	end

	local var_121_7 = findTF(arg_121_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync((arg_121_2.Q and "QIcon/" or "SquareIcon/") .. var_121_1, "", var_121_7)

	local var_121_8 = findTF(arg_121_0, "icon_bg/lv")

	if var_121_8 then
		setActive(var_121_8, not arg_121_1.isNpc)

		if not arg_121_1.isNpc then
			local var_121_9 = findTF(var_121_8, "Text")

			if var_121_9 and arg_121_1.level then
				setText(var_121_9, arg_121_1.level)
			end
		end
	end

	local var_121_10 = findTF(arg_121_0, "ship_type")

	if var_121_10 then
		setActive(var_121_10, true)
		setImageSprite(var_121_10, GetSpriteFromAtlas("shiptype", shipType2print(arg_121_1:getShipType())))
	end

	local var_121_11 = var_121_4:Find("npc")

	if not IsNil(var_121_11) then
		if var_121_2 and go(var_121_2).activeSelf then
			setActive(var_121_11, false)
		else
			setActive(var_121_11, arg_121_1:isActivityNpc())
		end
	end

	local var_121_12 = arg_121_0:Find("group_locked")

	if var_121_12 then
		setActive(var_121_12, not arg_121_2.isSkin and not getProxy(CollectionProxy):getShipGroup(arg_121_1.groupId))
	end

	setIconStars(arg_121_0, arg_121_2.initStar, arg_121_1:getStar())
	setIconName(arg_121_0, arg_121_2.isSkin and arg_121_1:GetSkinConfig().name or arg_121_1:getName(), arg_121_2)
	setIconColorful(arg_121_0, arg_121_2.isSkin and ItemRarity.Gold or arg_121_1:getRarity() - 1, arg_121_2)
end

function updateCommander(arg_122_0, arg_122_1, arg_122_2)
	arg_122_2 = arg_122_2 or {}

	local var_122_0 = arg_122_1:getDropRarity()
	local var_122_1 = ItemRarity.Rarity2Print(var_122_0)
	local var_122_2 = arg_122_1:getConfig("painting")

	if arg_122_2.anonymous then
		var_122_1 = 1
		var_122_2 = "unknown"
	end

	local var_122_3 = findTF(arg_122_0, "icon_bg")

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_122_1, var_122_3)

	local var_122_4 = findTF(arg_122_0, "icon_bg/frame")

	setFrame(var_122_4, var_122_1)

	if arg_122_2.gray then
		setGray(var_122_3, true, true)
	end

	local var_122_5 = findTF(arg_122_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("CommanderIcon/" .. var_122_2, "", var_122_5)
	setIconStars(arg_122_0, arg_122_2.initStar, 0)
	setIconName(arg_122_0, arg_122_1:getName(), arg_122_2)
end

function updateStrategy(arg_123_0, arg_123_1, arg_123_2)
	arg_123_2 = arg_123_2 or {}

	local var_123_0 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_123_0, findTF(arg_123_0, "icon_bg"))
	setFrame(findTF(arg_123_0, "icon_bg/frame"), var_123_0)

	local var_123_1 = findTF(arg_123_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync((arg_123_1.isWorldBuff and "world/buff/" or "strategyicon/") .. arg_123_1:getIcon(), "", var_123_1)
	setIconStars(arg_123_0, false)
	setIconName(arg_123_0, arg_123_1:getName(), arg_123_2)
	setIconColorful(arg_123_0, ItemRarity.Gray, arg_123_2)
end

function updateFurniture(arg_124_0, arg_124_1, arg_124_2)
	arg_124_2 = arg_124_2 or {}

	local var_124_0 = arg_124_1:getDropRarity()
	local var_124_1 = ItemRarity.Rarity2Print(var_124_0)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_124_1, findTF(arg_124_0, "icon_bg"))
	setFrame(findTF(arg_124_0, "icon_bg/frame"), var_124_1)

	local var_124_2 = findTF(arg_124_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("furnitureicon/" .. arg_124_1:getIcon(), "", var_124_2)
	setIconStars(arg_124_0, false)
	setIconName(arg_124_0, arg_124_1:getName(), arg_124_2)
	setIconColorful(arg_124_0, var_124_0, arg_124_2)
end

function updateSpWeapon(arg_125_0, arg_125_1, arg_125_2)
	arg_125_2 = arg_125_2 or {}

	assert(arg_125_1, "spWeaponVO can not be nil.")
	assert(isa(arg_125_1, SpWeapon), "spWeaponVO is not Equipment.")

	local var_125_0 = ItemRarity.Rarity2Print(arg_125_1:GetRarity())

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_125_0, findTF(arg_125_0, "icon_bg"))
	setFrame(findTF(arg_125_0, "icon_bg/frame"), var_125_0)

	local var_125_1 = findTF(arg_125_0, "icon_bg/icon")

	var_0_4(var_125_1, {
		16,
		16,
		16,
		16
	})
	GetImageSpriteFromAtlasAsync(arg_125_1:GetIconPath(), "", var_125_1)
	setIconStars(arg_125_0, true, arg_125_1:GetRarity())
	var_0_8(arg_125_0, arg_125_1:GetLevel() - 1)
	setIconName(arg_125_0, arg_125_1:GetName(), arg_125_2)
	setIconCount(arg_125_0, arg_125_1.count)
	setIconColorful(arg_125_0, arg_125_1:GetRarity(), arg_125_2)
end

function UpdateSpWeaponSlot(arg_126_0, arg_126_1, arg_126_2)
	local var_126_0 = ItemRarity.Rarity2Print(arg_126_1:GetRarity())

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_126_0, findTF(arg_126_0, "Icon/Mask/icon_bg"))

	local var_126_1 = findTF(arg_126_0, "Icon/Mask/icon_bg/icon")

	arg_126_2 = arg_126_2 or {
		16,
		16,
		16,
		16
	}

	var_0_4(var_126_1, arg_126_2)
	GetImageSpriteFromAtlasAsync(arg_126_1:GetIconPath(), "", var_126_1)

	local var_126_2 = arg_126_1:GetLevel() - 1
	local var_126_3 = findTF(arg_126_0, "Icon/LV")

	setActive(var_126_3, var_126_2 > 0)
	setText(findTF(var_126_3, "Text"), var_126_2)
end

function updateDorm3dIcon(arg_127_0, arg_127_1)
	local var_127_0 = arg_127_1:getDropRarityDorm()

	GetImageSpriteFromAtlasAsync("weaponframes", "dorm3d_" .. ItemRarity.Rarity2Print(var_127_0), arg_127_0)

	local var_127_1 = arg_127_0:Find("icon")

	GetImageSpriteFromAtlasAsync(arg_127_1:getIcon(), "", var_127_1)
	setText(arg_127_0:Find("count/Text"), "x" .. arg_127_1.count)
	setText(arg_127_0:Find("name/Text"), arg_127_1:getName())
end

function setLoveLetterMedal(arg_128_0, arg_128_1, arg_128_2)
	local var_128_0

	seriesAsync({
		function(arg_129_0)
			GetPrefabFromAtlasAsync(arg_128_1:GetPrefabName(), arg_128_0, function(arg_130_0)
				var_128_0 = arg_130_0.transform

				eachChild(arg_128_0, function(arg_131_0, arg_131_1)
					if arg_131_0.name ~= arg_130_0.name then
						returnLoveLetterMedal(arg_131_0)
					end
				end)
				arg_129_0()
			end)
		end
	}, function()
		local var_132_0 = arg_128_1:GetPainting()

		GetImageSpriteFromAtlasAsync("SquareIcon/" .. var_132_0, "", var_128_0:Find("mask/icon"))
		setText(var_128_0:Find("front/mark/Text"), arg_128_1:GetDisplayLevelMark())
		setActive(var_128_0:Find("pick_up"), arg_128_2 and arg_128_2.showPickUp)
		setActive(var_128_0:Find("front/mark"), true)

		if arg_128_2 and arg_128_2.hideMark then
			setActive(var_128_0:Find("front/mark"), false)
		end
	end)
end

function returnLoveLetterMedal(arg_133_0)
	if IsNil(arg_133_0) then
		return
	end

	local var_133_0 = string.gsub(arg_133_0.name, "%(Clone%)", "")

	pg.PoolMgr.GetInstance():ReturnPrefab("lovelettermedal/" .. string.lower(var_133_0), "", arg_133_0.gameObject)
end

local var_0_9

function findCullAndClipWorldRect(arg_134_0)
	if #arg_134_0 == 0 then
		return false
	end

	local var_134_0 = arg_134_0[1].canvasRect

	for iter_134_0 = 1, #arg_134_0 do
		var_134_0 = rectIntersect(var_134_0, arg_134_0[iter_134_0].canvasRect)
	end

	if var_134_0.width <= 0 or var_134_0.height <= 0 then
		return false
	end

	var_0_9 = var_0_9 or GameObject.Find("UICamera/Canvas").transform

	local var_134_1 = var_0_9:TransformPoint(Vector3(var_134_0.x, var_134_0.y, 0))
	local var_134_2 = var_0_9:TransformPoint(Vector3(var_134_0.x + var_134_0.width, var_134_0.y + var_134_0.height, 0))

	return true, Vector4(var_134_1.x, var_134_1.y, var_134_2.x, var_134_2.y)
end

function rectIntersect(arg_135_0, arg_135_1)
	local var_135_0 = math.max(arg_135_0.x, arg_135_1.x)
	local var_135_1 = math.min(arg_135_0.x + arg_135_0.width, arg_135_1.x + arg_135_1.width)
	local var_135_2 = math.max(arg_135_0.y, arg_135_1.y)
	local var_135_3 = math.min(arg_135_0.y + arg_135_0.height, arg_135_1.y + arg_135_1.height)

	if var_135_0 <= var_135_1 and var_135_2 <= var_135_3 then
		return var_0_0.Rect.New(var_135_0, var_135_2, var_135_1 - var_135_0, var_135_3 - var_135_2)
	end

	return var_0_0.Rect.New(0, 0, 0, 0)
end

function getDropInfo(arg_136_0)
	local var_136_0 = {}

	for iter_136_0, iter_136_1 in ipairs(arg_136_0) do
		local var_136_1 = Drop.Create(iter_136_1)

		var_136_1.count = var_136_1.count or 1

		if var_136_1.type == DROP_TYPE_EMOJI then
			table.insert(var_136_0, var_136_1:getName())
		else
			table.insert(var_136_0, var_136_1:getName() .. "x" .. var_136_1.count)
		end
	end

	return table.concat(var_136_0, "、")
end

function updateDrop(arg_137_0, arg_137_1, arg_137_2)
	Drop.Change(arg_137_1)

	arg_137_2 = arg_137_2 or {}

	local var_137_0 = {
		{
			"icon_bg/slv"
		},
		{
			"icon_bg/frame/specialFrame"
		},
		{
			"ship_type",
			DROP_TYPE_SHIP
		},
		{
			"icon_bg/new",
			DROP_TYPE_SHIP
		},
		{
			"icon_bg/npc",
			DROP_TYPE_SHIP
		},
		{
			"group_locked",
			DROP_TYPE_SHIP
		}
	}
	local var_137_1

	for iter_137_0, iter_137_1 in ipairs(var_137_0) do
		local var_137_2 = arg_137_0:Find(iter_137_1[1])

		if arg_137_1.type ~= iter_137_1[2] and not IsNil(var_137_2) then
			setActive(var_137_2, false)
		end
	end

	if not IsNil(arg_137_0:Find("icon_bg/frame")) then
		arg_137_0:Find("icon_bg/frame"):GetComponent(typeof(Image)).enabled = true

		setIconColorful(arg_137_0, arg_137_1:getDropRarity(), arg_137_2, {
			[ItemRarity.Gold] = {
				name = "Item_duang5",
				active = function(arg_138_0, arg_138_1)
					return arg_138_1.fromAwardLayer and arg_138_0 >= ItemRarity.Gold
				end
			}
		})
		var_0_4(findTF(arg_137_0, "icon_bg/icon"), {
			2,
			2,
			2,
			2
		})
	end

	arg_137_1:UpdateDropTpl(arg_137_0, arg_137_2)
	setIconCount(arg_137_0, arg_137_2.count or arg_137_1:getCount())
end

function updateCustomDrop(arg_139_0, arg_139_1, arg_139_2)
	Drop.Change(arg_139_1)

	arg_139_2 = arg_139_2 or {}

	arg_139_1:UpdateCustomDropTpl(arg_139_0, arg_139_2)
end

function updateBuff(arg_140_0, arg_140_1, arg_140_2)
	arg_140_2 = arg_140_2 or {}

	local var_140_0 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_140_0, findTF(arg_140_0, "icon_bg"))

	local var_140_1 = pg.benefit_buff_template[arg_140_1]

	setFrame(findTF(arg_140_0, "icon_bg/frame"), var_140_0)
	setText(findTF(arg_140_0, "icon_bg/count"), 1)

	local var_140_2 = findTF(arg_140_0, "icon_bg/icon")
	local var_140_3 = var_140_1.icon

	GetImageSpriteFromAtlasAsync(var_140_3, "", var_140_2)
	setIconStars(arg_140_0, false)
	setIconName(arg_140_0, var_140_1.name, arg_140_2)
	setIconColorful(arg_140_0, ItemRarity.Gold, arg_140_2)
end

function updateAttire(arg_141_0, arg_141_1, arg_141_2, arg_141_3)
	local var_141_0 = 4

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_141_0, findTF(arg_141_0, "icon_bg"))
	setFrame(findTF(arg_141_0, "icon_bg/frame"), var_141_0)

	local var_141_1 = findTF(arg_141_0, "icon_bg/icon")
	local var_141_2

	if arg_141_1 == AttireConst.TYPE_CHAT_FRAME then
		var_141_2 = "ChatFrame4Display/" .. arg_141_2.id
	elseif arg_141_1 == AttireConst.TYPE_ICON_FRAME then
		var_141_2 = "IconFrame4Display/" .. arg_141_2.id
	end

	GetImageSpriteFromAtlasAsync(var_141_2, "", var_141_1)
	setIconName(arg_141_0, arg_141_2.name, arg_141_3)
	setIconStars(arg_141_0, false)
end

function updateAttireCombatUI(arg_142_0, arg_142_1, arg_142_2, arg_142_3)
	local var_142_0 = arg_142_2.rare

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_142_0, findTF(arg_142_0, "icon_bg"))
	setFrame(findTF(arg_142_0, "icon_bg/frame"), var_142_0, "frame_battle_ui")

	local var_142_1 = findTF(arg_142_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("Props/" .. arg_142_2.display_icon, "", var_142_1)
	setIconName(arg_142_0, arg_142_2.name, arg_142_3)
end

function updateActivityMedal(arg_143_0, arg_143_1, arg_143_2)
	local var_143_0 = ItemRarity.Rarity2Print(arg_143_1.rarity)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_143_0, findTF(arg_143_0, "icon_bg"))
	setFrame(findTF(arg_143_0, "icon_bg/frame"), var_143_0)

	local var_143_1 = findTF(arg_143_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(arg_143_1.icon, "", var_143_1)
	setIconName(arg_143_0, arg_143_1.name, arg_143_2)
end

function updateCover(arg_144_0, arg_144_1, arg_144_2)
	local var_144_0 = arg_144_1:getDropRarity()

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_144_0, findTF(arg_144_0, "icon_bg"))
	setFrame(findTF(arg_144_0, "icon_bg/frame"), var_144_0)

	local var_144_1 = findTF(arg_144_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(arg_144_1:getIcon(), "", var_144_1)
	setIconName(arg_144_0, arg_144_1:getName(), arg_144_2)
	setIconStars(arg_144_0, false)
end

function updateGallery(arg_145_0, arg_145_1, arg_145_2)
	local var_145_0 = arg_145_1:getDropRarity()

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_145_0, findTF(arg_145_0, "icon_bg"))
	setFrame(findTF(arg_145_0, "icon_bg/frame"), var_145_0)

	local var_145_1 = findTF(arg_145_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(GalleryConst.DROP_ICON_PATH, "", var_145_1)
	setIconName(arg_145_0, arg_145_1:getName(), arg_145_2)
	setIconStars(arg_145_0, false)
end

function updateEmoji(arg_146_0, arg_146_1, arg_146_2)
	local var_146_0 = findTF(arg_146_0, "icon_bg/icon")
	local var_146_1 = "icon_emoji"

	GetImageSpriteFromAtlasAsync("Props/" .. var_146_1, "", var_146_0)

	local var_146_2 = 4

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_146_2, findTF(arg_146_0, "icon_bg"))
	setFrame(findTF(arg_146_0, "icon_bg/frame"), var_146_2)
	setIconName(arg_146_0, arg_146_1.name, arg_146_2)
end

function updateEquipmentSkin(arg_147_0, arg_147_1, arg_147_2)
	arg_147_2 = arg_147_2 or {}

	local var_147_0 = EquipmentRarity.Rarity2Print(arg_147_1.rarity)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_147_0, findTF(arg_147_0, "icon_bg"))
	setFrame(findTF(arg_147_0, "icon_bg/frame"), var_147_0, "frame_skin")

	local var_147_1 = findTF(arg_147_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("equips/" .. arg_147_1.icon, "", var_147_1)
	setIconStars(arg_147_0, false)
	setIconName(arg_147_0, arg_147_1.name, arg_147_2)
	setIconCount(arg_147_0, arg_147_1.count)
	setIconColorful(arg_147_0, arg_147_1.rarity - 1, arg_147_2)
end

function NoPosMsgBox(arg_148_0, arg_148_1, arg_148_2, arg_148_3)
	local var_148_0
	local var_148_1 = {}

	if arg_148_1 then
		table.insert(var_148_1, {
			text = "text_noPos_clear",
			atuoClose = true,
			onCallback = arg_148_1
		})
	end

	if arg_148_2 then
		table.insert(var_148_1, {
			text = "text_noPos_buy",
			atuoClose = true,
			onCallback = arg_148_2
		})
	end

	if arg_148_3 then
		table.insert(var_148_1, {
			text = "text_noPos_intensify",
			atuoClose = true,
			onCallback = arg_148_3
		})
	end

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		hideYes = true,
		hideNo = true,
		content = arg_148_0,
		custom = var_148_1
	})
end

function openDestroyEquip()
	if pg.m02:hasMediator(EquipmentMediator.__cname) then
		local var_149_0 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(EquipmentMediator)

		if var_149_0 and var_149_0.data.shipId then
			pg.m02:sendNotification(GAME.REMOVE_LAYERS, {
				context = var_149_0
			})
		else
			pg.m02:sendNotification(EquipmentMediator.BATCHDESTROY_MODE)

			return
		end
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EQUIPSCENE, {
		warp = StoreHouseConst.WARP_TO_WEAPON,
		mode = StoreHouseConst.DESTROY
	})
end

function OpenSpWeaponPage()
	if pg.m02:hasMediator(EquipmentMediator.__cname) then
		local var_150_0 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(EquipmentMediator)

		if var_150_0 and var_150_0.data.shipId then
			pg.m02:sendNotification(GAME.REMOVE_LAYERS, {
				context = var_150_0
			})
		else
			pg.m02:sendNotification(EquipmentMediator.SWITCH_TO_SPWEAPON_PAGE)

			return
		end
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EQUIPSCENE, {
		warp = StoreHouseConst.WARP_TO_WEAPON,
		mode = StoreHouseConst.SPWEAPON
	})
end

function openDockyardClear()
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
		blockLock = true,
		mode = DockyardScene.MODE_DESTROY,
		leftTopInfo = i18n("word_destroy"),
		selectedMax = getGameset("ship_select_limit")[1],
		onShip = ShipStatus.canDestroyShip,
		ignoredIds = pg.ShipFlagMgr.GetInstance():FilterShips({
			isActivityNpc = true
		})
	})
end

function openDockyardIntensify()
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.DOCKYARD, {
		mode = DockyardScene.MODE_OVERVIEW,
		onClick = function(arg_153_0, arg_153_1)
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
				page = 3,
				shipId = arg_153_0.id,
				shipVOs = arg_153_1
			})
		end
	})
end

function GoShoppingMsgBox(arg_154_0, arg_154_1, arg_154_2)
	if arg_154_2 then
		local var_154_0 = ""

		for iter_154_0, iter_154_1 in ipairs(arg_154_2) do
			local var_154_1 = Item.getConfigData(iter_154_1[1])

			var_154_0 = var_154_0 .. i18n(iter_154_1[1] == 59001 and "text_noRes_info_tip" or "text_noRes_info_tip2", var_154_1.name, iter_154_1[2])

			if iter_154_0 < #arg_154_2 then
				var_154_0 = var_154_0 .. i18n("text_noRes_info_tip_link")
			end
		end

		if var_154_0 ~= "" then
			arg_154_0 = arg_154_0 .. "\n" .. i18n("text_noRes_tip", var_154_0)
		end
	end

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = arg_154_0,
		onYes = function()
			gotoChargeScene(arg_154_1, arg_154_2)
		end
	})
end

function shoppingBatch(arg_156_0, arg_156_1, arg_156_2, arg_156_3, arg_156_4)
	local var_156_0 = ShopConst.GetShopConfig(arg_156_0)

	assert(var_156_0, "shop_template中找不到商品id：" .. arg_156_0)

	local var_156_1 = getProxy(PlayerProxy):getData()[id2res(var_156_0.resource_type)]
	local var_156_2 = arg_156_1.price or var_156_0.resource_num
	local var_156_3 = math.floor(var_156_1 / var_156_2)

	var_156_3 = var_156_3 <= 0 and 1 or var_156_3
	var_156_3 = arg_156_2 ~= nil and arg_156_2 < var_156_3 and arg_156_2 or var_156_3

	local var_156_4 = true
	local var_156_5 = 1

	if var_156_0 ~= nil and arg_156_1.id then
		print(var_156_3 * var_156_0.num, "--", var_156_3)
		assert(Item.getConfigData(arg_156_1.id), "item config should be existence")

		local var_156_6 = Item.New({
			id = arg_156_1.id
		}):getConfig("name")

		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			needCounter = true,
			type = MSGBOX_TYPE_SINGLE_ITEM,
			drop = {
				type = DROP_TYPE_ITEM,
				id = arg_156_1.id
			},
			addNum = var_156_0.num,
			maxNum = var_156_3 * var_156_0.num,
			defaultNum = var_156_0.num,
			numUpdate = function(arg_157_0, arg_157_1)
				var_156_5 = math.floor(arg_157_1 / var_156_0.num)

				local var_157_0 = var_156_5 * var_156_2

				if var_157_0 > var_156_1 then
					setText(arg_157_0, i18n(arg_156_3, var_157_0, arg_157_1, COLOR_RED, var_156_6))

					var_156_4 = false
				else
					setText(arg_157_0, i18n(arg_156_3, var_157_0, arg_157_1, COLOR_GREEN, var_156_6))

					var_156_4 = true
				end
			end,
			onYes = function()
				if var_156_4 then
					pg.m02:sendNotification(GAME.SHOPPING, {
						id = arg_156_0,
						count = var_156_5
					})
				elseif arg_156_4 then
					pg.TipsMgr.GetInstance():ShowTips(i18n(arg_156_4))
					pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_OR_SKIN_FAILD)
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("main_playerInfoLayer_error_changeNameNoGem"))
				end
			end
		})
	end
end

function shoppingBatchNewStyle(arg_159_0, arg_159_1, arg_159_2, arg_159_3, arg_159_4)
	local var_159_0 = ShopConst.GetShopConfig(arg_159_0)

	assert(var_159_0, "shop_template中找不到商品id：" .. arg_159_0)

	local var_159_1 = getProxy(PlayerProxy):getData()[id2res(var_159_0.resource_type)]
	local var_159_2 = arg_159_1.price or var_159_0.resource_num
	local var_159_3 = math.floor(var_159_1 / var_159_2)

	var_159_3 = var_159_3 <= 0 and 1 or var_159_3
	var_159_3 = arg_159_2 ~= nil and arg_159_2 < var_159_3 and arg_159_2 or var_159_3

	local var_159_4 = true
	local var_159_5 = 1

	if var_159_0 ~= nil and arg_159_1.id then
		print(var_159_3 * var_159_0.num, "--", var_159_3)
		assert(Item.getConfigData(arg_159_1.id), "item config should be existence")

		local var_159_6 = Item.New({
			id = arg_159_1.id
		}):getConfig("name")

		pg.NewStyleMsgboxMgr.GetInstance():Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_SHOPPING, {
			drop = Drop.New({
				count = 1,
				type = DROP_TYPE_ITEM,
				id = arg_159_1.id
			}),
			price = var_159_2,
			addNum = var_159_0.num,
			maxNum = var_159_3 * var_159_0.num,
			defaultNum = var_159_0.num,
			numUpdate = function(arg_160_0, arg_160_1)
				var_159_5 = math.floor(arg_160_1 / var_159_0.num)

				local var_160_0 = var_159_5 * var_159_2

				if var_160_0 > var_159_1 then
					setTextInNewStyleBox(arg_160_0, i18n(arg_159_3, var_160_0, arg_160_1, COLOR_RED, var_159_6))

					var_159_4 = false
				else
					setTextInNewStyleBox(arg_160_0, i18n(arg_159_3, var_160_0, arg_160_1, "#238C40FF", var_159_6))

					var_159_4 = true
				end
			end,
			btnList = {
				{
					type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.shopping,
					name = i18n("word_buy"),
					func = function()
						if var_159_4 then
							pg.m02:sendNotification(GAME.SHOPPING, {
								id = arg_159_0,
								count = var_159_5
							})
						elseif arg_159_4 then
							pg.TipsMgr.GetInstance():ShowTips(i18n(arg_159_4))
						else
							pg.TipsMgr.GetInstance():ShowTips(i18n("main_playerInfoLayer_error_changeNameNoGem"))
						end
					end,
					sound = SFX_CONFIRM
				}
			}
		})
	end
end

function gotoChargeScene(arg_162_0, arg_162_1)
	local var_162_0 = getProxy(ContextProxy)
	local var_162_1 = getProxy(ContextProxy):getCurrentContext()

	if instanceof(var_162_1.mediator, NewShopMainMediator) then
		var_162_1.mediator:getViewComponent():switchSubViewByTogger(arg_162_0)
	else
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
			wrap = arg_162_0 or ChargeScene.TYPE_ITEM,
			noRes = arg_162_1
		})
	end

	pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_OR_SKIN_FAILD)
end

function clearDrop(arg_163_0)
	local var_163_0 = findTF(arg_163_0, "icon_bg")
	local var_163_1 = findTF(arg_163_0, "icon_bg/frame")
	local var_163_2 = findTF(arg_163_0, "icon_bg/icon")
	local var_163_3 = findTF(arg_163_0, "icon_bg/icon/icon")

	clearImageSprite(var_163_0)
	clearImageSprite(var_163_1)
	clearImageSprite(var_163_2)

	if var_163_3 then
		clearImageSprite(var_163_3)
	end
end

local var_0_10 = {
	red = Color.New(1, 0.25, 0.25),
	blue = Color.New(0.11, 0.55, 0.64),
	yellow = Color.New(0.92, 0.52, 0)
}

function updateSkill(arg_164_0, arg_164_1, arg_164_2, arg_164_3)
	local var_164_0 = findTF(arg_164_0, "skill")
	local var_164_1 = findTF(arg_164_0, "lock")
	local var_164_2 = findTF(arg_164_0, "unknown")

	if arg_164_1 then
		setActive(var_164_0, true)
		setActive(var_164_2, false)
		setActive(var_164_1, not arg_164_2)
		LoadImageSpriteAsync("skillicon/" .. arg_164_1.icon, findTF(var_164_0, "icon"))

		local var_164_3 = arg_164_1.color or "blue"

		setText(findTF(var_164_0, "name"), shortenString(getSkillName(arg_164_1.id), arg_164_3 or 8))

		local var_164_4 = findTF(var_164_0, "level")

		setText(var_164_4, "LEVEL: " .. (arg_164_2 and arg_164_2.level or "??"))
		setTextColor(var_164_4, var_0_10[var_164_3])
	else
		setActive(var_164_0, false)
		setActive(var_164_2, true)
		setActive(var_164_1, false)
	end
end

local var_0_11 = true

function onBackButton(arg_165_0, arg_165_1, arg_165_2, arg_165_3)
	local var_165_0 = GetOrAddComponent(arg_165_1, "UILongPressTrigger")

	assert(arg_165_2, "callback should exist")

	var_165_0.longPressThreshold = defaultValue(arg_165_3, 1)

	local function var_165_1(arg_166_0)
		return function()
			if var_0_11 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(SOUND_BACK)
			end

			local var_167_0, var_167_1 = arg_165_2()

			if var_167_0 then
				arg_166_0(var_167_1)
			end
		end
	end

	local var_165_2 = var_165_0.onReleased

	pg.DelegateInfo.Add(arg_165_0, var_165_2)
	var_165_2:RemoveAllListeners()
	var_165_2:AddListener(var_165_1(function(arg_168_0)
		arg_168_0:emit(BaseUI.ON_BACK)
	end))

	local var_165_3 = var_165_0.onLongPressed

	pg.DelegateInfo.Add(arg_165_0, var_165_3)
	var_165_3:RemoveAllListeners()
	var_165_3:AddListener(var_165_1(function(arg_169_0)
		arg_169_0:emit(BaseUI.ON_HOME)
	end))
end

function GetZeroTime()
	return pg.TimeMgr.GetInstance():GetNextTime(0, 0, 0)
end

function GetHalfHour()
	return pg.TimeMgr.GetInstance():GetNextTime(0, 0, 0, 1800)
end

function GetNextHour(arg_172_0)
	local var_172_0 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_172_1, var_172_2 = pg.TimeMgr.GetInstance():parseTimeFrom(var_172_0)

	return var_172_1 * 86400 + (var_172_2 + arg_172_0) * 3600
end

function GetPerceptualSize(arg_173_0, arg_173_1)
	local function var_173_0(arg_174_0)
		if not arg_174_0 then
			return 0, 1
		elseif arg_174_0 > 240 then
			return 4, 1
		elseif arg_174_0 > 225 then
			return 3, 1
		elseif arg_174_0 > 192 then
			return 2, 1
		elseif arg_174_0 < 126 then
			return 1, arg_173_1 or 0.5
		else
			return 1, 1
		end
	end

	if type(arg_173_0) == "number" then
		return var_173_0(arg_173_0)
	end

	local var_173_1 = 1
	local var_173_2 = 0
	local var_173_3 = 0
	local var_173_4 = #arg_173_0

	while var_173_1 <= var_173_4 do
		local var_173_5 = string.byte(arg_173_0, var_173_1)
		local var_173_6, var_173_7 = var_173_0(var_173_5)

		var_173_1 = var_173_1 + var_173_6
		var_173_2 = var_173_2 + var_173_7
	end

	return var_173_2
end

function shortenString(arg_175_0, arg_175_1, arg_175_2)
	local var_175_0 = 1
	local var_175_1 = 0
	local var_175_2 = 0
	local var_175_3 = #arg_175_0

	while var_175_0 <= var_175_3 do
		local var_175_4 = string.byte(arg_175_0, var_175_0)
		local var_175_5, var_175_6 = GetPerceptualSize(var_175_4, arg_175_2)

		var_175_0 = var_175_0 + var_175_5
		var_175_1 = var_175_1 + var_175_6

		if arg_175_1 <= math.ceil(var_175_1) then
			var_175_2 = var_175_0

			break
		end
	end

	if var_175_2 == 0 or var_175_3 < var_175_2 then
		return arg_175_0
	end

	return string.sub(arg_175_0, 1, var_175_2 - 1) .. ".."
end

function shouldShortenString(arg_176_0, arg_176_1)
	local var_176_0 = 1
	local var_176_1 = 0
	local var_176_2 = 0
	local var_176_3 = #arg_176_0

	while var_176_0 <= var_176_3 do
		local var_176_4 = string.byte(arg_176_0, var_176_0)
		local var_176_5, var_176_6 = GetPerceptualSize(var_176_4)

		var_176_0 = var_176_0 + var_176_5
		var_176_1 = var_176_1 + var_176_6

		if arg_176_1 <= math.ceil(var_176_1) then
			var_176_2 = var_176_0

			break
		end
	end

	if var_176_2 == 0 or var_176_3 < var_176_2 then
		return false
	end

	return true
end

function nameValidityCheck(arg_177_0, arg_177_1, arg_177_2, arg_177_3)
	local var_177_0 = true
	local var_177_1, var_177_2 = utf8_to_unicode(arg_177_0)
	local var_177_3 = filterEgyUnicode(filterSpecChars(arg_177_0))
	local var_177_4 = wordVer(arg_177_0)

	if not checkSpaceValid(arg_177_0) then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_177_3[1]))

		var_177_0 = false
	elseif var_177_4 > 0 or var_177_3 ~= arg_177_0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_177_3[4]))

		var_177_0 = false
	elseif var_177_2 < arg_177_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_177_3[2]))

		var_177_0 = false
	elseif arg_177_2 < var_177_2 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_177_3[3]))

		var_177_0 = false
	end

	return var_177_0
end

function checkSpaceValid(arg_178_0)
	if PLATFORM_CODE == PLATFORM_US then
		return true
	end

	local var_178_0 = string.gsub(arg_178_0, " ", "")

	return arg_178_0 == string.gsub(var_178_0, "　", "")
end

function filterSpecChars(arg_179_0)
	local var_179_0 = {}
	local var_179_1 = 0
	local var_179_2 = 0
	local var_179_3 = 0
	local var_179_4 = 1

	while var_179_4 <= #arg_179_0 do
		local var_179_5 = string.byte(arg_179_0, var_179_4)

		if not var_179_5 then
			break
		end

		if var_179_5 >= 48 and var_179_5 <= 57 or var_179_5 >= 65 and var_179_5 <= 90 or var_179_5 == 95 or var_179_5 >= 97 and var_179_5 <= 122 then
			table.insert(var_179_0, string.char(var_179_5))
		elseif var_179_5 >= 228 and var_179_5 <= 233 then
			local var_179_6 = string.byte(arg_179_0, var_179_4 + 1)
			local var_179_7 = string.byte(arg_179_0, var_179_4 + 2)

			if var_179_6 and var_179_7 and var_179_6 >= 128 and var_179_6 <= 191 and var_179_7 >= 128 and var_179_7 <= 191 then
				var_179_4 = var_179_4 + 2

				table.insert(var_179_0, string.char(var_179_5, var_179_6, var_179_7))

				var_179_1 = var_179_1 + 1
			end
		elseif var_179_5 == 45 or var_179_5 == 40 or var_179_5 == 41 then
			table.insert(var_179_0, string.char(var_179_5))
		elseif var_179_5 == 194 then
			local var_179_8 = string.byte(arg_179_0, var_179_4 + 1)

			if var_179_8 == 183 then
				var_179_4 = var_179_4 + 1

				table.insert(var_179_0, string.char(var_179_5, var_179_8))

				var_179_1 = var_179_1 + 1
			end
		elseif var_179_5 == 239 then
			local var_179_9 = string.byte(arg_179_0, var_179_4 + 1)
			local var_179_10 = string.byte(arg_179_0, var_179_4 + 2)

			if var_179_9 == 188 and (var_179_10 == 136 or var_179_10 == 137) then
				var_179_4 = var_179_4 + 2

				table.insert(var_179_0, string.char(var_179_5, var_179_9, var_179_10))

				var_179_1 = var_179_1 + 1
			end
		elseif var_179_5 == 206 or var_179_5 == 207 then
			local var_179_11 = string.byte(arg_179_0, var_179_4 + 1)

			if var_179_5 == 206 and var_179_11 >= 177 or var_179_5 == 207 and var_179_11 <= 134 then
				var_179_4 = var_179_4 + 1

				table.insert(var_179_0, string.char(var_179_5, var_179_11))

				var_179_1 = var_179_1 + 1
			end
		elseif var_179_5 == 227 and PLATFORM_CODE == PLATFORM_JP then
			local var_179_12 = string.byte(arg_179_0, var_179_4 + 1)
			local var_179_13 = string.byte(arg_179_0, var_179_4 + 2)

			if var_179_12 and var_179_13 and var_179_12 > 128 and var_179_12 <= 191 and var_179_13 >= 128 and var_179_13 <= 191 then
				var_179_4 = var_179_4 + 2

				table.insert(var_179_0, string.char(var_179_5, var_179_12, var_179_13))

				var_179_2 = var_179_2 + 1
			end
		elseif var_179_5 >= 224 and PLATFORM_CODE == PLATFORM_KR then
			local var_179_14 = string.byte(arg_179_0, var_179_4 + 1)
			local var_179_15 = string.byte(arg_179_0, var_179_4 + 2)

			if var_179_14 and var_179_15 and var_179_14 >= 128 and var_179_14 <= 191 and var_179_15 >= 128 and var_179_15 <= 191 then
				var_179_4 = var_179_4 + 2

				table.insert(var_179_0, string.char(var_179_5, var_179_14, var_179_15))

				var_179_3 = var_179_3 + 1
			end
		elseif PLATFORM_CODE == PLATFORM_US then
			if var_179_4 ~= 1 and var_179_5 == 32 and string.byte(arg_179_0, var_179_4 + 1) ~= 32 then
				table.insert(var_179_0, string.char(var_179_5))
			end

			if var_179_5 >= 192 and var_179_5 <= 223 then
				local var_179_16 = string.byte(arg_179_0, var_179_4 + 1)

				var_179_4 = var_179_4 + 1

				if var_179_5 == 194 and var_179_16 and var_179_16 >= 128 then
					table.insert(var_179_0, string.char(var_179_5, var_179_16))
				elseif var_179_5 == 195 and var_179_16 and var_179_16 <= 191 then
					table.insert(var_179_0, string.char(var_179_5, var_179_16))
				end
			end
		end

		var_179_4 = var_179_4 + 1
	end

	return table.concat(var_179_0), var_179_1 + var_179_2 + var_179_3
end

function filterEgyUnicode(arg_180_0)
	arg_180_0 = string.gsub(arg_180_0, "�[�-�][�-�]", "")
	arg_180_0 = string.gsub(arg_180_0, "�[�-�]", "")

	return arg_180_0
end

function shiftPanel(arg_181_0, arg_181_1, arg_181_2, arg_181_3, arg_181_4, arg_181_5, arg_181_6, arg_181_7, arg_181_8)
	arg_181_3 = arg_181_3 or 0.2

	if arg_181_5 then
		LeanTween.cancel(go(arg_181_0))
	end

	local var_181_0 = rtf(arg_181_0)

	arg_181_1 = arg_181_1 or var_181_0.anchoredPosition.x
	arg_181_2 = arg_181_2 or var_181_0.anchoredPosition.y

	local var_181_1 = LeanTween.move(var_181_0, Vector3(arg_181_1, arg_181_2, 0), arg_181_3)

	arg_181_7 = arg_181_7 or LeanTweenType.easeInOutSine

	var_181_1:setEase(arg_181_7)

	if arg_181_4 then
		var_181_1:setDelay(arg_181_4)
	end

	if arg_181_6 then
		GetOrAddComponent(arg_181_0, "CanvasGroup").blocksRaycasts = false
	end

	var_181_1:setOnComplete(System.Action(function()
		if arg_181_8 then
			arg_181_8()
		end

		if arg_181_6 then
			GetOrAddComponent(arg_181_0, "CanvasGroup").blocksRaycasts = true
		end
	end))

	return var_181_1
end

function TweenValue(arg_183_0, arg_183_1, arg_183_2, arg_183_3, arg_183_4, arg_183_5, arg_183_6, arg_183_7)
	local var_183_0 = LeanTween.value(go(arg_183_0), arg_183_1, arg_183_2, arg_183_3):setOnUpdate(System.Action_float(function(arg_184_0)
		if arg_183_5 then
			arg_183_5(arg_184_0)
		end
	end)):setOnComplete(System.Action(function()
		if arg_183_6 then
			arg_183_6()
		end
	end)):setDelay(arg_183_4 or 0)

	if arg_183_7 and arg_183_7 > 0 then
		var_183_0:setRepeat(arg_183_7)
	end

	return var_183_0
end

function rotateAni(arg_186_0, arg_186_1, arg_186_2)
	return LeanTween.rotate(rtf(arg_186_0), 360 * arg_186_1, arg_186_2):setLoopClamp()
end

function blinkAni(arg_187_0, arg_187_1, arg_187_2, arg_187_3)
	return LeanTween.alpha(rtf(arg_187_0), arg_187_3 or 0, arg_187_1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(arg_187_2 or 0)
end

function scaleAni(arg_188_0, arg_188_1, arg_188_2, arg_188_3)
	return LeanTween.scale(rtf(arg_188_0), arg_188_3 or 0, arg_188_1):setLoopPingPong(arg_188_2 or 0)
end

function floatAni(arg_189_0, arg_189_1, arg_189_2, arg_189_3)
	local var_189_0 = arg_189_0.localPosition.y + arg_189_1

	return LeanTween.moveY(rtf(arg_189_0), var_189_0, arg_189_2):setLoopPingPong(arg_189_3 or 0)
end

local var_0_12 = tostring

function tostring(arg_190_0)
	if arg_190_0 == nil then
		return "nil"
	end

	local var_190_0 = var_0_12(arg_190_0)

	if var_190_0 == nil then
		if type(arg_190_0) == "table" then
			return "{}"
		end

		return " ~nil"
	end

	return var_190_0
end

function wordVer(arg_191_0, arg_191_1)
	if arg_191_0.match(arg_191_0, ChatConst.EmojiCodeMatch) then
		return 0, arg_191_0
	end

	arg_191_1 = arg_191_1 or {}

	local var_191_0 = filterEgyUnicode(arg_191_0)

	if #var_191_0 ~= #arg_191_0 then
		if arg_191_1.isReplace then
			arg_191_0 = var_191_0
		else
			return 1
		end
	end

	local var_191_1 = wordSplit(arg_191_0)
	local var_191_2 = pg.word_template
	local var_191_3 = pg.word_legal_template

	arg_191_1.isReplace = arg_191_1.isReplace or false
	arg_191_1.replaceWord = arg_191_1.replaceWord or "*"

	local var_191_4 = #var_191_1
	local var_191_5 = 1
	local var_191_6 = ""
	local var_191_7 = 0

	while var_191_5 <= var_191_4 do
		local var_191_8, var_191_9, var_191_10 = wordLegalMatch(var_191_1, var_191_3, var_191_5)

		if var_191_8 then
			var_191_5 = var_191_9
			var_191_6 = var_191_6 .. var_191_10
		else
			local var_191_11, var_191_12, var_191_13 = wordVerMatch(var_191_1, var_191_2, arg_191_1, var_191_5, "", false, var_191_5, "")

			if var_191_11 then
				var_191_5 = var_191_12
				var_191_7 = var_191_7 + 1

				if arg_191_1.isReplace then
					var_191_6 = var_191_6 .. var_191_13
				end
			else
				if arg_191_1.isReplace then
					var_191_6 = var_191_6 .. var_191_1[var_191_5]
				end

				var_191_5 = var_191_5 + 1
			end
		end
	end

	if arg_191_1.isReplace then
		return var_191_7, var_191_6
	else
		return var_191_7
	end
end

function wordLegalMatch(arg_192_0, arg_192_1, arg_192_2, arg_192_3, arg_192_4)
	if arg_192_2 > #arg_192_0 then
		return arg_192_3, arg_192_2, arg_192_4
	end

	local var_192_0 = arg_192_0[arg_192_2]
	local var_192_1 = arg_192_1[var_192_0]

	arg_192_4 = arg_192_4 == nil and "" or arg_192_4

	if var_192_1 then
		if var_192_1.this then
			return wordLegalMatch(arg_192_0, var_192_1, arg_192_2 + 1, true, arg_192_4 .. var_192_0)
		else
			return wordLegalMatch(arg_192_0, var_192_1, arg_192_2 + 1, false, arg_192_4 .. var_192_0)
		end
	else
		return arg_192_3, arg_192_2, arg_192_4
	end
end

local var_0_13 = string.byte("a")
local var_0_14 = string.byte("z")
local var_0_15 = string.byte("A")
local var_0_16 = string.byte("Z")

local function var_0_17(arg_193_0)
	if not arg_193_0 then
		return arg_193_0
	end

	local var_193_0 = string.byte(arg_193_0)

	if var_193_0 > 128 then
		return
	end

	if var_193_0 >= var_0_13 and var_193_0 <= var_0_14 then
		return string.char(var_193_0 - 32)
	elseif var_193_0 >= var_0_15 and var_193_0 <= var_0_16 then
		return string.char(var_193_0 + 32)
	else
		return arg_193_0
	end
end

function wordVerMatch(arg_194_0, arg_194_1, arg_194_2, arg_194_3, arg_194_4, arg_194_5, arg_194_6, arg_194_7)
	if arg_194_3 > #arg_194_0 then
		return arg_194_5, arg_194_6, arg_194_7
	end

	local var_194_0 = arg_194_0[arg_194_3]
	local var_194_1 = arg_194_1[var_194_0]

	if var_194_1 then
		local var_194_2, var_194_3, var_194_4 = wordVerMatch(arg_194_0, var_194_1, arg_194_2, arg_194_3 + 1, arg_194_2.isReplace and arg_194_4 .. arg_194_2.replaceWord or arg_194_4, var_194_1.this or arg_194_5, var_194_1.this and arg_194_3 + 1 or arg_194_6, var_194_1.this and (arg_194_2.isReplace and arg_194_4 .. arg_194_2.replaceWord or arg_194_4) or arg_194_7)

		if var_194_2 then
			return var_194_2, var_194_3, var_194_4
		end
	end

	local var_194_5 = var_0_17(var_194_0)
	local var_194_6 = arg_194_1[var_194_5]

	if var_194_5 ~= var_194_0 and var_194_6 then
		local var_194_7, var_194_8, var_194_9 = wordVerMatch(arg_194_0, var_194_6, arg_194_2, arg_194_3 + 1, arg_194_2.isReplace and arg_194_4 .. arg_194_2.replaceWord or arg_194_4, var_194_6.this or arg_194_5, var_194_6.this and arg_194_3 + 1 or arg_194_6, var_194_6.this and (arg_194_2.isReplace and arg_194_4 .. arg_194_2.replaceWord or arg_194_4) or arg_194_7)

		if var_194_7 then
			return var_194_7, var_194_8, var_194_9
		end
	end

	return arg_194_5, arg_194_6, arg_194_7
end

function wordSplit(arg_195_0)
	local var_195_0 = {}

	for iter_195_0 in arg_195_0.gmatch(arg_195_0, "[\x01-\x7F�-�][�-�]*") do
		var_195_0[#var_195_0 + 1] = iter_195_0
	end

	return var_195_0
end

function contentWrap(arg_196_0, arg_196_1, arg_196_2)
	local var_196_0 = LuaHelper.WrapContent(arg_196_0, arg_196_1, arg_196_2)

	return #var_196_0 ~= #arg_196_0, var_196_0
end

function cancelRich(arg_197_0)
	local var_197_0

	for iter_197_0 = 1, 20 do
		local var_197_1

		arg_197_0, var_197_1 = string.gsub(arg_197_0, "<([^>]*)>", "%1")

		if var_197_1 <= 0 then
			break
		end
	end

	return arg_197_0
end

function cancelColorRich(arg_198_0)
	local var_198_0

	for iter_198_0 = 1, 20 do
		local var_198_1

		arg_198_0, var_198_1 = string.gsub(arg_198_0, "<color=#[a-zA-Z0-9]+>(.-)</color>", "%1")

		if var_198_1 <= 0 then
			break
		end
	end

	return arg_198_0
end

function getSkillConfig(arg_199_0)
	local var_199_0 = pg.buffCfg["buff_" .. arg_199_0]

	if not var_199_0 then
		return
	end

	local var_199_1 = Clone(var_199_0)

	var_199_1.name = getSkillName(arg_199_0)
	var_199_1.desc = HXSet.hxLan(var_199_1.desc)
	var_199_1.desc_get = HXSet.hxLan(var_199_1.desc_get)

	_.each(var_199_1, function(arg_200_0)
		arg_200_0.desc = HXSet.hxLan(arg_200_0.desc)
	end)

	return var_199_1
end

function getSkillName(arg_201_0)
	local var_201_0 = pg.skill_data_template[arg_201_0] or pg.skill_data_display[arg_201_0]

	if var_201_0 then
		return HXSet.hxLan(var_201_0.name)
	else
		return ""
	end
end

function getSkillDescGet(arg_202_0, arg_202_1)
	local var_202_0 = arg_202_1 and pg.skill_world_display[arg_202_0] and setmetatable({}, {
		__index = function(arg_203_0, arg_203_1)
			return pg.skill_world_display[arg_202_0][arg_203_1] or pg.skill_data_template[arg_202_0][arg_203_1]
		end
	}) or pg.skill_data_template[arg_202_0]

	if not var_202_0 then
		return ""
	end

	local var_202_1 = var_202_0.desc_get ~= "" and var_202_0.desc_get or var_202_0.desc

	for iter_202_0, iter_202_1 in pairs(var_202_0.desc_get_add) do
		local var_202_2 = setColorStr(iter_202_1[1], COLOR_GREEN)

		if iter_202_1[2] then
			var_202_2 = var_202_2 .. specialGSub(i18n("word_skill_desc_get"), "$1", setColorStr(iter_202_1[2], COLOR_GREEN))
		end

		var_202_1 = specialGSub(var_202_1, "$" .. iter_202_0, var_202_2)
	end

	return HXSet.hxLan(var_202_1)
end

function getSkillDescLearn(arg_204_0, arg_204_1, arg_204_2)
	local var_204_0 = arg_204_2 and pg.skill_world_display[arg_204_0] and setmetatable({}, {
		__index = function(arg_205_0, arg_205_1)
			return pg.skill_world_display[arg_204_0][arg_205_1] or pg.skill_data_template[arg_204_0][arg_205_1]
		end
	}) or pg.skill_data_template[arg_204_0]

	if not var_204_0 then
		return ""
	end

	local var_204_1 = var_204_0.desc

	if not var_204_0.desc_add then
		return HXSet.hxLan(var_204_1)
	end

	for iter_204_0, iter_204_1 in pairs(var_204_0.desc_add) do
		local var_204_2 = iter_204_1[arg_204_1][1]

		if iter_204_1[arg_204_1][2] then
			var_204_2 = var_204_2 .. specialGSub(i18n("word_skill_desc_learn"), "$1", iter_204_1[arg_204_1][2])
		end

		var_204_1 = specialGSub(var_204_1, "$" .. iter_204_0, setColorStr(var_204_2, COLOR_YELLOW))
	end

	return HXSet.hxLan(var_204_1)
end

function getSkillDesc(arg_206_0, arg_206_1, arg_206_2)
	local var_206_0 = arg_206_2 and pg.skill_world_display[arg_206_0] and setmetatable({}, {
		__index = function(arg_207_0, arg_207_1)
			return pg.skill_world_display[arg_206_0][arg_207_1] or pg.skill_data_template[arg_206_0][arg_207_1]
		end
	}) or pg.skill_data_template[arg_206_0]

	if not var_206_0 then
		return ""
	end

	local var_206_1 = var_206_0.desc

	if not var_206_0.desc_add then
		return HXSet.hxLan(var_206_1)
	end

	for iter_206_0, iter_206_1 in pairs(var_206_0.desc_add) do
		local var_206_2 = setColorStr(iter_206_1[arg_206_1][1], COLOR_GREEN)

		var_206_1 = specialGSub(var_206_1, "$" .. iter_206_0, var_206_2)
	end

	return HXSet.hxLan(var_206_1)
end

function specialGSub(arg_208_0, arg_208_1, arg_208_2)
	arg_208_0 = string.gsub(arg_208_0, "<color=#", "<color=NNN")
	arg_208_0 = string.gsub(arg_208_0, "#", "")
	arg_208_2 = string.gsub(arg_208_2, "%%", "%%%%")
	arg_208_0 = string.gsub(arg_208_0, arg_208_1, arg_208_2)
	arg_208_0 = string.gsub(arg_208_0, "<color=NNN", "<color=#")

	return arg_208_0
end

function topAnimation(arg_209_0, arg_209_1, arg_209_2, arg_209_3, arg_209_4, arg_209_5)
	local var_209_0 = {}

	arg_209_4 = arg_209_4 or 0.27

	local var_209_1 = 0.05

	if arg_209_0 then
		local var_209_2 = arg_209_0.transform.localPosition.x

		setAnchoredPosition(arg_209_0, {
			x = var_209_2 - 500
		})
		shiftPanel(arg_209_0, var_209_2, nil, 0.05, arg_209_4, true, true)
		setActive(arg_209_0, true)
	end

	setActive(arg_209_1, false)
	setActive(arg_209_2, false)
	setActive(arg_209_3, false)

	for iter_209_0 = 1, 3 do
		table.insert(var_209_0, LeanTween.delayedCall(arg_209_4 + 0.13 + var_209_1 * iter_209_0, System.Action(function()
			if arg_209_1 then
				setActive(arg_209_1, not arg_209_1.gameObject.activeSelf)
			end
		end)).uniqueId)
		table.insert(var_209_0, LeanTween.delayedCall(arg_209_4 + 0.02 + var_209_1 * iter_209_0, System.Action(function()
			if arg_209_2 then
				setActive(arg_209_2, not go(arg_209_2).activeSelf)
			end

			if arg_209_2 then
				setActive(arg_209_3, not go(arg_209_3).activeSelf)
			end
		end)).uniqueId)
	end

	if arg_209_5 then
		table.insert(var_209_0, LeanTween.delayedCall(arg_209_4 + 0.13 + var_209_1 * 3 + 0.1, System.Action(function()
			arg_209_5()
		end)).uniqueId)
	end

	return var_209_0
end

function cancelTweens(arg_213_0)
	assert(arg_213_0, "must provide cancel targets, LeanTween.cancelAll is not allow")

	for iter_213_0, iter_213_1 in ipairs(arg_213_0) do
		if iter_213_1 then
			LeanTween.cancel(iter_213_1)
		end
	end
end

function getOfflineTimeStamp(arg_214_0)
	local var_214_0 = pg.TimeMgr.GetInstance():GetServerTime() - arg_214_0
	local var_214_1 = ""

	if var_214_0 <= 59 then
		var_214_1 = i18n("just_now")
	elseif var_214_0 <= 3599 then
		var_214_1 = i18n("several_minutes_before", math.floor(var_214_0 / 60))
	elseif var_214_0 <= 86399 then
		var_214_1 = i18n("several_hours_before", math.floor(var_214_0 / 3600))
	else
		var_214_1 = i18n("several_days_before", math.floor(var_214_0 / 86400))
	end

	return var_214_1
end

PaintCameraAdjustOn = false

function cameraPaintViewAdjust(arg_215_0)
	if PaintCameraAdjustOn ~= arg_215_0 then
		local var_215_0 = GameObject.Find("UICamera/Canvas"):GetComponent(typeof(CanvasScaler))

		if arg_215_0 then
			var_215_0.screenMatchMode = CanvasScaler.ScreenMatchMode.MatchWidthOrHeight
			var_215_0.matchWidthOrHeight = 1
		else
			var_215_0.screenMatchMode = CanvasScaler.ScreenMatchMode.Expand
		end

		pg.CameraFixMgr.GetInstance():BlockCameraRatioControll(arg_215_0)

		PaintCameraAdjustOn = arg_215_0
	end
end

function ManhattonDist(arg_216_0, arg_216_1)
	return math.abs(arg_216_0.row - arg_216_1.row) + math.abs(arg_216_0.column - arg_216_1.column)
end

function checkFirstHelpShow(arg_217_0)
	local var_217_0 = getProxy(SettingsProxy)

	if not var_217_0:checkReadHelp(arg_217_0) then
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[arg_217_0].tip
		})
		var_217_0:recordReadHelp(arg_217_0)
	end
end

preOrientation = nil
preNotchFitterEnabled = false

function openPortrait(arg_218_0)
	preOrientation = Input.deviceOrientation:ToString()

	originalPrint("Begining Orientation:" .. preOrientation)

	Screen.autorotateToPortrait = true
	Screen.autorotateToPortraitUpsideDown = true

	cameraPaintViewAdjust(true)
end

function closePortrait(arg_219_0)
	Screen.autorotateToPortrait = false
	Screen.autorotateToPortraitUpsideDown = false

	originalPrint("Closing Orientation:" .. preOrientation)

	Screen.orientation = ScreenOrientation.LandscapeLeft

	local var_219_0 = Timer.New(function()
		Screen.orientation = ScreenOrientation.AutoRotation
	end, 0.2, 1):Start()

	cameraPaintViewAdjust(false)
end

function comma_value(arg_221_0)
	local var_221_0 = arg_221_0
	local var_221_1 = 0

	repeat
		local var_221_2

		var_221_0, var_221_2 = string.gsub(var_221_0, "^(-?%d+)(%d%d%d)", "%1,%2")
	until var_221_2 == 0

	return var_221_0
end

local var_0_18 = 0.2

function SwitchPanel(arg_222_0, arg_222_1, arg_222_2, arg_222_3, arg_222_4, arg_222_5)
	arg_222_3 = defaultValue(arg_222_3, var_0_18)

	if arg_222_5 then
		LeanTween.cancel(go(arg_222_0))
	end

	local var_222_0 = Vector3.New(tf(arg_222_0).localPosition.x, tf(arg_222_0).localPosition.y, tf(arg_222_0).localPosition.z)

	if arg_222_1 then
		var_222_0.x = arg_222_1
	end

	if arg_222_2 then
		var_222_0.y = arg_222_2
	end

	local var_222_1 = LeanTween.move(rtf(arg_222_0), var_222_0, arg_222_3):setEase(LeanTweenType.easeInOutSine)

	if arg_222_4 then
		var_222_1:setDelay(arg_222_4)
	end

	return var_222_1
end

function updateActivityTaskStatus(arg_223_0)
	if IslandTaskActhelper.IsIslandTaskAct(arg_223_0) then
		return
	end

	local var_223_0 = arg_223_0:getConfig("config_id")
	local var_223_1, var_223_2 = getActivityTask(arg_223_0, true)

	if not var_223_2 then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = arg_223_0.id
		})

		return true
	end

	return false
end

function updateCrusingActivityTask(arg_224_0)
	local var_224_0 = getProxy(TaskProxy)
	local var_224_1 = arg_224_0:getNDay()
	local var_224_2 = pg.TimeMgr.GetInstance():GetServerOverWeek(arg_224_0:getStartTime())

	for iter_224_0, iter_224_1 in ipairs(arg_224_0:getConfig("config_data")) do
		local var_224_3 = pg.battlepass_task_group[iter_224_1]

		if var_224_3 and var_224_2 >= var_224_3.group_mask then
			if underscore.any(underscore.flatten(var_224_3.task_group), function(arg_225_0)
				return var_224_0:getTaskVO(arg_225_0) == nil
			end) then
				pg.m02:sendNotification(GAME.CRUSING_CMD, {
					cmd = 1,
					activity_id = arg_224_0.id
				})

				return true
			end
		elseif not var_224_3 then
			warning("battlepass_task_group表中不存在 id = " .. iter_224_1)
		end
	end

	return false
end

function updateCrusingHei5ActivityTask(arg_226_0)
	local var_226_0 = getProxy(TaskProxy)
	local var_226_1 = arg_226_0:getNDay()
	local var_226_2 = pg.TimeMgr.GetInstance():GetServerOverWeek(arg_226_0:getStartTime())

	for iter_226_0, iter_226_1 in ipairs(arg_226_0:getConfig("config_data")) do
		local var_226_3 = pg.black_friday_battlepass_task_group[iter_226_1]

		if var_226_3 and var_226_2 >= var_226_3.group_mask then
			if underscore.any(underscore.flatten(var_226_3.task_group), function(arg_227_0)
				return var_226_0:getTaskVO(arg_227_0) == nil
			end) then
				pg.m02:sendNotification(GAME.CRUSING_CMD_HEI5, {
					cmd = 1,
					activity_id = arg_226_0.id
				})

				return true
			end
		elseif not var_226_3 then
			warning("black_friday_battlepass_task_group表中不存在 id = " .. iter_226_1)
		end
	end

	return false
end

function setShipCardFrame(arg_228_0, arg_228_1, arg_228_2)
	arg_228_0.localScale = Vector3.one
	arg_228_0.anchorMin = Vector2.zero
	arg_228_0.anchorMax = Vector2.one

	local var_228_0 = arg_228_2 or arg_228_1

	GetImageSpriteFromAtlasAsync("shipframe", var_228_0, arg_228_0)

	local var_228_1 = pg.frame_resource[var_228_0]

	if var_228_1 then
		local var_228_2 = var_228_1.param

		arg_228_0.offsetMin = Vector2(var_228_2[1], var_228_2[2])
		arg_228_0.offsetMax = Vector2(var_228_2[3], var_228_2[4])
	else
		arg_228_0.offsetMin = Vector2.zero
		arg_228_0.offsetMax = Vector2.zero
	end
end

function setRectShipCardFrame(arg_229_0, arg_229_1, arg_229_2)
	arg_229_0.localScale = Vector3.one
	arg_229_0.anchorMin = Vector2.zero
	arg_229_0.anchorMax = Vector2.one

	setImageSprite(arg_229_0, GetSpriteFromAtlas("shipframeb", "b" .. (arg_229_2 or arg_229_1)))

	local var_229_0 = "b" .. (arg_229_2 or arg_229_1)
	local var_229_1 = pg.frame_resource[var_229_0]

	if var_229_1 then
		local var_229_2 = var_229_1.param

		arg_229_0.offsetMin = Vector2(var_229_2[1], var_229_2[2])
		arg_229_0.offsetMax = Vector2(var_229_2[3], var_229_2[4])
	else
		arg_229_0.offsetMin = Vector2.zero
		arg_229_0.offsetMax = Vector2.zero
	end
end

function setFrameEffect(arg_230_0, arg_230_1)
	if arg_230_1 then
		local var_230_0 = arg_230_1 .. "(Clone)"
		local var_230_1 = false

		eachChild(arg_230_0, function(arg_231_0)
			setActive(arg_231_0, arg_231_0.name == var_230_0)

			var_230_1 = var_230_1 or arg_231_0.name == var_230_0
		end)

		if not var_230_1 then
			LoadAndInstantiateAsync("effect", arg_230_1, function(arg_232_0)
				if IsNil(arg_230_0) or findTF(arg_230_0, var_230_0) then
					Object.Destroy(arg_232_0)
				else
					setParent(arg_232_0, arg_230_0)
					setActive(arg_232_0, true)
				end
			end)
		end
	end

	setActive(arg_230_0, arg_230_1)
end

function setProposeMarkIcon(arg_233_0, arg_233_1)
	local var_233_0 = arg_233_0:Find("proposeShipCard(Clone)")
	local var_233_1 = arg_233_1.propose and not arg_233_1:ShowPropose()

	if var_233_0 then
		setActive(var_233_0, var_233_1)
	elseif var_233_1 then
		pg.PoolMgr.GetInstance():GetUI("proposeShipCard", true, function(arg_234_0)
			if IsNil(arg_233_0) or arg_233_0:Find("proposeShipCard(Clone)") then
				pg.PoolMgr.GetInstance():ReturnUI("proposeShipCard", arg_234_0)
			else
				setParent(arg_234_0, arg_233_0, false)
			end
		end)
	end
end

function flushShipCard(arg_235_0, arg_235_1)
	local var_235_0 = arg_235_1:rarity2bgPrint()
	local var_235_1 = findTF(arg_235_0, "content/bg")

	GetImageSpriteFromAtlasAsync("bg/star_level_card_" .. var_235_0, "", var_235_1)

	local var_235_2 = findTF(arg_235_0, "content/ship_icon")
	local var_235_3 = arg_235_1 and {
		"shipYardIcon/" .. arg_235_1:getPainting(),
		arg_235_1:getPainting()
	} or {
		"shipYardIcon/unknown",
		""
	}

	GetImageSpriteFromAtlasAsync(var_235_3[1], var_235_3[2], var_235_2)

	local var_235_4 = arg_235_1:getShipType()
	local var_235_5 = findTF(arg_235_0, "content/info/top/type")

	GetImageSpriteFromAtlasAsync("shiptype", shipType2print(var_235_4), var_235_5)
	setText(findTF(arg_235_0, "content/dockyard/lv/Text"), defaultValue(arg_235_1.level, 1))

	local var_235_6 = arg_235_1:getStar()
	local var_235_7 = arg_235_1:getMaxStar()
	local var_235_8 = findTF(arg_235_0, "content/front/stars")

	setActive(var_235_8, true)

	local var_235_9 = findTF(var_235_8, "star_tpl")
	local var_235_10 = var_235_8.childCount

	for iter_235_0 = 1, Ship.CONFIG_MAX_STAR do
		local var_235_11 = var_235_10 < iter_235_0 and cloneTplTo(var_235_9, var_235_8) or var_235_8:GetChild(iter_235_0 - 1)

		setActive(var_235_11, iter_235_0 <= var_235_7)
		triggerToggle(var_235_11, iter_235_0 <= var_235_6)
	end

	local var_235_12 = findTF(arg_235_0, "content/front/frame")
	local var_235_13, var_235_14 = arg_235_1:GetFrameAndEffect()

	setShipCardFrame(var_235_12, var_235_0, var_235_13)
	setFrameEffect(findTF(arg_235_0, "content/front/bg_other"), var_235_14)
	setProposeMarkIcon(arg_235_0:Find("content/dockyard/propose"), arg_235_1)
end

function TweenItemAlphaAndWhite(arg_236_0)
	LeanTween.cancel(arg_236_0)

	local var_236_0 = GetOrAddComponent(arg_236_0, "CanvasGroup")

	var_236_0.alpha = 0

	LeanTween.alphaCanvas(var_236_0, 1, 0.2):setUseEstimatedTime(true)

	local var_236_1 = findTF(arg_236_0.transform, "white_mask")

	if var_236_1 then
		setActive(var_236_1, false)
	end
end

function ClearTweenItemAlphaAndWhite(arg_237_0)
	LeanTween.cancel(arg_237_0)

	GetOrAddComponent(arg_237_0, "CanvasGroup").alpha = 0
end

function getGroupOwnSkins(arg_238_0)
	local var_238_0 = {}
	local var_238_1 = getProxy(ShipSkinProxy):getSkinList()
	local var_238_2 = getProxy(CollectionProxy):getShipGroup(arg_238_0)

	if var_238_2 then
		local var_238_3 = ShipGroup.getSkinList(arg_238_0)

		for iter_238_0, iter_238_1 in ipairs(var_238_3) do
			if iter_238_1.skin_type == ShipSkin.SKIN_TYPE_DEFAULT or table.contains(var_238_1, iter_238_1.id) or iter_238_1.skin_type == ShipSkin.SKIN_TYPE_REMAKE and var_238_2.trans or iter_238_1.skin_type == ShipSkin.SKIN_TYPE_PROPOSE and var_238_2.married == 1 then
				var_238_0[iter_238_1.id] = true
			end
		end
	end

	return var_238_0
end

function split(arg_239_0, arg_239_1)
	local var_239_0 = {}

	if not arg_239_0 then
		return nil
	end

	local var_239_1 = #arg_239_0
	local var_239_2 = 1

	while var_239_2 <= var_239_1 do
		local var_239_3 = string.find(arg_239_0, arg_239_1, var_239_2)

		if var_239_3 == nil then
			table.insert(var_239_0, string.sub(arg_239_0, var_239_2, var_239_1))

			break
		end

		table.insert(var_239_0, string.sub(arg_239_0, var_239_2, var_239_3 - 1))

		if var_239_3 == var_239_1 then
			table.insert(var_239_0, "")

			break
		end

		var_239_2 = var_239_3 + 1
	end

	return var_239_0
end

function NumberToChinese(arg_240_0, arg_240_1)
	local var_240_0 = ""
	local var_240_1 = #arg_240_0

	for iter_240_0 = 1, var_240_1 do
		local var_240_2 = string.sub(arg_240_0, iter_240_0, iter_240_0)

		if var_240_2 ~= "0" or var_240_2 == "0" and not arg_240_1 then
			if arg_240_1 then
				if var_240_1 >= 2 then
					if iter_240_0 == 1 then
						if var_240_2 == "1" then
							var_240_0 = i18n("number_" .. 10)
						else
							var_240_0 = i18n("number_" .. var_240_2) .. i18n("number_" .. 10)
						end
					else
						var_240_0 = var_240_0 .. i18n("number_" .. var_240_2)
					end
				else
					var_240_0 = var_240_0 .. i18n("number_" .. var_240_2)
				end
			else
				var_240_0 = var_240_0 .. i18n("number_" .. var_240_2)
			end
		end
	end

	return var_240_0
end

function getActivityTask(arg_241_0, arg_241_1)
	local var_241_0 = getProxy(TaskProxy)
	local var_241_1 = arg_241_0:getConfig("config_data")
	local var_241_2 = arg_241_0:getNDay(arg_241_0.data1)
	local var_241_3
	local var_241_4
	local var_241_5

	for iter_241_0 = math.max(arg_241_0.data3, 1), math.min(var_241_2, #var_241_1) do
		local var_241_6 = _.flatten({
			var_241_1[iter_241_0]
		})

		for iter_241_1, iter_241_2 in ipairs(var_241_6) do
			local var_241_7 = var_241_0:getTaskById(iter_241_2)

			if var_241_7 then
				return var_241_7.id, var_241_7
			end

			if var_241_4 then
				var_241_5 = var_241_0:getFinishTaskById(iter_241_2)

				if var_241_5 then
					var_241_4 = var_241_5
				elseif arg_241_1 then
					return iter_241_2
				else
					return var_241_4.id, var_241_4
				end
			else
				var_241_4 = var_241_0:getFinishTaskById(iter_241_2)
				var_241_5 = var_241_5 or iter_241_2
			end
		end
	end

	if var_241_4 then
		return var_241_4.id, var_241_4
	else
		return var_241_5
	end
end

function setImageFromImage(arg_242_0, arg_242_1, arg_242_2)
	local var_242_0 = GetComponent(arg_242_0, "Image")

	var_242_0.sprite = GetComponent(arg_242_1, "Image").sprite

	if arg_242_2 then
		var_242_0:SetNativeSize()
	end
end

function skinTimeStamp(arg_243_0)
	local var_243_0, var_243_1, var_243_2, var_243_3 = pg.TimeMgr.GetInstance():parseTimeFrom(arg_243_0)

	if var_243_0 >= 1 then
		return i18n("limit_skin_time_day", var_243_0)
	elseif var_243_0 <= 0 and var_243_1 > 0 then
		return i18n("limit_skin_time_day_min", var_243_1, var_243_2)
	elseif var_243_0 <= 0 and var_243_1 <= 0 and (var_243_2 > 0 or var_243_3 > 0) then
		return i18n("limit_skin_time_min", math.max(var_243_2, 1))
	elseif var_243_0 <= 0 and var_243_1 <= 0 and var_243_2 <= 0 and var_243_3 <= 0 then
		return i18n("limit_skin_time_overtime")
	end
end

function skinCommdityTimeStamp(arg_244_0)
	local var_244_0 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_244_1 = math.max(arg_244_0 - var_244_0, 0)
	local var_244_2 = math.floor(var_244_1 / 86400)

	if var_244_2 > 0 then
		return i18n("time_remaining_tip") .. var_244_2 .. i18n("word_date")
	else
		local var_244_3 = math.floor(var_244_1 / 3600)

		if var_244_3 > 0 then
			return i18n("time_remaining_tip") .. var_244_3 .. i18n("word_hour")
		else
			local var_244_4 = math.floor(var_244_1 / 60)

			if var_244_4 > 0 then
				return i18n("time_remaining_tip") .. var_244_4 .. i18n("word_minute")
			else
				return i18n("time_remaining_tip") .. var_244_1 .. i18n("word_second")
			end
		end
	end
end

function InstagramTimeStamp(arg_245_0)
	local var_245_0 = pg.TimeMgr.GetInstance():GetServerTime() - arg_245_0
	local var_245_1 = var_245_0 / 86400

	if var_245_1 > 1 then
		return i18n("ins_word_day", math.floor(var_245_1))
	else
		local var_245_2 = var_245_0 / 3600

		if var_245_2 > 1 then
			return i18n("ins_word_hour", math.floor(var_245_2))
		else
			local var_245_3 = var_245_0 / 60

			if var_245_3 > 1 then
				return i18n("ins_word_minu", math.floor(var_245_3))
			else
				return i18n("ins_word_minu", 1)
			end
		end
	end
end

function InstagramReplyTimeStamp(arg_246_0)
	local var_246_0 = pg.TimeMgr.GetInstance():GetServerTime() - arg_246_0
	local var_246_1 = var_246_0 / 86400

	if var_246_1 > 1 then
		return i18n1(math.floor(var_246_1) .. "d")
	else
		local var_246_2 = var_246_0 / 3600

		if var_246_2 > 1 then
			return i18n1(math.floor(var_246_2) .. "h")
		else
			local var_246_3 = var_246_0 / 60

			if var_246_3 > 1 then
				return i18n1(math.floor(var_246_3) .. "min")
			else
				return i18n1("1min")
			end
		end
	end
end

function attireTimeStamp(arg_247_0)
	local var_247_0, var_247_1, var_247_2, var_247_3 = pg.TimeMgr.GetInstance():parseTimeFrom(arg_247_0)

	if var_247_0 <= 0 and var_247_1 <= 0 and var_247_2 <= 0 and var_247_3 <= 0 then
		return i18n("limit_skin_time_overtime")
	else
		return i18n("attire_time_stamp", var_247_0, var_247_1, var_247_2)
	end
end

function checkExist(arg_248_0, ...)
	local var_248_0 = {
		...
	}

	for iter_248_0, iter_248_1 in ipairs(var_248_0) do
		if arg_248_0 == nil then
			break
		end

		assert(type(arg_248_0) == "table", "type error : intermediate target should be table")
		assert(type(iter_248_1) == "table", "type error : param should be table")

		if type(arg_248_0[iter_248_1[1]]) == "function" then
			arg_248_0 = arg_248_0[iter_248_1[1]](arg_248_0, unpack(iter_248_1[2] or {}))
		else
			arg_248_0 = arg_248_0[iter_248_1[1]]
		end
	end

	return arg_248_0
end

function AcessWithinNull(arg_249_0, arg_249_1)
	if arg_249_0 == nil then
		return
	end

	assert(type(arg_249_0) == "table")

	return arg_249_0[arg_249_1]
end

function showRepairMsgbox()
	local var_250_0 = {
		text = i18n("msgbox_repair"),
		onCallback = function()
			if PathMgr.FileExists(Application.persistentDataPath .. "/hashes.csv") then
				BundleWizard.Inst:GetGroupMgr("DEFAULT_RES"):StartVerifyForLua()
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
			end
		end
	}
	local var_250_1 = {
		text = i18n("msgbox_repair_l2d"),
		onCallback = function()
			if PathMgr.FileExists(Application.persistentDataPath .. "/hashes-live2d.csv") then
				BundleWizard.Inst:GetGroupMgr("L2D"):StartVerifyForLua()
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
			end
		end
	}
	local var_250_2 = {
		text = i18n("msgbox_repair_painting"),
		onCallback = function()
			if PathMgr.FileExists(Application.persistentDataPath .. "/hashes-painting.csv") then
				BundleWizard.Inst:GetGroupMgr("PAINTING"):StartVerifyForLua()
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
			end
		end
	}

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		hideYes = true,
		hideNo = true,
		content = i18n("resource_verify_warn"),
		custom = {
			var_250_2,
			var_250_1,
			var_250_0
		}
	})
end

function resourceVerify(arg_254_0, arg_254_1)
	if CSharpVersion > 35 then
		BundleWizard.Inst:GetGroupMgr("DEFAULT_RES"):StartVerifyForLua()

		return
	end

	local var_254_0 = Application.persistentDataPath .. "/hashes.csv"
	local var_254_1
	local var_254_2 = PathMgr.ReadAllLines(var_254_0)
	local var_254_3 = {}

	if arg_254_0 then
		setActive(arg_254_0, true)
	else
		pg.UIMgr.GetInstance():LoadingOn()
	end

	local function var_254_4()
		if arg_254_0 then
			setActive(arg_254_0, false)
		else
			pg.UIMgr.GetInstance():LoadingOff()
		end

		print(var_254_1)

		if var_254_1 then
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = i18n("resource_verify_fail", ""),
				onYes = function()
					VersionMgr.Inst:DeleteCacheFiles()
					Application.Quit()
				end
			})
		else
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = i18n("resource_verify_success")
			})
		end
	end

	local var_254_5 = var_254_2.Length
	local var_254_6

	local function var_254_7(arg_257_0)
		if arg_257_0 < 0 then
			var_254_4()

			return
		end

		if arg_254_1 then
			setSlider(arg_254_1, 0, var_254_5, var_254_5 - arg_257_0)
		end

		local var_257_0 = string.split(var_254_2[arg_257_0], ",")
		local var_257_1 = var_257_0[1]
		local var_257_2 = var_257_0[3]
		local var_257_3 = PathMgr.getAssetBundle(var_257_1)

		if PathMgr.FileExists(var_257_3) then
			local var_257_4 = PathMgr.ReadAllBytes(PathMgr.getAssetBundle(var_257_1))

			if var_257_2 == HashUtil.CalcMD5(var_257_4) then
				onNextTick(function()
					var_254_7(arg_257_0 - 1)
				end)

				return
			end
		end

		var_254_1 = var_257_1

		var_254_4()
	end

	var_254_7(var_254_5 - 1)
end

function splitByWordEN(arg_259_0, arg_259_1)
	local var_259_0 = string.split(arg_259_0, " ")
	local var_259_1 = ""
	local var_259_2 = ""
	local var_259_3 = arg_259_1:GetComponent(typeof(RectTransform))
	local var_259_4 = arg_259_1:GetComponent(typeof(Text))
	local var_259_5 = var_259_3.rect.width

	for iter_259_0, iter_259_1 in ipairs(var_259_0) do
		local var_259_6 = var_259_2

		var_259_2 = var_259_2 == "" and iter_259_1 or var_259_2 .. " " .. iter_259_1

		setText(arg_259_1, var_259_2)

		if var_259_5 < var_259_4.preferredWidth then
			var_259_1 = var_259_1 == "" and var_259_6 or var_259_1 .. "\n" .. var_259_6
			var_259_2 = iter_259_1
		end

		if iter_259_0 >= #var_259_0 then
			var_259_1 = var_259_1 == "" and var_259_2 or var_259_1 .. "\n" .. var_259_2
		end
	end

	return var_259_1
end

function checkBirthFormat(arg_260_0)
	if #arg_260_0 ~= 8 then
		return false
	end

	local var_260_0 = 0
	local var_260_1 = #arg_260_0

	while var_260_0 < var_260_1 do
		local var_260_2 = string.byte(arg_260_0, var_260_0 + 1)

		if var_260_2 < 48 or var_260_2 > 57 then
			return false
		end

		var_260_0 = var_260_0 + 1
	end

	return true
end

function isHalfBodyLive2D(arg_261_0)
	local var_261_0 = {
		"biaoqiang",
		"z23",
		"lafei",
		"lingbo",
		"mingshi",
		"xuefeng"
	}

	return _.any(var_261_0, function(arg_262_0)
		return arg_262_0 == arg_261_0
	end)
end

function GetServerState(arg_263_0)
	local var_263_0 = -1
	local var_263_1 = 0
	local var_263_2 = 1
	local var_263_3 = 2
	local var_263_4 = NetConst.GetServerStateUrl()

	if PLATFORM_CODE == PLATFORM_CH then
		var_263_4 = string.gsub(var_263_4, "https", "http")
	end

	VersionMgr.Inst:WebRequest(var_263_4, function(arg_264_0, arg_264_1)
		local var_264_0 = true
		local var_264_1 = false

		for iter_264_0 in string.gmatch(arg_264_1, "\"state\":%d") do
			if iter_264_0 ~= "\"state\":1" then
				var_264_0 = false
			end

			var_264_1 = true
		end

		if not var_264_1 then
			var_264_0 = false
		end

		if arg_263_0 ~= nil then
			arg_263_0(var_264_0 and var_263_2 or var_263_1)
		end
	end)
end

function setScrollText(arg_265_0, arg_265_1)
	GetOrAddComponent(arg_265_0, "ScrollText"):SetText(arg_265_1)
end

function changeToScrollText(arg_266_0, arg_266_1)
	local var_266_0 = GetComponent(arg_266_0, typeof(Text))

	assert(var_266_0, "without component<Text>")

	local var_266_1 = arg_266_0:Find("subText")

	if not var_266_1 then
		var_266_1 = cloneTplTo(arg_266_0, arg_266_0, "subText")

		eachChild(arg_266_0, function(arg_267_0)
			setActive(arg_267_0, arg_267_0 == var_266_1)
		end)

		arg_266_0:GetComponent(typeof(Text)).enabled = false
	end

	setScrollText(var_266_1, arg_266_1)
end

function setScrollTextWithSize(arg_268_0, arg_268_1, arg_268_2, arg_268_3)
	local var_268_0 = arg_268_3 < GetPerceptualSize(arg_268_2)

	setActive(arg_268_1, var_268_0)
	setActive(arg_268_0, not var_268_0)

	if var_268_0 then
		setScrollText(arg_268_1, arg_268_2)
	else
		setText(arg_268_0, arg_268_2)
	end
end

local var_0_19
local var_0_20
local var_0_21
local var_0_22

local function var_0_23(arg_269_0, arg_269_1, arg_269_2)
	local var_269_0 = arg_269_0:Find("base")
	local var_269_1, var_269_2, var_269_3 = Equipment.GetInfoTrans(arg_269_1, arg_269_2)

	if arg_269_1.nextValue then
		local var_269_4 = {
			name = arg_269_1.name,
			type = arg_269_1.type,
			value = arg_269_1.nextValue
		}
		local var_269_5, var_269_6 = Equipment.GetInfoTrans(var_269_4, arg_269_2)

		var_269_2 = var_269_2 .. setColorStr("   >   " .. var_269_6, COLOR_GREEN)
	end

	setText(var_269_0:Find("name"), var_269_1)

	if var_269_3 then
		local var_269_7 = "<color=#afff72>(+" .. ys.Battle.BattleConst.UltimateBonus.AuxBoostValue * 100 .. "%)</color>"

		setText(var_269_0:Find("value"), var_269_2 .. var_269_7)
	else
		setText(var_269_0:Find("value"), var_269_2)
	end

	setActive(var_269_0:Find("value/up"), arg_269_1.compare and arg_269_1.compare > 0)
	setActive(var_269_0:Find("value/down"), arg_269_1.compare and arg_269_1.compare < 0)
	triggerToggle(var_269_0, arg_269_1.lock_open)

	if not arg_269_1.lock_open and arg_269_1.sub and #arg_269_1.sub > 0 then
		GetComponent(var_269_0, typeof(Toggle)).enabled = true
	else
		setActive(var_269_0:Find("name/close"), false)
		setActive(var_269_0:Find("name/open"), false)

		GetComponent(var_269_0, typeof(Toggle)).enabled = false
	end
end

local function var_0_24(arg_270_0, arg_270_1, arg_270_2, arg_270_3)
	var_0_23(arg_270_0, arg_270_2, arg_270_3)

	if not arg_270_2.sub or #arg_270_2.sub == 0 then
		return
	end

	var_0_21(arg_270_0:Find("subs"), arg_270_1, arg_270_2.sub, arg_270_3)
end

function var_0_21(arg_271_0, arg_271_1, arg_271_2, arg_271_3)
	removeAllChildren(arg_271_0)
	var_0_22(arg_271_0, arg_271_1, arg_271_2, arg_271_3)
end

function var_0_22(arg_272_0, arg_272_1, arg_272_2, arg_272_3)
	for iter_272_0, iter_272_1 in ipairs(arg_272_2) do
		local var_272_0 = cloneTplTo(arg_272_1, arg_272_0)

		var_0_24(var_272_0, arg_272_1, iter_272_1, arg_272_3)
	end
end

function updateEquipInfo(arg_273_0, arg_273_1, arg_273_2, arg_273_3)
	local var_273_0 = arg_273_0:Find("attr_tpl")

	var_0_21(arg_273_0:Find("attrs"), var_273_0, arg_273_1.attrs, arg_273_3)
	setActive(arg_273_0:Find("skill"), arg_273_2)

	if arg_273_2 then
		var_0_24(arg_273_0:Find("skill/attr"), var_273_0, {
			name = i18n("skill"),
			value = setColorStr(arg_273_2.name, "#FFDE00FF")
		}, arg_273_3)
		setText(arg_273_0:Find("skill/value/Text"), getSkillDescGet(arg_273_2.id))
	end

	setActive(arg_273_0:Find("weapon"), #arg_273_1.weapon.sub > 0)

	if #arg_273_1.weapon.sub > 0 then
		var_0_21(arg_273_0:Find("weapon"), var_273_0, {
			arg_273_1.weapon
		}, arg_273_3)
	end

	setActive(arg_273_0:Find("equip_info"), #arg_273_1.equipInfo.sub > 0)

	if #arg_273_1.equipInfo.sub > 0 then
		var_0_21(arg_273_0:Find("equip_info"), var_273_0, {
			arg_273_1.equipInfo
		}, arg_273_3)
	end

	var_0_24(arg_273_0:Find("part/attr"), var_273_0, {
		name = i18n("equip_info_23")
	}, arg_273_3)

	local var_273_1 = arg_273_0:Find("part/value")
	local var_273_2 = var_273_1:Find("label")
	local var_273_3 = {}
	local var_273_4 = {}

	if #arg_273_1.part[1] == 0 and #arg_273_1.part[2] == 0 then
		setmetatable(var_273_3, {
			__index = function(arg_274_0, arg_274_1)
				return true
			end
		})
		setmetatable(var_273_4, {
			__index = function(arg_275_0, arg_275_1)
				return true
			end
		})
	else
		for iter_273_0, iter_273_1 in ipairs(arg_273_1.part[1]) do
			var_273_3[iter_273_1] = true
		end

		for iter_273_2, iter_273_3 in ipairs(arg_273_1.part[2]) do
			var_273_4[iter_273_3] = true
		end
	end

	local var_273_5 = ShipType.MergeFengFanType(ShipType.FilterOverQuZhuType(ShipType.AllShipType), var_273_3, var_273_4)

	UIItemList.StaticAlign(var_273_1, var_273_2, #var_273_5, function(arg_276_0, arg_276_1, arg_276_2)
		arg_276_1 = arg_276_1 + 1

		if arg_276_0 == UIItemList.EventUpdate then
			local var_276_0 = var_273_5[arg_276_1]

			GetImageSpriteFromAtlasAsync("shiptype", ShipType.Type2CNLabel(var_276_0), arg_276_2)
			setActive(arg_276_2:Find("main"), var_273_3[var_276_0] and not var_273_4[var_276_0])
			setActive(arg_276_2:Find("sub"), var_273_4[var_276_0] and not var_273_3[var_276_0])
			setImageAlpha(arg_276_2, not var_273_3[var_276_0] and not var_273_4[var_276_0] and 0.3 or 1)
		end
	end)
end

function updateEquipUpgradeInfo(arg_277_0, arg_277_1, arg_277_2)
	local var_277_0 = arg_277_0:Find("attr_tpl")

	var_0_21(arg_277_0:Find("attrs"), var_277_0, arg_277_1.attrs, arg_277_2)
	setActive(arg_277_0:Find("weapon"), #arg_277_1.weapon.sub > 0)

	if #arg_277_1.weapon.sub > 0 then
		var_0_21(arg_277_0:Find("weapon"), var_277_0, {
			arg_277_1.weapon
		}, arg_277_2)
	end

	setActive(arg_277_0:Find("equip_info"), #arg_277_1.equipInfo.sub > 0)

	if #arg_277_1.equipInfo.sub > 0 then
		var_0_21(arg_277_0:Find("equip_info"), var_277_0, {
			arg_277_1.equipInfo
		}, arg_277_2)
	end
end

function SetCanvasOverrideSorting(arg_278_0, arg_278_1)
	local var_278_0 = arg_278_0.parent

	arg_278_0:SetParent(pg.LayerWeightMgr.GetInstance().uiOrigin, false)

	if isActive(arg_278_0) then
		GetOrAddComponent(arg_278_0, typeof(Canvas)).overrideSorting = arg_278_1
	else
		setActive(arg_278_0, true)

		GetOrAddComponent(arg_278_0, typeof(Canvas)).overrideSorting = arg_278_1

		setActive(arg_278_0, false)
	end

	arg_278_0:SetParent(var_278_0, false)
end

function SetTFLayerOrder(arg_279_0, arg_279_1)
	local var_279_0 = {}
	local var_279_1 = arg_279_0:GetComponentsInChildren(typeof(Renderer), true):ToTable()

	table.insertto(var_279_0, var_279_1)

	local var_279_2 = arg_279_0:GetComponentsInChildren(typeof(Canvas), true):ToTable()

	table.insertto(var_279_0, var_279_2)

	for iter_279_0, iter_279_1 in ipairs(var_279_0) do
		iter_279_1.sortingOrder = arg_279_1
	end
end

function createNewGameObject(arg_280_0, arg_280_1)
	local var_280_0 = GameObject.New()

	if arg_280_0 then
		var_280_0.name = "model"
	end

	var_280_0.layer = arg_280_1 or Layer.UI

	return GetOrAddComponent(var_280_0, "RectTransform")
end

function CreateShell(arg_281_0)
	if type(arg_281_0) ~= "table" and type(arg_281_0) ~= "userdata" then
		return arg_281_0
	end

	local var_281_0 = setmetatable({
		__index = arg_281_0
	}, arg_281_0)

	return setmetatable({}, var_281_0)
end

function CameraFittingSettin(arg_282_0)
	local var_282_0 = GetComponent(arg_282_0, typeof(Camera))
	local var_282_1 = 1.7777777777777777
	local var_282_2 = Screen.width / Screen.height

	if var_282_2 < var_282_1 then
		local var_282_3 = var_282_2 / var_282_1

		var_282_0.rect = var_0_0.Rect.New(0, (1 - var_282_3) / 2, 1, var_282_3)
	end
end

function SwitchSpecialChar(arg_283_0, arg_283_1)
	if PLATFORM_CODE ~= PLATFORM_US then
		arg_283_0 = arg_283_0:gsub(" ", " ")
		arg_283_0 = arg_283_0:gsub("\t", "    ")
	end

	if not arg_283_1 then
		arg_283_0 = arg_283_0:gsub("\n", " ")
	end

	return arg_283_0
end

function AfterCheck(arg_284_0, arg_284_1)
	local var_284_0 = {}

	for iter_284_0, iter_284_1 in ipairs(arg_284_0) do
		var_284_0[iter_284_0] = iter_284_1[1]()
	end

	arg_284_1()

	for iter_284_2, iter_284_3 in ipairs(arg_284_0) do
		if var_284_0[iter_284_2] ~= iter_284_3[1]() then
			iter_284_3[2]()
		end

		var_284_0[iter_284_2] = iter_284_3[1]()
	end
end

function CompareFuncs(arg_285_0, arg_285_1)
	local var_285_0 = {}

	local function var_285_1(arg_286_0, arg_286_1)
		var_285_0[arg_286_0] = var_285_0[arg_286_0] or {}
		var_285_0[arg_286_0][arg_286_1] = var_285_0[arg_286_0][arg_286_1] or arg_285_0[arg_286_0](arg_286_1)

		return var_285_0[arg_286_0][arg_286_1]
	end

	return function(arg_287_0, arg_287_1)
		local var_287_0 = 1

		while var_287_0 <= #arg_285_0 do
			local var_287_1 = var_285_1(var_287_0, arg_287_0)
			local var_287_2 = var_285_1(var_287_0, arg_287_1)

			if var_287_1 == var_287_2 then
				var_287_0 = var_287_0 + 1
			else
				return var_287_1 < var_287_2
			end
		end

		return tobool(arg_285_1)
	end
end

function DropResultIntegration(arg_288_0)
	local var_288_0 = {}
	local var_288_1 = 1

	while var_288_1 <= #arg_288_0 do
		local var_288_2 = arg_288_0[var_288_1].type
		local var_288_3 = arg_288_0[var_288_1].id

		var_288_0[var_288_2] = var_288_0[var_288_2] or {}

		if var_288_0[var_288_2][var_288_3] then
			local var_288_4 = arg_288_0[var_288_0[var_288_2][var_288_3]]
			local var_288_5 = table.remove(arg_288_0, var_288_1)

			var_288_4.count = var_288_4.count + var_288_5.count
		else
			var_288_0[var_288_2][var_288_3] = var_288_1
			var_288_1 = var_288_1 + 1
		end
	end

	local var_288_6 = {
		function(arg_289_0)
			local var_289_0 = arg_289_0.type
			local var_289_1 = arg_289_0.id

			if var_289_0 == DROP_TYPE_SHIP then
				return 1
			elseif var_289_0 == DROP_TYPE_RESOURCE then
				if var_289_1 == 1 then
					return 2
				else
					return 3
				end
			elseif var_289_0 == DROP_TYPE_ITEM then
				if var_289_1 == 59010 then
					return 4
				elseif var_289_1 == 59900 then
					return 5
				else
					local var_289_2 = Item.getConfigData(var_289_1)
					local var_289_3 = var_289_2 and var_289_2.type or 0

					if var_289_3 == 9 then
						return 6
					elseif var_289_3 == 5 then
						return 7
					elseif var_289_3 == 4 then
						return 8
					elseif var_289_3 == 7 then
						return 9
					end
				end
			elseif var_289_0 == DROP_TYPE_VITEM and var_289_1 == 59011 then
				return 4
			end

			return 100
		end,
		function(arg_290_0)
			local var_290_0

			if arg_290_0.type == DROP_TYPE_SHIP then
				var_290_0 = pg.ship_data_statistics[arg_290_0.id]
			elseif arg_290_0.type == DROP_TYPE_ITEM then
				var_290_0 = Item.getConfigData(arg_290_0.id)
			end

			return (var_290_0 and var_290_0.rarity or 0) * -1
		end,
		function(arg_291_0)
			return arg_291_0.id
		end
	}

	table.sort(arg_288_0, CompareFuncs(var_288_6))
end

local function var_0_25()
	local var_292_0 = {}
	local var_292_1 = pg.TimeMgr.GetInstance():GetServerTime()

	for iter_292_0, iter_292_1 in ipairs(pg.login.all) do
		if pg.login[iter_292_1].date ~= "stop" then
			local var_292_2, var_292_3 = parseTimeConfig(pg.login[iter_292_1].date)

			assert(not var_292_3)

			if pg.TimeMgr.GetInstance():inTime(var_292_2, var_292_1) then
				table.insert(var_292_0, iter_292_1)
			end
		end
	end

	local function var_292_4(arg_293_0)
		local var_293_0 = pg.login[arg_293_0].effective_channel

		if type(var_293_0) == "table" then
			return var_293_0
		end

		if not var_293_0 or var_293_0 <= 0 then
			return {}
		end

		return {
			var_293_0
		}
	end

	local var_292_5 = {}

	if PLATFORM_CODE == PLATFORM_CH then
		local var_292_6 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()

		for iter_292_2, iter_292_3 in ipairs(var_292_0) do
			local var_292_7 = var_292_4(iter_292_3)

			if _.any(var_292_7, function(arg_294_0)
				return arg_294_0 == var_292_6
			end) or #var_292_7 == 0 then
				table.insert(var_292_5, iter_292_3)
			end
		end
	else
		for iter_292_4, iter_292_5 in ipairs(var_292_0) do
			if #var_292_4(iter_292_5) == 0 then
				table.insert(var_292_5, iter_292_5)
			end
		end
	end

	if #var_292_5 <= 0 then
		return 1
	end

	if #var_292_5 == 1 then
		return var_292_5[1]
	end

	table.sort(var_292_5, function(arg_295_0, arg_295_1)
		local var_295_0 = var_292_4(arg_295_0)
		local var_295_1 = var_292_4(arg_295_1)

		if #var_295_0 == #var_295_1 then
			return arg_295_1 < arg_295_0
		else
			return #var_295_0 > #var_295_1
		end
	end)

	return var_292_5[1]
end

function getLoginConfig()
	if LOGIN_HX and PlayerProxy.GetDeviceMaxPlayerLevel() <= pg.gameset.LOGIN_HX_LV.key_value then
		return false, "login", "", false, ""
	end

	local var_296_0 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_296_1 = var_0_25()
	local var_296_2 = pg.login[var_296_1].login_static

	var_296_2 = var_296_2 ~= "" and var_296_2 or "login"

	local var_296_3 = pg.login[var_296_1].login_cri
	local var_296_4 = var_296_3 ~= "" and true or false
	local var_296_5 = pg.login[var_296_1].op_play == 1 and true or false
	local var_296_6 = noEmptyStr(pg.login[var_296_1].op_time)
	local var_296_7 = ""

	if not var_296_6 or var_296_6 == "stop" then
		var_296_5 = false
	else
		local var_296_8, var_296_9 = parseTimeConfig(pg.login[var_296_1].date)

		assert(not var_296_9)

		var_296_7 = table.concat(var_296_8[2][1])

		if not pg.TimeMgr.GetInstance():inTime(var_296_8, var_296_0) then
			var_296_5 = false
		end
	end

	return var_296_4, var_296_4 and var_296_3 or var_296_2, pg.login[var_296_1].bgm, var_296_5, var_296_7
end

function setIntimacyIcon(arg_297_0, arg_297_1, arg_297_2)
	local var_297_0 = {}
	local var_297_1

	seriesAsync({
		function(arg_298_0)
			if arg_297_0.childCount > 0 then
				var_297_1 = arg_297_0:GetChild(0)

				arg_298_0()
			else
				LoadAndInstantiateAsync("template", "intimacytpl", function(arg_299_0)
					if arg_297_0.childCount == 0 then
						var_297_1 = tf(arg_299_0)

						setParent(var_297_1, arg_297_0)
						arg_298_0()
					end
				end)
			end
		end,
		function(arg_300_0)
			setImageAlpha(var_297_1, arg_297_2 and 0 or 1)
			eachChild(var_297_1, function(arg_301_0)
				setActive(arg_301_0, false)
			end)

			if arg_297_2 then
				local var_300_0 = var_297_1:Find(arg_297_2 .. "(Clone)")

				if not var_300_0 then
					LoadAndInstantiateAsync("ui", arg_297_2, function(arg_302_0)
						setParent(arg_302_0, var_297_1)
						setActive(arg_302_0, true)
					end)
				else
					setActive(var_300_0, true)
				end
			elseif arg_297_1 then
				setImageSprite(var_297_1, GetSpriteFromAtlas("energy", arg_297_1), true)
			else
				assert(false, "param error")
			end
		end
	})
end

local var_0_26

function nowWorld()
	var_0_26 = var_0_26 or getProxy(WorldProxy)

	return var_0_26 and var_0_26.world
end

function removeWorld()
	var_0_26.world:Dispose()

	var_0_26.world = nil
	var_0_26 = nil
end

function switch(arg_305_0, arg_305_1, arg_305_2, ...)
	while type(arg_305_1[arg_305_0]) ~= "function" do
		if arg_305_1[arg_305_0] == nil then
			return existCall(arg_305_2, ...)
		else
			arg_305_0 = arg_305_1[arg_305_0]
		end
	end

	return arg_305_1[arg_305_0](...)
end

function parseTimeConfig(arg_306_0)
	if type(arg_306_0[1]) == "table" then
		return arg_306_0[2], arg_306_0[1]
	else
		return arg_306_0
	end
end

local var_0_27 = {
	__add = function(arg_307_0, arg_307_1)
		return NewPos(arg_307_0.x + arg_307_1.x, arg_307_0.y + arg_307_1.y)
	end,
	__sub = function(arg_308_0, arg_308_1)
		return NewPos(arg_308_0.x - arg_308_1.x, arg_308_0.y - arg_308_1.y)
	end,
	__mul = function(arg_309_0, arg_309_1)
		if type(arg_309_1) == "number" then
			return NewPos(arg_309_0.x * arg_309_1, arg_309_0.y * arg_309_1)
		else
			return NewPos(arg_309_0.x * arg_309_1.x, arg_309_0.y * arg_309_1.y)
		end
	end,
	__eq = function(arg_310_0, arg_310_1)
		return arg_310_0.x == arg_310_1.x and arg_310_0.y == arg_310_1.y
	end,
	__tostring = function(arg_311_0)
		return arg_311_0.x .. "_" .. arg_311_0.y
	end
}

function NewPos(arg_312_0, arg_312_1)
	assert(arg_312_0 and arg_312_1)

	local var_312_0 = setmetatable({
		x = arg_312_0,
		y = arg_312_1
	}, var_0_27)

	function var_312_0.SqrMagnitude(arg_313_0)
		return arg_313_0.x * arg_313_0.x + arg_313_0.y * arg_313_0.y
	end

	function var_312_0.Normalize(arg_314_0)
		local var_314_0 = arg_314_0:SqrMagnitude()

		if var_314_0 > 1e-05 then
			return arg_314_0 * (1 / math.sqrt(var_314_0))
		else
			return NewPos(0, 0)
		end
	end

	return var_312_0
end

local var_0_28

function Timekeeping()
	warning(Time.realtimeSinceStartup - (var_0_28 or Time.realtimeSinceStartup), Time.realtimeSinceStartup)

	var_0_28 = Time.realtimeSinceStartup
end

function GetRomanDigit(arg_316_0)
	return (string.char(226, 133, 160 + (arg_316_0 - 1)))
end

function GetRomanDigitPlus(arg_317_0)
	if arg_317_0 > 0 and arg_317_0 <= 10 then
		return GetRomanDigit(arg_317_0)
	else
		return switch(arg_317_0, {
			[11] = function()
				return "XI"
			end
		}, function()
			return arg_317_0
		end)
	end
end

function quickPlayAnimator(arg_320_0, arg_320_1)
	arg_320_0:GetComponent(typeof(Animator)):Play(arg_320_1, -1, 0)
end

function quickCheckAndPlayAnimator(arg_321_0, arg_321_1)
	local var_321_0 = arg_321_0:GetComponent(typeof(Animator))

	var_321_0.enabled = true

	local var_321_1 = Animator.StringToHash(arg_321_1)

	if var_321_0:HasState(0, var_321_1) then
		var_321_0:Play(arg_321_1, -1, 0)
	end
end

function quickPlayAnimation(arg_322_0, arg_322_1)
	local var_322_0 = arg_322_0:GetComponent(typeof(Animation))

	var_322_0:Stop()
	var_322_0:Play(arg_322_1)
end

function getSurveyUrl(arg_323_0)
	local var_323_0 = pg.survey_data_template[arg_323_0]
	local var_323_1

	if not IsUnityEditor then
		if PLATFORM_CODE == PLATFORM_CH then
			local var_323_2 = getProxy(UserProxy):GetCacheGatewayInServerLogined()

			if var_323_2 == PLATFORM_ANDROID then
				if LuaHelper.GetCHPackageType() == PACKAGE_TYPE_BILI then
					var_323_1 = var_323_0.main_url
				else
					var_323_1 = var_323_0.uo_url
				end
			elseif var_323_2 == PLATFORM_IPHONEPLAYER then
				var_323_1 = var_323_0.ios_url
			end
		elseif PLATFORM_CODE == PLATFORM_US or PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_KR then
			var_323_1 = var_323_0.main_url
		end
	else
		var_323_1 = var_323_0.main_url
	end

	local var_323_3 = getProxy(PlayerProxy):getRawData().id
	local var_323_4 = getProxy(UserProxy):getRawData().arg2 or ""
	local var_323_5
	local var_323_6 = PLATFORM == PLATFORM_ANDROID and 1 or PLATFORM == PLATFORM_IPHONEPLAYER and 2 or 3
	local var_323_7 = getProxy(UserProxy):getRawData()
	local var_323_8 = getProxy(ServerProxy):getRawData()[var_323_7 and var_323_7.server or 0]
	local var_323_9 = var_323_8 and var_323_8.id or ""
	local var_323_10 = getProxy(PlayerProxy):getRawData().level
	local var_323_11 = var_323_3 .. "_" .. arg_323_0
	local var_323_12 = var_323_1
	local var_323_13 = {
		var_323_3,
		var_323_4,
		var_323_6,
		var_323_9,
		var_323_10,
		var_323_11
	}

	if var_323_12 then
		for iter_323_0, iter_323_1 in ipairs(var_323_13) do
			var_323_12 = string.gsub(var_323_12, "$" .. iter_323_0, tostring(iter_323_1))
		end
	end

	originalPrint("survey url", tostring(var_323_12))

	return var_323_12
end

function GetMoneySymbol()
	if PLATFORM_CH == PLATFORM_CODE then
		return "￥"
	elseif PLATFORM_JP == PLATFORM_CODE then
		return "￥"
	elseif PLATFORM_KR == PLATFORM_CODE then
		return "₩"
	elseif PLATFORM_US == PLATFORM_CODE then
		return "$"
	elseif PLATFORM_CHT == PLATFORM_CODE then
		return "TWD"
	end

	return ""
end

function FilterVarchar(arg_325_0)
	assert(type(arg_325_0) == "string" or type(arg_325_0) == "table")

	if arg_325_0 == "" then
		return nil
	end

	return arg_325_0
end

function getGameset(arg_326_0)
	local var_326_0 = pg.gameset[arg_326_0]

	assert(var_326_0)

	return {
		var_326_0.key_value,
		var_326_0.description
	}
end

function getDorm3dGameset(arg_327_0)
	local var_327_0 = pg.dorm3d_set[arg_327_0]

	assert(var_327_0)

	return {
		var_327_0.key_value_int,
		var_327_0.key_value_varchar
	}
end

function GetChargePrice(arg_328_0)
	if PLATFORM_CODE == PLATFORM_US then
		return math.floor(arg_328_0 / 100) .. "." .. arg_328_0 - math.floor(arg_328_0 / 100) * 100
	else
		return arg_328_0
	end
end

function GetItemsOverflowDic(arg_329_0)
	arg_329_0 = arg_329_0 or {}

	local var_329_0 = {
		[DROP_TYPE_ITEM] = {},
		[DROP_TYPE_RESOURCE] = {},
		[DROP_TYPE_EQUIP] = 0,
		[DROP_TYPE_SHIP] = 0,
		[DROP_TYPE_WORLD_ITEM] = 0
	}

	while #arg_329_0 > 0 do
		local var_329_1 = table.remove(arg_329_0)

		switch(var_329_1.type, {
			[DROP_TYPE_ITEM] = function()
				if var_329_1:getConfig("open_directly") == 1 then
					for iter_330_0, iter_330_1 in ipairs(var_329_1:getConfig("display_icon")) do
						local var_330_0 = Drop.Create(iter_330_1)

						var_330_0.count = var_330_0.count * var_329_1.count

						table.insert(arg_329_0, var_330_0)
					end
				elseif var_329_1:getSubClass():IsShipExpType() then
					var_329_0[var_329_1.type][var_329_1.id] = defaultValue(var_329_0[var_329_1.type][var_329_1.id], 0) + var_329_1.count
				end
			end,
			[DROP_TYPE_RESOURCE] = function()
				var_329_0[var_329_1.type][var_329_1.id] = defaultValue(var_329_0[var_329_1.type][var_329_1.id], 0) + var_329_1.count
			end,
			[DROP_TYPE_EQUIP] = function()
				var_329_0[var_329_1.type] = var_329_0[var_329_1.type] + var_329_1.count
			end,
			[DROP_TYPE_SHIP] = function()
				var_329_0[var_329_1.type] = var_329_0[var_329_1.type] + var_329_1.count
			end,
			[DROP_TYPE_WORLD_ITEM] = function()
				var_329_0[var_329_1.type] = var_329_0[var_329_1.type] + var_329_1.count
			end
		})
	end

	return var_329_0
end

function CheckOverflow(arg_335_0, arg_335_1)
	local var_335_0 = {}
	local var_335_1 = arg_335_0[DROP_TYPE_RESOURCE][PlayerConst.ResGold] or 0
	local var_335_2 = arg_335_0[DROP_TYPE_RESOURCE][PlayerConst.ResOil] or 0
	local var_335_3 = arg_335_0[DROP_TYPE_EQUIP]
	local var_335_4 = arg_335_0[DROP_TYPE_SHIP]
	local var_335_5 = getProxy(PlayerProxy):getRawData()
	local var_335_6 = false

	if arg_335_1 then
		local var_335_7 = var_335_5:OverStore(PlayerConst.ResStoreGold, var_335_1)
		local var_335_8 = var_335_5:OverStore(PlayerConst.ResStoreOil, var_335_2)

		if var_335_7 > 0 or var_335_8 > 0 then
			var_335_0.isStoreOverflow = {
				var_335_7,
				var_335_8
			}
		end
	else
		if var_335_1 > 0 and var_335_5:GoldMax(var_335_1) then
			return false, "gold"
		end

		if var_335_2 > 0 and var_335_5:OilMax(var_335_2) then
			return false, "oil"
		end
	end

	var_335_0.isExpBookOverflow = {}

	for iter_335_0, iter_335_1 in pairs(arg_335_0[DROP_TYPE_ITEM]) do
		local var_335_9 = Item.getConfigData(iter_335_0)

		if getProxy(BagProxy):getItemCountById(iter_335_0) + iter_335_1 > var_335_9.max_num then
			table.insert(var_335_0.isExpBookOverflow, iter_335_0)
		end
	end

	local var_335_10 = getProxy(EquipmentProxy):getCapacity()

	if var_335_3 > 0 and var_335_10 >= var_335_5:getMaxEquipmentBag() then
		return false, "equip"
	end

	local var_335_11 = getProxy(BayProxy):getShipCount()

	if var_335_4 > 0 and var_335_4 + var_335_11 > var_335_5:getMaxShipBag() then
		return false, "ship"
	end

	return true, var_335_0
end

function CheckEquipLimit(arg_336_0)
	local var_336_0 = {}

	for iter_336_0, iter_336_1 in pairs(arg_336_0) do
		if iter_336_1.type == DROP_TYPE_EQUIP then
			local var_336_1 = iter_336_1:getConfig("group")

			if pg.equip_data_limit[var_336_1] then
				var_336_0[var_336_1] = defaultValue(var_336_0[var_336_1], 0) + iter_336_1.count
			end
		end
	end

	local var_336_2 = {}

	for iter_336_2, iter_336_3 in pairs(var_336_0) do
		local var_336_3 = pg.equip_data_limit[iter_336_2]
		local var_336_4 = pg.equip_data_template.get_id_list_by_group[iter_336_2]
		local var_336_5 = underscore.reduce(var_336_4, 0, function(arg_337_0, arg_337_1)
			local var_337_0 = getProxy(EquipmentProxy):getEquipmentById(arg_337_1)

			return arg_337_0 + (var_337_0 and var_337_0.count or 0) + getProxy(BayProxy):GetEquipCountInShips(arg_337_1)
		end)

		if var_336_5 + iter_336_3 > var_336_3.max then
			table.insert(var_336_2, {
				iter_336_2,
				var_336_5 + iter_336_3 - var_336_3.max
			})
		end
	end

	if #var_336_2 == 0 then
		return false
	end

	return var_336_2
end

function CheckShipExpOverflow(arg_338_0)
	local var_338_0 = getProxy(BagProxy)

	for iter_338_0, iter_338_1 in pairs(arg_338_0[DROP_TYPE_ITEM]) do
		if var_338_0:getItemCountById(iter_338_0) + iter_338_1 > Item.getConfigData(iter_338_0).max_num then
			return false
		end
	end

	return true
end

local var_0_29 = {
	[17] = "item_type17_tip2",
	tech = "techpackage_item_use_confirm",
	[16] = "item_type16_tip2",
	[11] = "equip_skin_detail_tip",
	[13] = "item_type13_tip2"
}

function RegisterDetailButton(arg_339_0, arg_339_1, arg_339_2)
	Drop.Change(arg_339_2)
	switch(arg_339_2.type, {
		[DROP_TYPE_ITEM] = function()
			if Item.StaticIsExchangeSkinType(arg_339_2:getConfig("type"), arg_339_2:getConfig("virtual_type")) then
				local var_340_0 = Item.New({
					id = arg_339_2.id
				})
				local var_340_1 = var_340_0:getConfig("usage_arg")
				local var_340_2 = var_340_1[3]

				if var_340_0:IsVItemSkinCoupon() or Item.InTimeLimitSkinAssigned(arg_339_2.id) then
					var_340_2 = table.mergeArray(var_340_1[2], var_340_2, true)
				end

				local var_340_3 = {}

				for iter_340_0, iter_340_1 in ipairs(var_340_1[2]) do
					var_340_3[iter_340_1] = true
				end

				onButton(arg_339_0, arg_339_1, function()
					arg_339_0:closeView()
					pg.m02:sendNotification(GAME.LOAD_LAYERS, {
						parentContext = getProxy(ContextProxy):getCurrentContext(),
						context = Context.New({
							viewComponent = NewSelectSkinLayer,
							mediator = NewSkinAtlasMediator,
							data = {
								mode = SelectSkinLayer.MODE_VIEW,
								itemId = arg_339_2.id,
								selectableSkinList = underscore.map(var_340_2, function(arg_342_0)
									return SelectableSkin.New({
										id = arg_342_0,
										isTimeLimit = var_340_3[arg_342_0] or false
									})
								end)
							}
						})
					})
				end, SFX_PANEL)
				setActive(arg_339_1, true)
			elseif arg_339_2:getConfig("usage") ~= ItemUsage.EX_RE_MAP then
				local var_340_4 = getProxy(TechnologyProxy):getItemCanUnlockBluePrint(arg_339_2.id) and "tech" or arg_339_2:getConfig("type")

				if var_0_29[var_340_4] then
					local var_340_5 = {
						item2Row = true,
						content = i18n(var_0_29[var_340_4]),
						itemList = underscore.map(arg_339_2:getConfig("display_icon"), function(arg_343_0)
							return Drop.Create(arg_343_0)
						end)
					}

					if var_340_4 == 11 then
						onButton(arg_339_0, arg_339_1, function()
							arg_339_0:emit(BaseUI.ON_DROP_LIST_OWN, var_340_5)
						end, SFX_PANEL)
					else
						onButton(arg_339_0, arg_339_1, function()
							arg_339_0:emit(BaseUI.ON_DROP_LIST, var_340_5)
						end, SFX_PANEL)
					end
				end

				setActive(arg_339_1, tobool(var_0_29[var_340_4]))
			end
		end,
		[DROP_TYPE_EQUIP] = function()
			onButton(arg_339_0, arg_339_1, function()
				arg_339_0:emit(BaseUI.ON_DROP, arg_339_2)
			end, SFX_PANEL)
			setActive(arg_339_1, true)
		end,
		[DROP_TYPE_SPWEAPON] = function()
			onButton(arg_339_0, arg_339_1, function()
				arg_339_0:emit(BaseUI.ON_DROP, arg_339_2)
			end, SFX_PANEL)
			setActive(arg_339_1, true)
		end,
		[DROP_TYPE_GALLERY] = function()
			onButton(arg_339_0, arg_339_1, function()
				arg_339_0:emit(BaseUI.ON_NEW_STYLE_DROP, {
					useDeepShow = true,
					drop = arg_339_2
				})
			end, SFX_PANEL)
			setActive(arg_339_1, true)
		end
	}, function()
		setActive(arg_339_1, false)
	end)
end

function RegisterNewStyleDetailButton(arg_353_0, arg_353_1, arg_353_2)
	Drop.Change(arg_353_2)
	switch(arg_353_2.type, {
		[DROP_TYPE_ITEM] = function()
			local var_354_0 = getProxy(TechnologyProxy):getItemCanUnlockBluePrint(arg_353_2.id) and "tech" or arg_353_2:getConfig("type")

			if var_0_29[var_354_0] then
				local var_354_1 = {
					useDeepShow = true,
					showOwn = var_354_0 == 11,
					content = i18n(var_0_29[var_354_0]),
					itemList = underscore.map(arg_353_2:getConfig("display_icon"), function(arg_355_0)
						return Drop.Create(arg_355_0)
					end)
				}

				onButton(arg_353_0, arg_353_1, function()
					arg_353_0:emit(BaseUI.ON_NEW_STYLE_ITEMS, var_354_1)
				end, SFX_PANEL)
			end

			setActive(arg_353_1, tobool(var_0_29[var_354_0]))
		end
	}, function()
		setActive(arg_353_1, false)
	end)
end

function UpdateOwnDisplay(arg_358_0, arg_358_1)
	local var_358_0, var_358_1 = arg_358_1:getOwnedCount()

	setActive(arg_358_0, var_358_1 and var_358_0 > 0)

	if var_358_1 and var_358_0 > 0 then
		setText(arg_358_0:Find("label"), i18n("word_own1"))
		setText(arg_358_0:Find("Text"), var_358_0)
	end
end

function Damp(arg_359_0, arg_359_1, arg_359_2)
	arg_359_1 = Mathf.Max(1, arg_359_1)

	local var_359_0 = Mathf.Epsilon

	if arg_359_1 < var_359_0 or var_359_0 > Mathf.Abs(arg_359_0) then
		return arg_359_0
	end

	if arg_359_2 < var_359_0 then
		return 0
	end

	local var_359_1 = -4.605170186

	return arg_359_0 * (1 - Mathf.Exp(var_359_1 * arg_359_2 / arg_359_1))
end

function checkCullResume(arg_360_0, arg_360_1)
	if arg_360_1 or not ReflectionHelp.RefCallMethodEx(typeof("UnityEngine.CanvasRenderer"), "GetMaterial", GetComponent(arg_360_0, "CanvasRenderer"), {
		typeof("System.Int32")
	}, {
		0
	}) then
		local var_360_0 = arg_360_0:GetComponentsInChildren(typeof(var_0_0.UI.Graphic)):ToTable()

		for iter_360_0, iter_360_1 in ipairs(var_360_0) do
			iter_360_1:SetVerticesDirty()
		end

		return false
	end

	return true
end

function parseEquipCode(arg_361_0)
	local var_361_0 = {}

	if arg_361_0 and arg_361_0 ~= "" then
		local var_361_1 = base64.dec(arg_361_0)

		var_361_0 = string.split(var_361_1, "/")
		var_361_0[5], var_361_0[6] = unpack(string.split(var_361_0[5], "\\"))

		if #var_361_0 < 6 or arg_361_0 ~= base64.enc(table.concat({
			table.concat(underscore.first(var_361_0, 5), "/"),
			var_361_0[6]
		}, "\\")) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_illegal"))

			var_361_0 = {}
		end
	end

	for iter_361_0 = 1, 6 do
		var_361_0[iter_361_0] = var_361_0[iter_361_0] and tonumber(var_361_0[iter_361_0], 32) or 0
	end

	return var_361_0
end

function buildEquipCode(arg_362_0)
	local var_362_0 = underscore.map(arg_362_0:getAllEquipments(), function(arg_363_0)
		return ConversionBase(32, arg_363_0 and arg_363_0.id or 0)
	end)
	local var_362_1 = {
		table.concat(var_362_0, "/"),
		ConversionBase(32, checkExist(arg_362_0:GetSpWeapon(), {
			"id"
		}) or 0)
	}

	return base64.enc(table.concat(var_362_1, "\\"))
end

function buildEquipAndSpCode(arg_364_0, arg_364_1)
	local var_364_0 = underscore.map(arg_364_0, function(arg_365_0)
		return ConversionBase(32, arg_365_0 and arg_365_0.id or 0)
	end)
	local var_364_1 = {
		table.concat(var_364_0, "/"),
		ConversionBase(32, checkExist(arg_364_1, {
			"id"
		}) or 0)
	}

	return base64.enc(table.concat(var_364_1, "\\"))
end

function setDirectorSpeed(arg_366_0, arg_366_1)
	GetComponent(arg_366_0, typeof(TimelineSpeed)):SetTimelineSpeed(arg_366_1)
end

function setDefaultZeroMetatable(arg_367_0)
	return setmetatable(arg_367_0, {
		__index = function(arg_368_0, arg_368_1)
			if rawget(arg_368_0, arg_368_1) == nil then
				arg_368_0[arg_368_1] = 0
			end

			return arg_368_0[arg_368_1]
		end
	})
end

function checkABExist(arg_369_0)
	if EDITOR_TOOL then
		return ResourceMgr.Inst:AssetExist(arg_369_0)
	else
		return PathMgr.FileExists(PathMgr.getAssetBundle(arg_369_0))
	end
end

function compareNumber(arg_370_0, arg_370_1, arg_370_2)
	return switch(arg_370_1, {
		[">"] = function()
			return arg_370_0 > arg_370_2
		end,
		[">="] = function()
			return arg_370_0 >= arg_370_2
		end,
		["="] = function()
			return arg_370_0 == arg_370_2
		end,
		["<"] = function()
			return arg_370_0 < arg_370_2
		end,
		["<="] = function()
			return arg_370_0 <= arg_370_2
		end
	})
end

function ArabicToRoman(arg_376_0)
	local var_376_0 = {
		{
			1000,
			"M"
		},
		{
			900,
			"CM"
		},
		{
			500,
			"D"
		},
		{
			400,
			"CD"
		},
		{
			100,
			"C"
		},
		{
			90,
			"XC"
		},
		{
			50,
			"L"
		},
		{
			40,
			"XL"
		},
		{
			10,
			"X"
		},
		{
			9,
			"IX"
		},
		{
			5,
			"V"
		},
		{
			4,
			"IV"
		},
		{
			1,
			"I"
		}
	}

	local function var_376_1(arg_377_0, arg_377_1)
		return select(2, arg_377_0:gsub(arg_377_1, ""))
	end

	local var_376_2 = ""

	while arg_376_0 > 0 do
		for iter_376_0, iter_376_1 in pairs(var_376_0) do
			local var_376_3 = iter_376_1[2]
			local var_376_4 = iter_376_1[1]

			while var_376_4 <= arg_376_0 do
				var_376_2 = var_376_2 .. var_376_3
				arg_376_0 = arg_376_0 - var_376_4
			end
		end
	end

	if arg_376_0 > 10000 then
		local var_376_5 = var_376_1(var_376_2, "M")

		var_376_2 = "M*" .. var_376_5 .. " " .. var_376_2
	end

	return var_376_2
end

function stringInset(arg_378_0, ...)
	for iter_378_0, iter_378_1 in ipairs({
		...
	}) do
		arg_378_0 = string.gsub(arg_378_0, "$" .. iter_378_0, iter_378_1)
	end

	return arg_378_0
end

function StringStartsWith(arg_379_0, arg_379_1)
	return string.sub(arg_379_0, 1, string.len(arg_379_1)) == arg_379_1
end

function GetActTimeDesc(arg_380_0, arg_380_1, arg_380_2, arg_380_3, arg_380_4, arg_380_5, arg_380_6, arg_380_7, arg_380_8)
	if arg_380_0 then
		arg_380_1 = false
	end

	if arg_380_1 then
		return i18n("act_remaster_time_desc", arg_380_2, arg_380_3, arg_380_4, arg_380_5)
	else
		local var_380_0 = arg_380_6
		local var_380_1 = arg_380_7
		local var_380_2 = arg_380_8
		local var_380_3 = var_380_0
		local var_380_4 = var_380_1
		local var_380_5 = var_380_2

		if var_380_0 == "23" and var_380_1 == "59" and var_380_2 == "59" then
			var_380_3 = "24"

			local var_380_6 = "0"
			local var_380_7 = "0"
		end

		if arg_380_0 then
			if var_380_0 == "00" and var_380_1 == "00" and var_380_2 == "00" then
				return i18n("act_remaster_time_desc_with_hours_without_ch", arg_380_2, arg_380_3, arg_380_4, arg_380_5 - 1, "23", "59", "59")
			else
				return i18n("act_remaster_time_desc_with_hours_without_ch", arg_380_2, arg_380_3, arg_380_4, arg_380_5, var_380_0, var_380_1, var_380_2)
			end
		else
			return i18n("act_remaster_time_desc_with_hours", arg_380_2, arg_380_3, arg_380_4, arg_380_5, var_380_3)
		end
	end
end

function addSubLayer(arg_381_0, arg_381_1, arg_381_2, arg_381_3, arg_381_4)
	if arg_381_2 then
		while arg_381_1.parent do
			arg_381_1 = arg_381_1.parent
		end
	end

	local var_381_0 = {
		parentContext = arg_381_1,
		context = arg_381_0,
		callback = arg_381_3
	}

	var_381_0 = arg_381_4 and table.merge(var_381_0, arg_381_4) or var_381_0

	pg.m02:sendNotification(GAME.LOAD_LAYERS, var_381_0)
end

function PackIntToString(arg_382_0, arg_382_1)
	return tostring(arg_382_0) .. "," .. tostring(arg_382_1)
end

function UnpackIntFromString(arg_383_0)
	local var_383_0, var_383_1 = string.match(arg_383_0, "(%-?%d+),(%-?%d+)")

	return tonumber(var_383_0), tonumber(var_383_1)
end

function getRandomIdxByWeights(arg_384_0)
	local var_384_0 = 0

	for iter_384_0, iter_384_1 in ipairs(arg_384_0) do
		var_384_0 = var_384_0 + iter_384_1
	end

	assert(var_384_0 ~= 0, "总权重为0")

	local var_384_1 = math.random(1, var_384_0)
	local var_384_2 = 0

	for iter_384_2, iter_384_3 in ipairs(arg_384_0) do
		var_384_2 = var_384_2 + iter_384_3

		if var_384_1 <= var_384_2 then
			return iter_384_2
		end
	end

	return #arg_384_0
end
