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

function LoadAny(arg_12_0, arg_12_1, arg_12_2)
	arg_12_0 = string.lower(arg_12_0)
	arg_12_1 = arg_12_1 or ""
	arg_12_0, arg_12_1 = HXSet.autoHxShiftPath(arg_12_0, arg_12_1)

	return pg.PoolMgr.GetInstance():LoadPoolAsset(arg_12_0, arg_12_1, arg_12_2)
end

function LoadAnyAsync(arg_13_0, arg_13_1, arg_13_2, arg_13_3)
	arg_13_0 = string.lower(arg_13_0)
	arg_13_1 = arg_13_1 or ""
	arg_13_0, arg_13_1 = HXSet.autoHxShiftPath(arg_13_0, arg_13_1)

	pg.PoolMgr.GetInstance():LoadPoolAssetAsync(arg_13_0, arg_13_1, arg_13_2, arg_13_3)
end

function LoadSprite(arg_14_0, arg_14_1)
	arg_14_0 = string.lower(arg_14_0)
	arg_14_1 = arg_14_1 or ""
	arg_14_0, arg_14_1 = HXSet.autoHxShiftPath(arg_14_0, arg_14_1)

	return pg.PoolMgr.GetInstance():LoadPoolAsset(arg_14_0, arg_14_1, typeof(Sprite))
end

function LoadSpriteAsync(arg_15_0, arg_15_1, arg_15_2)
	arg_15_0 = string.lower(arg_15_0)
	arg_15_1 = arg_15_1 or ""
	arg_15_0, arg_15_1 = HXSet.autoHxShiftPath(arg_15_0, arg_15_1)

	pg.PoolMgr.GetInstance():LoadPoolAssetAsync(arg_15_0, arg_15_1, typeof(Sprite), arg_15_2)
end

local var_0_1 = {}

function LoadImageSpriteAsync(arg_16_0, arg_16_1, arg_16_2, arg_16_3)
	local var_16_0 = arg_16_2:GetComponent(typeof(Image))

	var_16_0.enabled = false
	var_0_1[var_16_0] = arg_16_0

	LoadSpriteAsync(arg_16_0, arg_16_1, function(arg_17_0)
		if IsNil(var_16_0) or var_0_1[var_16_0] ~= arg_16_0 then
			return
		end

		var_0_1[var_16_0] = nil
		var_16_0.enabled = true
		var_16_0.sprite = arg_17_0

		if arg_16_3 then
			var_16_0:SetNativeSize()
		end
	end)
end

function GetImageSpriteFromAtlasAsync(arg_18_0, arg_18_1, arg_18_2, arg_18_3)
	arg_18_0, arg_18_1 = HXSet.autoHxShiftPath(arg_18_0, arg_18_1)

	local var_18_0 = arg_18_2:GetComponent(typeof(Image))

	var_18_0.enabled = false
	var_0_1[var_18_0] = arg_18_0 .. arg_18_1

	LoadSpriteAsync(arg_18_0, arg_18_1, function(arg_19_0)
		if not IsNil(var_18_0) and var_0_1[var_18_0] == arg_18_0 .. arg_18_1 then
			var_0_1[var_18_0] = nil
			var_18_0.enabled = true
			var_18_0.sprite = arg_19_0

			if arg_18_3 then
				var_18_0:SetNativeSize()
			end
		end
	end)
end

function SetAction(arg_20_0, arg_20_1, arg_20_2)
	local var_20_0 = GetComponent(arg_20_0, "SkeletonAnimation").AnimationState

	var_20_0:SetAnimation(0, arg_20_1, defaultValue(arg_20_2, true))
	var_20_0:Update(Time.deltaTime)
end

function SetActionCallback(arg_21_0, arg_21_1)
	GetOrAddComponent(arg_21_0, typeof(SpineAnimUI)):SetActionCallBack(arg_21_1)
end

function emojiText(arg_22_0, arg_22_1)
	local var_22_0 = GetComponent(arg_22_0, "TextMesh")
	local var_22_1 = GetComponent(arg_22_0, "MeshRenderer")
	local var_22_2 = Shader.Find("UI/Unlit/Transparent")
	local var_22_3 = var_22_1.materials
	local var_22_4 = {
		var_22_3[0]
	}
	local var_22_5 = {}
	local var_22_6 = 0
	local var_22_7 = {}
	local var_22_8 = string.gsub(arg_22_1, "#(%d+)#", function(arg_23_0)
		if not var_22_5[arg_23_0] then
			var_22_6 = var_22_6 + 1
			var_22_7["emoji" .. arg_23_0] = Material.New(var_22_2)

			table.insert(var_22_4, mat)

			var_22_5[arg_23_0] = var_22_6

			local var_23_0 = var_22_6
		end

		return "<quad material=" .. var_22_6 .. " />"
	end)
	local var_22_9 = AssetBundleHelper.LoadManyAssets("emojis", underscore.keys(var_22_7))

	for iter_22_0, iter_22_1 in ipairs(underscore.keys(var_22_7)) do
		var_22_7[iter_22_1].mainTexture = var_22_9[iter_22_0]
	end

	var_22_0.text = var_22_8
	var_22_1.materials = var_22_4
end

function setPaintingImg(arg_24_0, arg_24_1)
	local var_24_0 = LoadSprite("painting/" .. arg_24_1) or LoadSprite("painting/unknown")

	setImageSprite(arg_24_0, var_24_0)
	resetAspectRatio(arg_24_0)
end

local var_0_2 = {}
local var_0_3 = {
	pifu = "skin_card_shift",
	biandui = "formation_shift"
}

function checkCullResume(arg_25_0, arg_25_1)
	if IsNil(arg_25_0) then
		return true
	end

	local var_25_0 = arg_25_1

	if not var_25_0 then
		local var_25_1 = GetComponent(arg_25_0, "CanvasRenderer")

		var_25_0 = not IsNil(var_25_1) and not ReflectionHelp.RefCallMethodEx(typeof("UnityEngine.CanvasRenderer"), "GetMaterial", var_25_1, {
			typeof("System.Int32")
		}, {
			0
		})
	end

	if var_25_0 then
		local var_25_2 = arg_25_0:GetComponentsInChildren(typeof(var_0_0.UI.Graphic)):ToTable()

		for iter_25_0, iter_25_1 in ipairs(var_25_2) do
			iter_25_1:SetAllDirty()
		end

		return false
	end

	return true
end

function PaintingShiftTransform(arg_26_0, arg_26_1, arg_26_2)
	local var_26_0 = arg_26_0.parent:GetComponent(typeof(RectTransform))
	local var_26_1 = var_0_3[arg_26_1]

	if var_26_1 ~= nil and arg_26_2 ~= nil then
		local var_26_2 = pg.ship_skin_newmainui_shift[arg_26_2.skinID]

		if var_26_2 then
			local var_26_3 = var_26_2[var_26_1]

			var_26_0.localEulerAngles = Vector3(0, 0, var_26_3[5] and var_26_3[5] or 0)

			return
		end
	end

	var_26_0.localEulerAngles = Vector3(0, 0, 0)
end

function checkPaintingPrefab(arg_27_0, arg_27_1, arg_27_2, arg_27_3, arg_27_4)
	local var_27_0 = findTF(arg_27_0, "fitter")

	assert(var_27_0, "请添加子物体fitter")
	removeAllChildren(var_27_0)

	local var_27_1 = GetOrAddComponent(var_27_0, "PaintingScaler")

	var_27_1.FrameName = arg_27_2 or ""
	var_27_1.Tween = 1

	local var_27_2 = arg_27_4 or "painting/"
	local var_27_3 = arg_27_1

	if not arg_27_3 and checkABExist(var_27_2 .. arg_27_1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. arg_27_1, 0) ~= 0 then
		arg_27_1 = arg_27_1 .. "_n"
	end

	return var_27_0, arg_27_1, var_27_3, var_27_2
end

function onLoadedPaintingPrefab(arg_28_0, arg_28_1, arg_28_2)
	setParent(arg_28_0, arg_28_1, false)

	local var_28_0 = findTF(arg_28_0, "Touch")

	if not IsNil(var_28_0) then
		setActive(var_28_0, false)
	end

	local var_28_1 = findTF(arg_28_0, "Drag")

	if not IsNil(var_28_1) then
		setActive(var_28_1, false)
	end

	local var_28_2 = findTF(arg_28_0, "hx")

	if not IsNil(var_28_2) then
		setActive(var_28_2, HXSet.isHx())
	end

	ShipExpressionHelper.SetExpression(arg_28_0, arg_28_2)
end

function setColorCount(arg_29_0, arg_29_1, arg_29_2)
	setText(arg_29_0, string.format(arg_29_1 < arg_29_2 and "<color=" .. COLOR_RED .. ">%d</color>/%d" or "%d/%d", arg_29_1, arg_29_2))
end

function customColorCount(arg_30_0, arg_30_1, arg_30_2, arg_30_3, arg_30_4)
	arg_30_0.text = _customColorCount(arg_30_1, arg_30_2, arg_30_3, arg_30_4)
end

function _customColorCount(arg_31_0, arg_31_1, arg_31_2, arg_31_3)
	local var_31_0 = arg_31_0 < arg_31_1 and arg_31_3 or arg_31_2

	return string.format("<color=" .. var_31_0 .. ">%d</color>/%d" or "%d/%d", arg_31_0, arg_31_1)
end

function setColorStr(arg_32_0, arg_32_1)
	return "<color=" .. arg_32_1 .. ">" .. arg_32_0 .. "</color>"
end

function setSizeStr(arg_33_0, arg_33_1)
	local var_33_0, var_33_1 = string.gsub(arg_33_0, "[<]size=%d+[>]", "<size=" .. arg_33_1 .. ">")

	if var_33_1 == 0 then
		var_33_0 = "<size=" .. arg_33_1 .. ">" .. var_33_0 .. "</size>"
	end

	return var_33_0
end

function getBgm(arg_34_0, arg_34_1)
	local var_34_0 = pg.voice_bgm[arg_34_0]

	if pg.CriMgr.GetInstance():IsDefaultBGM() then
		return var_34_0 and var_34_0.default_bgm or nil
	elseif var_34_0 then
		if var_34_0.special_bgm and type(var_34_0.special_bgm) == "table" and #var_34_0.special_bgm > 0 and _.all(var_34_0.special_bgm, function(arg_35_0)
			return type(arg_35_0) == "table" and #arg_35_0 > 2 and type(arg_35_0[2]) == "number"
		end) then
			local var_34_1 = Clone(var_34_0.special_bgm)

			table.sort(var_34_1, function(arg_36_0, arg_36_1)
				return arg_36_0[2] > arg_36_1[2]
			end)

			local var_34_2 = ""

			_.each(var_34_1, function(arg_37_0)
				if var_34_2 ~= "" then
					return
				end

				local var_37_0 = arg_37_0[1]
				local var_37_1 = arg_37_0[3]

				switch(var_37_0, {
					function()
						local var_38_0 = var_37_1[1]
						local var_38_1 = var_37_1[2]

						if #var_38_0 == 1 then
							if var_38_0[1] ~= "always" then
								return
							end
						elseif not pg.TimeMgr.GetInstance():inTime(var_38_0) then
							return
						end

						_.each(var_38_1, function(arg_39_0)
							if var_34_2 ~= "" then
								return
							end

							if #arg_39_0 == 2 and pg.TimeMgr.GetInstance():inPeriod(arg_39_0[1]) then
								var_34_2 = arg_39_0[2]
							elseif #arg_39_0 == 3 and pg.TimeMgr.GetInstance():inPeriod(arg_39_0[1], arg_39_0[2]) then
								var_34_2 = arg_39_0[3]
							end
						end)
					end,
					function()
						local var_40_0 = false
						local var_40_1 = ""

						_.each(var_37_1, function(arg_41_0)
							if #arg_41_0 ~= 2 or var_40_0 then
								return
							end

							if pg.NewStoryMgr.GetInstance():IsPlayed(arg_41_0[1]) then
								var_34_2 = arg_41_0[2]

								if var_34_2 ~= "" then
									var_40_1 = var_34_2
								else
									var_34_2 = var_40_1
								end
							else
								var_40_0 = true
							end
						end)
					end,
					function()
						if not arg_34_1 then
							return
						end

						_.each(var_37_1, function(arg_43_0)
							if #arg_43_0 == 2 and arg_43_0[1] == arg_34_1 then
								var_34_2 = arg_43_0[2]

								return
							end
						end)
					end
				})
			end)

			return var_34_2 ~= "" and var_34_2 or var_34_0.bgm
		else
			return var_34_0 and var_34_0.bgm or nil
		end
	else
		return nil
	end
end

function playStory(arg_44_0, arg_44_1)
	pg.NewStoryMgr.GetInstance():Play(arg_44_0, arg_44_1)
end

function errorMessage(arg_45_0)
	local var_45_0 = ERROR_MESSAGE[arg_45_0]

	if var_45_0 == nil then
		var_45_0 = ERROR_MESSAGE[9999] .. ":" .. arg_45_0
	end

	return var_45_0
end

function errorTip(arg_46_0, arg_46_1, ...)
	local var_46_0 = pg.gametip[arg_46_0 .. "_error"]
	local var_46_1

	if var_46_0 then
		var_46_1 = var_46_0.tip
	else
		var_46_1 = pg.gametip.common_error.tip
	end

	local var_46_2 = arg_46_0 .. "_error_" .. arg_46_1

	if pg.gametip[var_46_2] then
		local var_46_3 = i18n(var_46_2, ...)

		return var_46_1 .. var_46_3
	else
		local var_46_4 = "common_error_" .. arg_46_1

		if pg.gametip[var_46_4] then
			local var_46_5 = i18n(var_46_4, ...)

			return var_46_1 .. var_46_5
		else
			local var_46_6 = errorMessage(arg_46_1)

			return var_46_1 .. arg_46_1 .. ":" .. var_46_6
		end
	end
end

function colorNumber(arg_47_0, arg_47_1)
	local var_47_0 = "@COLOR_SCOPE"
	local var_47_1 = {}

	arg_47_0 = string.gsub(arg_47_0, "<color=#%x+>", function(arg_48_0)
		table.insert(var_47_1, arg_48_0)

		return var_47_0
	end)
	arg_47_0 = string.gsub(arg_47_0, "%d+%.?%d*%%*", function(arg_49_0)
		return "<color=" .. arg_47_1 .. ">" .. arg_49_0 .. "</color>"
	end)

	if #var_47_1 > 0 then
		local var_47_2 = 0

		return (string.gsub(arg_47_0, var_47_0, function(arg_50_0)
			var_47_2 = var_47_2 + 1

			return var_47_1[var_47_2]
		end))
	else
		return arg_47_0
	end
end

function getBounds(arg_51_0)
	local var_51_0 = LuaHelper.GetWorldCorners(rtf(arg_51_0))
	local var_51_1 = Bounds.New(var_51_0[0], Vector3.zero)

	var_51_1:Encapsulate(var_51_0[2])

	return var_51_1
end

local function var_0_4(arg_52_0, arg_52_1)
	arg_52_0.localScale = Vector3.one
	arg_52_0.anchorMin = Vector2.zero
	arg_52_0.anchorMax = Vector2.one
	arg_52_0.offsetMin = Vector2(arg_52_1[1], arg_52_1[2])
	arg_52_0.offsetMax = Vector2(-arg_52_1[3], -arg_52_1[4])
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

function setFrame(arg_53_0, arg_53_1, arg_53_2)
	arg_53_1 = tostring(arg_53_1)

	local var_53_0, var_53_1 = unpack((string.split(arg_53_1, "_")))

	if var_53_1 or tonumber(var_53_0) > 5 then
		arg_53_2 = arg_53_2 or "frame" .. arg_53_1
	end

	GetImageSpriteFromAtlasAsync("weaponframes", "frame", arg_53_0)

	local var_53_2 = arg_53_2 and Color.white or Color.NewHex(ItemRarity.Rarity2FrameHexColor(var_53_0 and tonumber(var_53_0) or ItemRarity.Gray))

	setImageColor(arg_53_0, var_53_2)

	local var_53_3 = findTF(arg_53_0, "specialFrame")

	if arg_53_2 then
		if var_53_3 then
			setActive(var_53_3, true)
		else
			var_53_3 = cloneTplTo(arg_53_0, arg_53_0, "specialFrame")

			removeAllChildren(var_53_3)
		end

		var_0_4(var_53_3, var_0_5[arg_53_2] or var_0_5.other)
		GetImageSpriteFromAtlasAsync("weaponframes", arg_53_2, var_53_3)
	elseif var_53_3 then
		setActive(var_53_3, false)
	end
end

local var_0_7 = setmetatable({}, {
	__mode = "k"
})

function setIconColorful(arg_54_0, arg_54_1, arg_54_2, arg_54_3)
	arg_54_3 = arg_54_3 or {
		[ItemRarity.SSR] = {
			name = "IconColorful",
			active = function(arg_55_0, arg_55_1)
				return not arg_55_1.noIconColorful and arg_55_0 == ItemRarity.SSR
			end
		}
	}

	local var_54_0 = findTF(arg_54_0, "icon_bg/frame")

	var_0_7[var_54_0] = var_0_7[var_54_0] or {}

	local var_54_1 = var_0_7[var_54_0]

	for iter_54_0, iter_54_1 in pairs(arg_54_3) do
		local var_54_2 = iter_54_1.name
		local var_54_3 = iter_54_1.active(arg_54_1, arg_54_2)

		var_54_1[var_54_2] = var_54_3 and true or false

		local var_54_4 = var_54_0:Find(var_54_2 .. "(Clone)")

		if var_54_4 then
			setActive(var_54_4, var_54_3)
		elseif var_54_3 then
			LoadAnyAsync("ui/" .. var_54_2, "", typeof(GameObject), function(arg_56_0)
				if IsNil(arg_54_0) or var_54_0:Find(var_54_2 .. "(Clone)") then
					Object.Destroy(arg_56_0)
				else
					local var_56_0 = var_0_6[arg_56_0.name] or 999
					local var_56_1 = underscore.range(var_54_0.childCount):chain():map(function(arg_57_0)
						return var_54_0:GetChild(arg_57_0 - 1)
					end):map(function(arg_58_0)
						return var_0_6[arg_58_0.name] or 0
					end):value()
					local var_56_2 = 0

					for iter_56_0 = #var_56_1, 1, -1 do
						if var_56_0 > var_56_1[iter_56_0] then
							var_56_2 = iter_56_0

							break
						end
					end

					setParent(arg_56_0, var_54_0)
					tf(arg_56_0):SetSiblingIndex(var_56_2)

					local var_56_3 = var_0_7[var_54_0]

					setActive(arg_56_0, var_56_3 ~= nil and var_56_3[var_54_2] == true)
				end
			end)
		end
	end
end

function setIconStars(arg_59_0, arg_59_1, arg_59_2)
	local var_59_0 = findTF(arg_59_0, "icon_bg/startpl")
	local var_59_1 = findTF(arg_59_0, "icon_bg/stars")

	if var_59_1 and var_59_0 then
		setActive(var_59_1, false)
		setActive(var_59_0, false)
	end

	if not var_59_1 or not arg_59_1 then
		return
	end

	for iter_59_0 = 1, math.max(arg_59_2, var_59_1.childCount) do
		setActive(iter_59_0 > var_59_1.childCount and cloneTplTo(var_59_0, var_59_1) or var_59_1:GetChild(iter_59_0 - 1), iter_59_0 <= arg_59_2)
	end

	setActive(var_59_1, true)
end

local function var_0_8(arg_60_0, arg_60_1)
	local var_60_0 = findTF(arg_60_0, "icon_bg/slv")

	if not IsNil(var_60_0) then
		setActive(var_60_0, arg_60_1 > 0)
		setText(findTF(var_60_0, "Text"), arg_60_1)
	end
end

function setIconName(arg_61_0, arg_61_1, arg_61_2)
	local var_61_0 = findTF(arg_61_0, "name")

	if not IsNil(var_61_0) then
		setText(var_61_0, arg_61_1)
		setTextAlpha(var_61_0, (arg_61_2.hideName or arg_61_2.anonymous) and 0 or 1)
	end
end

function setIconCount(arg_62_0, arg_62_1)
	local var_62_0 = findTF(arg_62_0, "icon_bg/count")

	if not IsNil(var_62_0) then
		setText(var_62_0, arg_62_1 and (type(arg_62_1) ~= "number" or arg_62_1 > 0) and arg_62_1 or "")
	end
end

function updateEquipment(arg_63_0, arg_63_1, arg_63_2)
	arg_63_2 = arg_63_2 or {}

	assert(arg_63_1, "equipmentVo can not be nil.")

	local var_63_0 = EquipmentRarity.Rarity2Print(arg_63_1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_63_0, findTF(arg_63_0, "icon_bg"))
	setFrame(findTF(arg_63_0, "icon_bg/frame"), var_63_0)

	local var_63_1 = findTF(arg_63_0, "icon_bg/icon")

	var_0_4(var_63_1, {
		16,
		16,
		16,
		16
	})
	GetImageSpriteFromAtlasAsync("equips/" .. arg_63_1:getConfig("icon"), "", var_63_1)
	setIconStars(arg_63_0, true, arg_63_1:getConfig("rarity"))
	var_0_8(arg_63_0, arg_63_1:getConfig("level") - 1)
	setIconName(arg_63_0, arg_63_1:getConfig("name"), arg_63_2)
	setIconCount(arg_63_0, arg_63_1.count)
	setIconColorful(arg_63_0, arg_63_1:getConfig("rarity") - 1, arg_63_2)
end

function updateItem(arg_64_0, arg_64_1, arg_64_2)
	arg_64_2 = arg_64_2 or {}

	local var_64_0 = ItemRarity.Rarity2Print(arg_64_1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_64_0, findTF(arg_64_0, "icon_bg"))

	local var_64_1

	if arg_64_1:getConfig("type") == 9 then
		var_64_1 = "frame_design"
	elseif arg_64_1:getConfig("type") == 100 then
		var_64_1 = "frame_dorm"
	elseif arg_64_1.id == 44004 then
		var_64_1 = "frame8_1"
	elseif arg_64_2.frame then
		var_64_1 = arg_64_2.frame
	end

	setFrame(findTF(arg_64_0, "icon_bg/frame"), var_64_0, var_64_1)

	local var_64_2 = findTF(arg_64_0, "icon_bg/icon")
	local var_64_3 = arg_64_1.icon or arg_64_1:getConfig("icon")

	if arg_64_1:getConfig("type") == Item.LOVE_LETTER_TYPE then
		assert(arg_64_1.extra, "without extra data")

		var_64_3 = "SquareIcon/" .. ShipGroup.getDefaultSkin(arg_64_1.extra).painting
	end

	GetImageSpriteFromAtlasAsync(var_64_3, "", var_64_2)
	setIconStars(arg_64_0, false)
	setIconName(arg_64_0, arg_64_1:getName(), arg_64_2)
	setIconColorful(arg_64_0, arg_64_1:getConfig("rarity"), arg_64_2)
end

function updateIslandUnlock(arg_65_0, arg_65_1)
	local var_65_0 = arg_65_1:getConfigTable().cmd_icon

	setIslandRarityFrame(arg_65_0, arg_65_1)
	setActive(findTF(arg_65_0, "icon_bg/count_bg"), false)
	GetImageSpriteFromAtlasAsync("island/" .. var_65_0, "", findTF(arg_65_0, "icon_bg/icon"))
	setIconName(arg_65_0, "", {})
end

function updateIslandInvitation(arg_66_0, arg_66_1)
	local var_66_0 = pg.island_chara_template[arg_66_1.id].invite_item
	local var_66_1 = pg.island_item_data_template[var_66_0].icon

	setIslandRarityFrame(arg_66_0, arg_66_1)
	setActive(findTF(arg_66_0, "icon_bg/count_bg"), arg_66_1.count > 0)
	setText(findTF(arg_66_0, "icon_bg/count_bg/count"), arg_66_1.count)
	GetImageSpriteFromAtlasAsync("island/" .. var_66_1, "", findTF(arg_66_0, "icon_bg/icon"))
	setIconName(arg_66_0, "", {})
end

function updateIslandItem(arg_67_0, arg_67_1)
	local var_67_0 = arg_67_1:getConfigTable().icon
	local var_67_1 = arg_67_1:getConfigTable().name

	setIslandRarityFrame(arg_67_0, arg_67_1)
	setActive(findTF(arg_67_0, "icon_bg/count_bg"), arg_67_1.count > 0)
	setText(findTF(arg_67_0, "icon_bg/count_bg/count"), arg_67_1.count)
	GetImageSpriteFromAtlasAsync("island/" .. var_67_0, "", findTF(arg_67_0, "icon_bg/icon"))
	setIconName(arg_67_0, var_67_1, {})
end

function updateIslandFurniture(arg_68_0, arg_68_1)
	local var_68_0 = arg_68_1:getConfigTable().rarity
	local var_68_1 = arg_68_1:getConfigTable().icon
	local var_68_2 = arg_68_1:getConfigTable().name

	setIslandRarityFrame(arg_68_0, arg_68_1)
	setActive(findTF(arg_68_0, "icon_bg/count_bg"), arg_68_1.count > 0)
	setText(findTF(arg_68_0, "icon_bg/count_bg/count"), arg_68_1.count)
	GetImageSpriteFromAtlasAsync("island/IslandFurnitureIcon/" .. var_68_1, "", findTF(arg_68_0, "icon_bg/icon"))
	setIconName(arg_68_0, var_68_2, {})
end

function updateDefaultIconTpl(arg_69_0, arg_69_1, arg_69_2)
	arg_69_2 = arg_69_2 or {}

	local var_69_0 = arg_69_1:getDropRarity()
	local var_69_1 = ItemRarity.Rarity2Print(var_69_0)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_69_1, arg_69_0:Find("icon_bg"))
	setFrame(arg_69_0:Find("icon_bg/frame"), var_69_1)

	local var_69_2 = arg_69_0:Find("icon_bg/icon")

	for iter_69_0, iter_69_1 in ipairs({
		arg_69_1:getIcon(),
		arg_69_1:getDefaultIcon()
	}) do
		if noEmptyStr(iter_69_1) and checkABExist(iter_69_1) then
			GetImageSpriteFromAtlasAsync(iter_69_1, "", var_69_2)

			break
		end
	end

	setIconStars(arg_69_0, false)
	setIconName(arg_69_0, arg_69_1:getName(), arg_69_2)
	setIconColorful(arg_69_0, var_69_0, arg_69_2)
end

function updateIslandDefaultIconTpl(arg_70_0, arg_70_1, arg_70_2)
	GetImageSpriteFromAtlasAsync(arg_70_1:getIcon(), "", findTF(arg_70_0, "icon_bg/icon"))
	setActive(findTF(arg_70_0, "icon_bg/count_bg"), arg_70_1.count > 0)
	setText(findTF(arg_70_0, "icon_bg/count_bg/count"), arg_70_1.count)
	setIconName(arg_70_0, arg_70_1:getName(), {})
	setIslandRarityFrame(arg_70_0, arg_70_1)
end

function setIslandRarityFrame(arg_71_0, arg_71_1)
	local var_71_0 = arg_71_1:getIslandRarity()
	local var_71_1 = IslandItemRarity.Rarity2FrameName(var_71_0)

	GetImageSpriteFromAtlasAsync("island/islandframe", var_71_1, findTF(arg_71_0, "icon_bg"))

	if not IsNil(findTF(arg_71_0, "icon_bg/frame")) then
		GetImageSpriteFromAtlasAsync("island/islandframe", var_71_1, findTF(arg_71_0, "icon_bg/frame"))
	end
end

function getIslandSeasonPtInfo()
	local var_72_0 = pg.island_set.season_pt_show.key_value_int
	local var_72_1 = pg.island_item_data_template[var_72_0]

	return {
		name = var_72_1.name,
		icon = var_72_1.icon
	}
end

function updateIslandSeasonPt(arg_73_0, arg_73_1)
	local var_73_0 = Drop.New({
		type = DROP_TYPE_ISLAND_ITEM,
		id = pg.island_set.season_pt_show.key_value_int,
		count = arg_73_1.count
	})

	updateIslandItem(arg_73_0, var_73_0)
end

function updateIslandCardDiy(arg_74_0, arg_74_1)
	GetImageSpriteFromAtlasAsync(arg_74_1:getIcon(), "", findTF(arg_74_0, "icon_bg/icon"))
	setActive(findTF(arg_74_0, "icon_bg/count_bg"), arg_74_1.count > 0)
	setText(findTF(arg_74_0, "icon_bg/count_bg/count"), arg_74_1.count)
	setIconName(arg_74_0, arg_74_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_74_0, arg_74_1)
end

function updateIslandSpeedupTicket(arg_75_0, arg_75_1)
	local var_75_0 = arg_75_1:getConfigTable().icon

	GetImageSpriteFromAtlasAsync("island/" .. var_75_0, "", findTF(arg_75_0, "icon_bg/icon"))
	setActive(findTF(arg_75_0, "icon_bg/count_bg"), arg_75_1.count > 0)
	setText(findTF(arg_75_0, "icon_bg/count_bg/count"), arg_75_1.count)
	setIconName(arg_75_0, arg_75_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_75_0, arg_75_1)
end

function updateIslandSkin(arg_76_0, arg_76_1)
	local var_76_0 = arg_76_1:getConfigTable().icon

	GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. var_76_0, "", findTF(arg_76_0, "icon_bg/icon"))
	setActive(findTF(arg_76_0, "icon_bg/count_bg"), arg_76_1.count > 0)
	setText(findTF(arg_76_0, "icon_bg/count_bg/count"), arg_76_1.count)
	setIconName(arg_76_0, arg_76_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_76_0, arg_76_1)
end

function updateIslandDress(arg_77_0, arg_77_1)
	local var_77_0 = arg_77_1:getConfigTable().icon

	GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. var_77_0, "", findTF(arg_77_0, "icon_bg/icon"))
	setActive(findTF(arg_77_0, "icon_bg/count_bg"), arg_77_1.count > 0)
	setText(findTF(arg_77_0, "icon_bg/count_bg/count"), arg_77_1.count)
	setIconName(arg_77_0, arg_77_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_77_0, arg_77_1)
end

function updateIslandWatherCollect(arg_78_0, arg_78_1)
	local var_78_0 = arg_78_1:getConfigTable().icon
	local var_78_1 = arg_78_1:getConfigTable().name

	setText(findTF(arg_78_0, "icon_bg/count"), arg_78_1.count)
	GetImageSpriteFromAtlasAsync("island/" .. var_78_0, "", findTF(arg_78_0, "icon_bg/icon"))
	setIconName(arg_78_0, var_78_1, {})
	setIslandRarityFrame(arg_78_0, arg_78_1)
end

function updateWorldItem(arg_79_0, arg_79_1, arg_79_2)
	arg_79_2 = arg_79_2 or {}

	local var_79_0 = ItemRarity.Rarity2Print(arg_79_1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_79_0, findTF(arg_79_0, "icon_bg"))
	setFrame(findTF(arg_79_0, "icon_bg/frame"), var_79_0)

	local var_79_1 = findTF(arg_79_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(arg_79_1.icon or arg_79_1:getConfig("icon"), "", var_79_1)
	setIconStars(arg_79_0, false)
	setIconName(arg_79_0, arg_79_1:getConfig("name"), arg_79_2)

	if arg_79_1.id == 101 then
		originalPrint(" >>>>>>>>>> setting 101")
	end

	setIconColorful(arg_79_0, arg_79_1:getConfig("rarity"), arg_79_2)
end

function updateWorldCollection(arg_80_0, arg_80_1, arg_80_2)
	arg_80_2 = arg_80_2 or {}

	assert(arg_80_1:getConfigTable(), "world_collection_file_template 和 world_collection_record_template 表中找不到配置: " .. arg_80_1.id)

	local var_80_0 = arg_80_1:getDropRarity()
	local var_80_1 = ItemRarity.Rarity2Print(var_80_0)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_80_1, findTF(arg_80_0, "icon_bg"))
	setFrame(findTF(arg_80_0, "icon_bg/frame"), var_80_1)

	local var_80_2 = findTF(arg_80_0, "icon_bg/icon")
	local var_80_3 = WorldCollectionProxy.GetCollectionType(arg_80_1.id) == WorldCollectionProxy.WorldCollectionType.FILE and "shoucangguangdie" or "shoucangjiaojuan"

	GetImageSpriteFromAtlasAsync("props/" .. var_80_3, "", var_80_2)
	setIconStars(arg_80_0, false)
	setIconName(arg_80_0, arg_80_1:getName(), arg_80_2)
	setIconColorful(arg_80_0, var_80_0, arg_80_2)
end

function updateWorldBuff(arg_81_0, arg_81_1, arg_81_2)
	arg_81_2 = arg_81_2 or {}

	local var_81_0 = pg.world_SLGbuff_data[arg_81_1]

	assert(var_81_0, "找不到大世界buff配置: " .. arg_81_1)

	local var_81_1 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_81_1, findTF(arg_81_0, "icon_bg"))
	setFrame(findTF(arg_81_0, "icon_bg/frame"), var_81_1)

	local var_81_2 = findTF(arg_81_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("world/buff/" .. var_81_0.icon, "", var_81_2)

	local var_81_3 = arg_81_0:Find("icon_bg/stars")

	if not IsNil(var_81_3) then
		setActive(var_81_3, false)
	end

	local var_81_4 = findTF(arg_81_0, "name")

	if not IsNil(var_81_4) then
		setText(var_81_4, var_81_0.name)
	end

	local var_81_5 = findTF(arg_81_0, "icon_bg/count")

	if not IsNil(var_81_5) then
		SetActive(var_81_5, false)
	end
end

function updateShip(arg_82_0, arg_82_1, arg_82_2)
	arg_82_2 = arg_82_2 or {}

	local var_82_0 = arg_82_1:rarity2bgPrint()
	local var_82_1 = arg_82_1:getPainting()

	if arg_82_2.anonymous then
		var_82_0 = "1"
		var_82_1 = "unknown"
	end

	if arg_82_2.unknown_small then
		var_82_1 = "unknown_small"
	end

	local var_82_2 = findTF(arg_82_0, "icon_bg/new")

	if var_82_2 then
		if arg_82_2.isSkin then
			setActive(var_82_2, not arg_82_2.isTimeLimit and arg_82_2.isNew)
		else
			setActive(var_82_2, arg_82_1.virgin)
		end
	end

	local var_82_3 = findTF(arg_82_0, "icon_bg/timelimit")

	if var_82_3 then
		setActive(var_82_3, arg_82_2.isTimeLimit)
	end

	local var_82_4 = findTF(arg_82_0, "icon_bg")

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. (arg_82_2.isSkin and "_skin" or var_82_0), var_82_4)

	local var_82_5 = findTF(arg_82_0, "icon_bg/frame")
	local var_82_6

	if arg_82_1.isNpc then
		var_82_6 = "frame_npc"
	elseif arg_82_1:ShowPropose() then
		var_82_6 = "frame_prop"

		if arg_82_1:isMetaShip() then
			var_82_6 = var_82_6 .. "_meta"
		end
	elseif arg_82_2.isSkin then
		var_82_6 = "frame_skin"
	end

	setFrame(var_82_5, var_82_0, var_82_6)

	if arg_82_2.gray then
		setGray(var_82_4, true, true)
	end

	local var_82_7 = findTF(arg_82_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync((arg_82_2.Q and "QIcon/" or "SquareIcon/") .. var_82_1, "", var_82_7)

	local var_82_8 = findTF(arg_82_0, "icon_bg/lv")

	if var_82_8 then
		setActive(var_82_8, not arg_82_1.isNpc)

		if not arg_82_1.isNpc then
			local var_82_9 = findTF(var_82_8, "Text")

			if var_82_9 and arg_82_1.level then
				setText(var_82_9, arg_82_1.level)
			end
		end
	end

	local var_82_10 = findTF(arg_82_0, "ship_type")

	if var_82_10 then
		setActive(var_82_10, true)
		setImageSprite(var_82_10, LoadSprite("shiptype", shipType2print(arg_82_1:getShipType())))
	end

	local var_82_11 = var_82_4:Find("npc")

	if not IsNil(var_82_11) then
		if var_82_2 and go(var_82_2).activeSelf then
			setActive(var_82_11, false)
		else
			setActive(var_82_11, arg_82_1:isActivityNpc())
		end
	end

	local var_82_12 = arg_82_0:Find("group_locked")

	if var_82_12 then
		setActive(var_82_12, not arg_82_2.isSkin and not getProxy(CollectionProxy):getShipGroup(arg_82_1.groupId))
	end

	setIconStars(arg_82_0, arg_82_2.initStar, arg_82_1:getStar())
	setIconName(arg_82_0, arg_82_2.isSkin and arg_82_1:GetSkinConfig().name or arg_82_1:getName(), arg_82_2)
	setIconColorful(arg_82_0, arg_82_2.isSkin and ItemRarity.Gold or arg_82_1:getRarity() - 1, arg_82_2)
end

function updateCommander(arg_83_0, arg_83_1, arg_83_2)
	arg_83_2 = arg_83_2 or {}

	local var_83_0 = arg_83_1:getDropRarity()
	local var_83_1 = ItemRarity.Rarity2Print(var_83_0)
	local var_83_2 = arg_83_1:getConfig("painting")

	if arg_83_2.anonymous then
		var_83_1 = 1
		var_83_2 = "unknown"
	end

	local var_83_3 = findTF(arg_83_0, "icon_bg")

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_83_1, var_83_3)

	local var_83_4 = findTF(arg_83_0, "icon_bg/frame")

	setFrame(var_83_4, var_83_1)

	if arg_83_2.gray then
		setGray(var_83_3, true, true)
	end

	local var_83_5 = findTF(arg_83_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("CommanderIcon/" .. var_83_2, "", var_83_5)
	setIconStars(arg_83_0, arg_83_2.initStar, 0)
	setIconName(arg_83_0, arg_83_1:getName(), arg_83_2)
end

function updateStrategy(arg_84_0, arg_84_1, arg_84_2)
	arg_84_2 = arg_84_2 or {}

	local var_84_0 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_84_0, findTF(arg_84_0, "icon_bg"))
	setFrame(findTF(arg_84_0, "icon_bg/frame"), var_84_0)

	local var_84_1 = findTF(arg_84_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync((arg_84_1.isWorldBuff and "world/buff/" or "strategyicon/") .. arg_84_1:getIcon(), "", var_84_1)
	setIconStars(arg_84_0, false)
	setIconName(arg_84_0, arg_84_1:getName(), arg_84_2)
	setIconColorful(arg_84_0, ItemRarity.Gray, arg_84_2)
end

function updateFurniture(arg_85_0, arg_85_1, arg_85_2)
	arg_85_2 = arg_85_2 or {}

	local var_85_0 = arg_85_1:getDropRarity()
	local var_85_1 = ItemRarity.Rarity2Print(var_85_0)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_85_1, findTF(arg_85_0, "icon_bg"))
	setFrame(findTF(arg_85_0, "icon_bg/frame"), var_85_1)

	local var_85_2 = findTF(arg_85_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("furnitureicon/" .. arg_85_1:getIcon(), "", var_85_2)
	setIconStars(arg_85_0, false)
	setIconName(arg_85_0, arg_85_1:getName(), arg_85_2)
	setIconColorful(arg_85_0, var_85_0, arg_85_2)
end

function updateSpWeapon(arg_86_0, arg_86_1, arg_86_2)
	arg_86_2 = arg_86_2 or {}

	assert(arg_86_1, "spWeaponVO can not be nil.")
	assert(isa(arg_86_1, SpWeapon), "spWeaponVO is not Equipment.")

	local var_86_0 = ItemRarity.Rarity2Print(arg_86_1:GetRarity())

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_86_0, findTF(arg_86_0, "icon_bg"))
	setFrame(findTF(arg_86_0, "icon_bg/frame"), var_86_0)

	local var_86_1 = findTF(arg_86_0, "icon_bg/icon")

	var_0_4(var_86_1, {
		16,
		16,
		16,
		16
	})
	GetImageSpriteFromAtlasAsync(arg_86_1:GetIconPath(), "", var_86_1)
	setIconStars(arg_86_0, true, arg_86_1:GetRarity())
	var_0_8(arg_86_0, arg_86_1:GetLevel() - 1)
	setIconName(arg_86_0, arg_86_1:GetName(), arg_86_2)
	setIconCount(arg_86_0, arg_86_1.count)
	setIconColorful(arg_86_0, arg_86_1:GetRarity(), arg_86_2)
end

function UpdateSpWeaponSlot(arg_87_0, arg_87_1, arg_87_2)
	local var_87_0 = ItemRarity.Rarity2Print(arg_87_1:GetRarity())

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_87_0, findTF(arg_87_0, "Icon/Mask/icon_bg"))

	local var_87_1 = findTF(arg_87_0, "Icon/Mask/icon_bg/icon")

	arg_87_2 = arg_87_2 or {
		16,
		16,
		16,
		16
	}

	var_0_4(var_87_1, arg_87_2)
	GetImageSpriteFromAtlasAsync(arg_87_1:GetIconPath(), "", var_87_1)

	local var_87_2 = arg_87_1:GetLevel() - 1
	local var_87_3 = findTF(arg_87_0, "Icon/LV")

	setActive(var_87_3, var_87_2 > 0)
	setText(findTF(var_87_3, "Text"), var_87_2)
end

function updateDorm3dIcon(arg_88_0, arg_88_1)
	local var_88_0 = arg_88_1:getDropRarityDorm()

	GetImageSpriteFromAtlasAsync("weaponframes", "dorm3d_" .. ItemRarity.Rarity2Print(var_88_0), arg_88_0)

	local var_88_1 = arg_88_0:Find("icon")

	GetImageSpriteFromAtlasAsync(arg_88_1:getIcon(), "", var_88_1)
	setText(arg_88_0:Find("count/Text"), "x" .. arg_88_1.count)
	setText(arg_88_0:Find("name/Text"), arg_88_1:getName())
end

local var_0_9

function findCullAndClipWorldRect(arg_89_0)
	if #arg_89_0 == 0 then
		return false
	end

	local var_89_0 = arg_89_0[1].canvasRect

	for iter_89_0 = 1, #arg_89_0 do
		var_89_0 = rectIntersect(var_89_0, arg_89_0[iter_89_0].canvasRect)
	end

	if var_89_0.width <= 0 or var_89_0.height <= 0 then
		return false
	end

	var_0_9 = var_0_9 or GameObject.Find("UICamera/Canvas").transform

	local var_89_1 = var_0_9:TransformPoint(Vector3(var_89_0.x, var_89_0.y, 0))
	local var_89_2 = var_0_9:TransformPoint(Vector3(var_89_0.x + var_89_0.width, var_89_0.y + var_89_0.height, 0))

	return true, Vector4(var_89_1.x, var_89_1.y, var_89_2.x, var_89_2.y)
end

function rectIntersect(arg_90_0, arg_90_1)
	local var_90_0 = math.max(arg_90_0.x, arg_90_1.x)
	local var_90_1 = math.min(arg_90_0.x + arg_90_0.width, arg_90_1.x + arg_90_1.width)
	local var_90_2 = math.max(arg_90_0.y, arg_90_1.y)
	local var_90_3 = math.min(arg_90_0.y + arg_90_0.height, arg_90_1.y + arg_90_1.height)

	if var_90_0 <= var_90_1 and var_90_2 <= var_90_3 then
		return var_0_0.Rect.New(var_90_0, var_90_2, var_90_1 - var_90_0, var_90_3 - var_90_2)
	end

	return var_0_0.Rect.New(0, 0, 0, 0)
end

function getDropInfo(arg_91_0)
	local var_91_0 = {}

	for iter_91_0, iter_91_1 in ipairs(arg_91_0) do
		local var_91_1 = Drop.Create(iter_91_1)

		var_91_1.count = var_91_1.count or 1

		if var_91_1.type == DROP_TYPE_EMOJI then
			table.insert(var_91_0, var_91_1:getName())
		else
			table.insert(var_91_0, var_91_1:getName() .. "x" .. var_91_1.count)
		end
	end

	return table.concat(var_91_0, "、")
end

function updateDrop(arg_92_0, arg_92_1, arg_92_2)
	Drop.Change(arg_92_1)

	arg_92_2 = arg_92_2 or {}

	local var_92_0 = {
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
	local var_92_1

	for iter_92_0, iter_92_1 in ipairs(var_92_0) do
		local var_92_2 = arg_92_0:Find(iter_92_1[1])

		if arg_92_1.type ~= iter_92_1[2] and not IsNil(var_92_2) then
			setActive(var_92_2, false)
		end
	end

	if not IsNil(arg_92_0:Find("icon_bg/frame")) then
		arg_92_0:Find("icon_bg/frame"):GetComponent(typeof(Image)).enabled = true

		setIconColorful(arg_92_0, arg_92_1:getDropRarity(), arg_92_2, {
			[ItemRarity.Gold] = {
				name = "Item_duang5",
				active = function(arg_93_0, arg_93_1)
					return arg_93_1.fromAwardLayer and arg_93_0 >= ItemRarity.Gold
				end
			}
		})
		var_0_4(findTF(arg_92_0, "icon_bg/icon"), {
			2,
			2,
			2,
			2
		})
	end

	arg_92_1:UpdateDropTpl(arg_92_0, arg_92_2)
	setIconCount(arg_92_0, arg_92_2.count or arg_92_1:getCount())
end

function updateCustomDrop(arg_94_0, arg_94_1, arg_94_2)
	Drop.Change(arg_94_1)

	arg_94_2 = arg_94_2 or {}

	arg_94_1:UpdateCustomDropTpl(arg_94_0, arg_94_2)
end

function updateBuff(arg_95_0, arg_95_1, arg_95_2)
	arg_95_2 = arg_95_2 or {}

	local var_95_0 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_95_0, findTF(arg_95_0, "icon_bg"))

	local var_95_1 = pg.benefit_buff_template[arg_95_1]

	setFrame(findTF(arg_95_0, "icon_bg/frame"), var_95_0)
	setText(findTF(arg_95_0, "icon_bg/count"), 1)

	local var_95_2 = findTF(arg_95_0, "icon_bg/icon")
	local var_95_3 = var_95_1.icon

	GetImageSpriteFromAtlasAsync(var_95_3, "", var_95_2)
	setIconStars(arg_95_0, false)
	setIconName(arg_95_0, var_95_1.name, arg_95_2)
	setIconColorful(arg_95_0, ItemRarity.Gold, arg_95_2)
end

function updateAttire(arg_96_0, arg_96_1, arg_96_2, arg_96_3)
	local var_96_0 = 4

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_96_0, findTF(arg_96_0, "icon_bg"))
	setFrame(findTF(arg_96_0, "icon_bg/frame"), var_96_0)

	local var_96_1 = findTF(arg_96_0, "icon_bg/icon")
	local var_96_2

	if arg_96_1 == AttireConst.TYPE_CHAT_FRAME then
		var_96_2 = "ChatFrame4Display/" .. arg_96_2.id
	elseif arg_96_1 == AttireConst.TYPE_ICON_FRAME then
		var_96_2 = "IconFrame4Display/" .. arg_96_2.id
	end

	GetImageSpriteFromAtlasAsync(var_96_2, "", var_96_1)
	setIconName(arg_96_0, arg_96_2.name, arg_96_3)
	setIconStars(arg_96_0, false)
end

function updateAttireCombatUI(arg_97_0, arg_97_1, arg_97_2, arg_97_3)
	local var_97_0 = arg_97_2.rare

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_97_0, findTF(arg_97_0, "icon_bg"))
	setFrame(findTF(arg_97_0, "icon_bg/frame"), var_97_0, "frame_battle_ui")

	local var_97_1 = findTF(arg_97_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("Props/" .. arg_97_2.display_icon, "", var_97_1)
	setIconName(arg_97_0, arg_97_2.name, arg_97_3)
end

function updateActivityMedal(arg_98_0, arg_98_1, arg_98_2)
	local var_98_0 = ItemRarity.Rarity2Print(arg_98_1.rarity)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_98_0, findTF(arg_98_0, "icon_bg"))
	setFrame(findTF(arg_98_0, "icon_bg/frame"), var_98_0)

	local var_98_1 = findTF(arg_98_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(arg_98_1.icon, "", var_98_1)
	setIconName(arg_98_0, arg_98_1.name, arg_98_2)
end

function updateCover(arg_99_0, arg_99_1, arg_99_2)
	local var_99_0 = arg_99_1:getDropRarity()

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_99_0, findTF(arg_99_0, "icon_bg"))
	setFrame(findTF(arg_99_0, "icon_bg/frame"), var_99_0)

	local var_99_1 = findTF(arg_99_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(arg_99_1:getIcon(), "", var_99_1)
	setIconName(arg_99_0, arg_99_1:getName(), arg_99_2)
	setIconStars(arg_99_0, false)
end

function updateGallery(arg_100_0, arg_100_1, arg_100_2)
	local var_100_0 = arg_100_1:getDropRarity()

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_100_0, findTF(arg_100_0, "icon_bg"))
	setFrame(findTF(arg_100_0, "icon_bg/frame"), var_100_0)

	local var_100_1 = findTF(arg_100_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(GalleryConst.DROP_ICON_PATH, "", var_100_1)
	setIconName(arg_100_0, arg_100_1:getName(), arg_100_2)
	setIconStars(arg_100_0, false)
end

function updateEmoji(arg_101_0, arg_101_1, arg_101_2)
	local var_101_0 = findTF(arg_101_0, "icon_bg/icon")
	local var_101_1 = "icon_emoji"

	GetImageSpriteFromAtlasAsync("Props/" .. var_101_1, "", var_101_0)

	local var_101_2 = 4

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_101_2, findTF(arg_101_0, "icon_bg"))
	setFrame(findTF(arg_101_0, "icon_bg/frame"), var_101_2)
	setIconName(arg_101_0, arg_101_1.name, arg_101_2)
end

function updateEquipmentSkin(arg_102_0, arg_102_1, arg_102_2)
	arg_102_2 = arg_102_2 or {}

	local var_102_0 = EquipmentRarity.Rarity2Print(arg_102_1.rarity)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_102_0, findTF(arg_102_0, "icon_bg"))
	setFrame(findTF(arg_102_0, "icon_bg/frame"), var_102_0, "frame_skin")

	local var_102_1 = findTF(arg_102_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("equips/" .. arg_102_1.icon, "", var_102_1)
	setIconStars(arg_102_0, false)
	setIconName(arg_102_0, arg_102_1.name, arg_102_2)
	setIconCount(arg_102_0, arg_102_1.count)
	setIconColorful(arg_102_0, arg_102_1.rarity - 1, arg_102_2)
end

function NoPosMsgBox(arg_103_0, arg_103_1, arg_103_2, arg_103_3)
	local var_103_0
	local var_103_1 = {}

	if arg_103_1 then
		table.insert(var_103_1, {
			text = "text_noPos_clear",
			atuoClose = true,
			onCallback = arg_103_1
		})
	end

	if arg_103_2 then
		table.insert(var_103_1, {
			text = "text_noPos_buy",
			atuoClose = true,
			onCallback = arg_103_2
		})
	end

	if arg_103_3 then
		table.insert(var_103_1, {
			text = "text_noPos_intensify",
			atuoClose = true,
			onCallback = arg_103_3
		})
	end

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		hideYes = true,
		hideNo = true,
		content = arg_103_0,
		custom = var_103_1
	})
end

function openDestroyEquip()
	if pg.m02:hasMediator(EquipmentMediator.__cname) then
		local var_104_0 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(EquipmentMediator)

		if var_104_0 and var_104_0.data.shipId then
			pg.m02:sendNotification(GAME.REMOVE_LAYERS, {
				context = var_104_0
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
		local var_105_0 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(EquipmentMediator)

		if var_105_0 and var_105_0.data.shipId then
			pg.m02:sendNotification(GAME.REMOVE_LAYERS, {
				context = var_105_0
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
		onClick = function(arg_108_0, arg_108_1)
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
				page = 3,
				shipId = arg_108_0.id,
				shipVOs = arg_108_1
			})
		end
	})
end

function GoShoppingMsgBox(arg_109_0, arg_109_1, arg_109_2)
	if arg_109_2 then
		local var_109_0 = ""

		for iter_109_0, iter_109_1 in ipairs(arg_109_2) do
			local var_109_1 = Item.getConfigData(iter_109_1[1])

			var_109_0 = var_109_0 .. i18n(iter_109_1[1] == 59001 and "text_noRes_info_tip" or "text_noRes_info_tip2", var_109_1.name, iter_109_1[2])

			if iter_109_0 < #arg_109_2 then
				var_109_0 = var_109_0 .. i18n("text_noRes_info_tip_link")
			end
		end

		if var_109_0 ~= "" then
			arg_109_0 = arg_109_0 .. "\n" .. i18n("text_noRes_tip", var_109_0)
		end
	end

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = arg_109_0,
		onYes = function()
			gotoChargeScene(arg_109_1, arg_109_2)
		end
	})
end

function shoppingBatch(arg_111_0, arg_111_1, arg_111_2, arg_111_3, arg_111_4)
	local var_111_0 = ShopConst.GetShopConfig(arg_111_0)

	assert(var_111_0, "shop_template中找不到商品id：" .. arg_111_0)

	local var_111_1 = getProxy(PlayerProxy):getData()[id2res(var_111_0.resource_type)]
	local var_111_2 = arg_111_1.price or var_111_0.resource_num
	local var_111_3 = math.floor(var_111_1 / var_111_2)

	var_111_3 = var_111_3 <= 0 and 1 or var_111_3
	var_111_3 = arg_111_2 ~= nil and arg_111_2 < var_111_3 and arg_111_2 or var_111_3

	local var_111_4 = true
	local var_111_5 = 1

	if var_111_0 ~= nil and arg_111_1.id then
		print(var_111_3 * var_111_0.num, "--", var_111_3)
		assert(Item.getConfigData(arg_111_1.id), "item config should be existence")

		local var_111_6 = Item.New({
			id = arg_111_1.id
		}):getConfig("name")

		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			needCounter = true,
			type = MSGBOX_TYPE_SINGLE_ITEM,
			drop = {
				type = DROP_TYPE_ITEM,
				id = arg_111_1.id
			},
			addNum = var_111_0.num,
			maxNum = var_111_3 * var_111_0.num,
			defaultNum = var_111_0.num,
			numUpdate = function(arg_112_0, arg_112_1)
				var_111_5 = math.floor(arg_112_1 / var_111_0.num)

				local var_112_0 = var_111_5 * var_111_2

				if var_112_0 > var_111_1 then
					setText(arg_112_0, i18n(arg_111_3, var_112_0, arg_112_1, COLOR_RED, var_111_6))

					var_111_4 = false
				else
					setText(arg_112_0, i18n(arg_111_3, var_112_0, arg_112_1, COLOR_GREEN, var_111_6))

					var_111_4 = true
				end
			end,
			onYes = function()
				if var_111_4 then
					pg.m02:sendNotification(GAME.SHOPPING, {
						id = arg_111_0,
						count = var_111_5
					})
				elseif arg_111_4 then
					pg.TipsMgr.GetInstance():ShowTips(i18n(arg_111_4))
					pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_OR_SKIN_FAILD)
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("main_playerInfoLayer_error_changeNameNoGem"))
				end
			end
		})
	end
end

function shoppingBatchNewStyle(arg_114_0, arg_114_1, arg_114_2, arg_114_3, arg_114_4)
	local var_114_0 = ShopConst.GetShopConfig(arg_114_0)

	assert(var_114_0, "shop_template中找不到商品id：" .. arg_114_0)

	local var_114_1 = getProxy(PlayerProxy):getData()[id2res(var_114_0.resource_type)]
	local var_114_2 = arg_114_1.price or var_114_0.resource_num
	local var_114_3 = math.floor(var_114_1 / var_114_2)

	var_114_3 = var_114_3 <= 0 and 1 or var_114_3
	var_114_3 = arg_114_2 ~= nil and arg_114_2 < var_114_3 and arg_114_2 or var_114_3

	local var_114_4 = true
	local var_114_5 = 1

	if var_114_0 ~= nil and arg_114_1.id then
		print(var_114_3 * var_114_0.num, "--", var_114_3)
		assert(Item.getConfigData(arg_114_1.id), "item config should be existence")

		local var_114_6 = Item.New({
			id = arg_114_1.id
		}):getConfig("name")

		pg.NewStyleMsgboxMgr.GetInstance():Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_SHOPPING, {
			drop = Drop.New({
				count = 1,
				type = DROP_TYPE_ITEM,
				id = arg_114_1.id
			}),
			price = var_114_2,
			addNum = var_114_0.num,
			maxNum = var_114_3 * var_114_0.num,
			defaultNum = var_114_0.num,
			numUpdate = function(arg_115_0, arg_115_1)
				var_114_5 = math.floor(arg_115_1 / var_114_0.num)

				local var_115_0 = var_114_5 * var_114_2

				if var_115_0 > var_114_1 then
					setTextInNewStyleBox(arg_115_0, i18n(arg_114_3, var_115_0, arg_115_1, COLOR_RED, var_114_6))

					var_114_4 = false
				else
					setTextInNewStyleBox(arg_115_0, i18n(arg_114_3, var_115_0, arg_115_1, "#238C40FF", var_114_6))

					var_114_4 = true
				end
			end,
			btnList = {
				{
					type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.shopping,
					name = i18n("word_buy"),
					func = function()
						if var_114_4 then
							pg.m02:sendNotification(GAME.SHOPPING, {
								id = arg_114_0,
								count = var_114_5
							})
						elseif arg_114_4 then
							pg.TipsMgr.GetInstance():ShowTips(i18n(arg_114_4))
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

function gotoChargeScene(arg_117_0, arg_117_1)
	local var_117_0 = getProxy(ContextProxy)
	local var_117_1 = getProxy(ContextProxy):getCurrentContext()

	if instanceof(var_117_1.mediator, NewShopMainMediator) then
		var_117_1.mediator:getViewComponent():switchSubViewByTogger(arg_117_0)
	else
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
			wrap = arg_117_0 or ChargeScene.TYPE_ITEM,
			noRes = arg_117_1
		})
	end

	pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_OR_SKIN_FAILD)
end

function clearDrop(arg_118_0)
	local var_118_0 = findTF(arg_118_0, "icon_bg")
	local var_118_1 = findTF(arg_118_0, "icon_bg/frame")
	local var_118_2 = findTF(arg_118_0, "icon_bg/icon")
	local var_118_3 = findTF(arg_118_0, "icon_bg/icon/icon")

	clearImageSprite(var_118_0)
	clearImageSprite(var_118_1)
	clearImageSprite(var_118_2)

	if var_118_3 then
		clearImageSprite(var_118_3)
	end
end

local var_0_10 = {
	red = Color.New(1, 0.25, 0.25),
	blue = Color.New(0.11, 0.55, 0.64),
	yellow = Color.New(0.92, 0.52, 0)
}

function updateSkill(arg_119_0, arg_119_1, arg_119_2, arg_119_3)
	local var_119_0 = findTF(arg_119_0, "skill")
	local var_119_1 = findTF(arg_119_0, "lock")
	local var_119_2 = findTF(arg_119_0, "unknown")

	if arg_119_1 then
		setActive(var_119_0, true)
		setActive(var_119_2, false)
		setActive(var_119_1, not arg_119_2)
		LoadImageSpriteAsync("skillicon/" .. arg_119_1.icon, "", findTF(var_119_0, "icon"))

		local var_119_3 = arg_119_1.color or "blue"

		setText(findTF(var_119_0, "name"), shortenString(getSkillName(arg_119_1.id), arg_119_3 or 8))

		local var_119_4 = findTF(var_119_0, "level")

		setText(var_119_4, "LEVEL: " .. (arg_119_2 and arg_119_2.level or "??"))
		setTextColor(var_119_4, var_0_10[var_119_3])
	else
		setActive(var_119_0, false)
		setActive(var_119_2, true)
		setActive(var_119_1, false)
	end
end

local var_0_11 = true

function onBackButton(arg_120_0, arg_120_1, arg_120_2, arg_120_3)
	local var_120_0 = GetOrAddComponent(arg_120_1, "UILongPressTrigger")

	assert(arg_120_2, "callback should exist")

	var_120_0.longPressThreshold = defaultValue(arg_120_3, 1)

	local function var_120_1(arg_121_0)
		return function()
			if var_0_11 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(SOUND_BACK)
			end

			local var_122_0, var_122_1 = arg_120_2()

			if var_122_0 then
				arg_121_0(var_122_1)
			end
		end
	end

	local var_120_2 = var_120_0.onReleased

	pg.DelegateInfo.Add(arg_120_0, var_120_2)
	var_120_2:RemoveAllListeners()
	var_120_2:AddListener(var_120_1(function(arg_123_0)
		arg_123_0:emit(BaseUI.ON_BACK)
	end))

	local var_120_3 = var_120_0.onLongPressed

	pg.DelegateInfo.Add(arg_120_0, var_120_3)
	var_120_3:RemoveAllListeners()
	var_120_3:AddListener(var_120_1(function(arg_124_0)
		arg_124_0:emit(BaseUI.ON_HOME)
	end))
end

function GetZeroTime()
	return pg.TimeMgr.GetInstance():GetNextTime(0, 0, 0)
end

function GetHalfHour()
	return pg.TimeMgr.GetInstance():GetNextTime(0, 0, 0, 1800)
end

function GetNextHour(arg_127_0)
	local var_127_0 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_127_1, var_127_2 = pg.TimeMgr.GetInstance():parseTimeFrom(var_127_0)

	return var_127_1 * 86400 + (var_127_2 + arg_127_0) * 3600
end

function GetPerceptualSize(arg_128_0, arg_128_1)
	local function var_128_0(arg_129_0)
		if not arg_129_0 then
			return 0, 1
		elseif arg_129_0 > 240 then
			return 4, 1
		elseif arg_129_0 > 225 then
			return 3, 1
		elseif arg_129_0 > 192 then
			return 2, 1
		elseif arg_129_0 < 126 then
			return 1, arg_128_1 or 0.5
		else
			return 1, 1
		end
	end

	if type(arg_128_0) == "number" then
		return var_128_0(arg_128_0)
	end

	local var_128_1 = 1
	local var_128_2 = 0
	local var_128_3 = 0
	local var_128_4 = #arg_128_0

	while var_128_1 <= var_128_4 do
		local var_128_5 = string.byte(arg_128_0, var_128_1)
		local var_128_6, var_128_7 = var_128_0(var_128_5)

		var_128_1 = var_128_1 + var_128_6
		var_128_2 = var_128_2 + var_128_7
	end

	return var_128_2
end

function shortenString(arg_130_0, arg_130_1, arg_130_2)
	local var_130_0 = 1
	local var_130_1 = 0
	local var_130_2 = 0
	local var_130_3 = #arg_130_0

	while var_130_0 <= var_130_3 do
		local var_130_4 = string.byte(arg_130_0, var_130_0)
		local var_130_5, var_130_6 = GetPerceptualSize(var_130_4, arg_130_2)

		var_130_0 = var_130_0 + var_130_5
		var_130_1 = var_130_1 + var_130_6

		if arg_130_1 <= math.ceil(var_130_1) then
			var_130_2 = var_130_0

			break
		end
	end

	if var_130_2 == 0 or var_130_3 < var_130_2 then
		return arg_130_0
	end

	return string.sub(arg_130_0, 1, var_130_2 - 1) .. ".."
end

function shouldShortenString(arg_131_0, arg_131_1)
	local var_131_0 = 1
	local var_131_1 = 0
	local var_131_2 = 0
	local var_131_3 = #arg_131_0

	while var_131_0 <= var_131_3 do
		local var_131_4 = string.byte(arg_131_0, var_131_0)
		local var_131_5, var_131_6 = GetPerceptualSize(var_131_4)

		var_131_0 = var_131_0 + var_131_5
		var_131_1 = var_131_1 + var_131_6

		if arg_131_1 <= math.ceil(var_131_1) then
			var_131_2 = var_131_0

			break
		end
	end

	if var_131_2 == 0 or var_131_3 < var_131_2 then
		return false
	end

	return true
end

function nameValidityCheck(arg_132_0, arg_132_1, arg_132_2, arg_132_3)
	local var_132_0 = true
	local var_132_1, var_132_2 = utf8_to_unicode(arg_132_0)
	local var_132_3 = filterEgyUnicode(filterSpecChars(arg_132_0))
	local var_132_4 = wordVer(arg_132_0)

	if not checkSpaceValid(arg_132_0) then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_132_3[1]))

		var_132_0 = false
	elseif var_132_4 > 0 or var_132_3 ~= arg_132_0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_132_3[4]))

		var_132_0 = false
	elseif var_132_2 < arg_132_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_132_3[2]))

		var_132_0 = false
	elseif arg_132_2 < var_132_2 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_132_3[3]))

		var_132_0 = false
	end

	return var_132_0
end

function checkSpaceValid(arg_133_0)
	if PLATFORM_CODE == PLATFORM_US then
		return true
	end

	local var_133_0 = string.gsub(arg_133_0, " ", "")

	return arg_133_0 == string.gsub(var_133_0, "　", "")
end

function filterSpecChars(arg_134_0)
	local var_134_0 = {}
	local var_134_1 = 0
	local var_134_2 = 0
	local var_134_3 = 0
	local var_134_4 = 1

	while var_134_4 <= #arg_134_0 do
		local var_134_5 = string.byte(arg_134_0, var_134_4)

		if not var_134_5 then
			break
		end

		if var_134_5 >= 48 and var_134_5 <= 57 or var_134_5 >= 65 and var_134_5 <= 90 or var_134_5 == 95 or var_134_5 >= 97 and var_134_5 <= 122 then
			table.insert(var_134_0, string.char(var_134_5))
		elseif var_134_5 >= 228 and var_134_5 <= 233 then
			local var_134_6 = string.byte(arg_134_0, var_134_4 + 1)
			local var_134_7 = string.byte(arg_134_0, var_134_4 + 2)

			if var_134_6 and var_134_7 and var_134_6 >= 128 and var_134_6 <= 191 and var_134_7 >= 128 and var_134_7 <= 191 then
				var_134_4 = var_134_4 + 2

				table.insert(var_134_0, string.char(var_134_5, var_134_6, var_134_7))

				var_134_1 = var_134_1 + 1
			end
		elseif var_134_5 == 45 or var_134_5 == 40 or var_134_5 == 41 then
			table.insert(var_134_0, string.char(var_134_5))
		elseif var_134_5 == 194 then
			local var_134_8 = string.byte(arg_134_0, var_134_4 + 1)

			if var_134_8 == 183 then
				var_134_4 = var_134_4 + 1

				table.insert(var_134_0, string.char(var_134_5, var_134_8))

				var_134_1 = var_134_1 + 1
			end
		elseif var_134_5 == 239 then
			local var_134_9 = string.byte(arg_134_0, var_134_4 + 1)
			local var_134_10 = string.byte(arg_134_0, var_134_4 + 2)

			if var_134_9 == 188 and (var_134_10 == 136 or var_134_10 == 137) then
				var_134_4 = var_134_4 + 2

				table.insert(var_134_0, string.char(var_134_5, var_134_9, var_134_10))

				var_134_1 = var_134_1 + 1
			end
		elseif var_134_5 == 206 or var_134_5 == 207 then
			local var_134_11 = string.byte(arg_134_0, var_134_4 + 1)

			if var_134_5 == 206 and var_134_11 >= 177 or var_134_5 == 207 and var_134_11 <= 134 then
				var_134_4 = var_134_4 + 1

				table.insert(var_134_0, string.char(var_134_5, var_134_11))

				var_134_1 = var_134_1 + 1
			end
		elseif var_134_5 == 227 and PLATFORM_CODE == PLATFORM_JP then
			local var_134_12 = string.byte(arg_134_0, var_134_4 + 1)
			local var_134_13 = string.byte(arg_134_0, var_134_4 + 2)

			if var_134_12 and var_134_13 and var_134_12 > 128 and var_134_12 <= 191 and var_134_13 >= 128 and var_134_13 <= 191 then
				var_134_4 = var_134_4 + 2

				table.insert(var_134_0, string.char(var_134_5, var_134_12, var_134_13))

				var_134_2 = var_134_2 + 1
			end
		elseif var_134_5 >= 224 and PLATFORM_CODE == PLATFORM_KR then
			local var_134_14 = string.byte(arg_134_0, var_134_4 + 1)
			local var_134_15 = string.byte(arg_134_0, var_134_4 + 2)

			if var_134_14 and var_134_15 and var_134_14 >= 128 and var_134_14 <= 191 and var_134_15 >= 128 and var_134_15 <= 191 then
				var_134_4 = var_134_4 + 2

				table.insert(var_134_0, string.char(var_134_5, var_134_14, var_134_15))

				var_134_3 = var_134_3 + 1
			end
		elseif PLATFORM_CODE == PLATFORM_US then
			if var_134_4 ~= 1 and var_134_5 == 32 and string.byte(arg_134_0, var_134_4 + 1) ~= 32 then
				table.insert(var_134_0, string.char(var_134_5))
			end

			if var_134_5 >= 192 and var_134_5 <= 223 then
				local var_134_16 = string.byte(arg_134_0, var_134_4 + 1)

				var_134_4 = var_134_4 + 1

				if var_134_5 == 194 and var_134_16 and var_134_16 >= 128 then
					table.insert(var_134_0, string.char(var_134_5, var_134_16))
				elseif var_134_5 == 195 and var_134_16 and var_134_16 <= 191 then
					table.insert(var_134_0, string.char(var_134_5, var_134_16))
				end
			end
		end

		var_134_4 = var_134_4 + 1
	end

	return table.concat(var_134_0), var_134_1 + var_134_2 + var_134_3
end

function filterEgyUnicode(arg_135_0)
	arg_135_0 = string.gsub(arg_135_0, "�[�-�][�-�]", "")
	arg_135_0 = string.gsub(arg_135_0, "�[�-�]", "")

	return arg_135_0
end

function shiftPanel(arg_136_0, arg_136_1, arg_136_2, arg_136_3, arg_136_4, arg_136_5, arg_136_6, arg_136_7, arg_136_8)
	arg_136_3 = arg_136_3 or 0.2

	if arg_136_5 then
		LeanTween.cancel(go(arg_136_0))
	end

	local var_136_0 = rtf(arg_136_0)

	arg_136_1 = arg_136_1 or var_136_0.anchoredPosition.x
	arg_136_2 = arg_136_2 or var_136_0.anchoredPosition.y

	local var_136_1 = LeanTween.move(var_136_0, Vector3(arg_136_1, arg_136_2, 0), arg_136_3)

	arg_136_7 = arg_136_7 or LeanTweenType.easeInOutSine

	var_136_1:setEase(arg_136_7)

	if arg_136_4 then
		var_136_1:setDelay(arg_136_4)
	end

	if arg_136_6 then
		GetOrAddComponent(arg_136_0, "CanvasGroup").blocksRaycasts = false
	end

	var_136_1:setOnComplete(System.Action(function()
		if arg_136_8 then
			arg_136_8()
		end

		if arg_136_6 then
			GetOrAddComponent(arg_136_0, "CanvasGroup").blocksRaycasts = true
		end
	end))

	return var_136_1
end

function TweenValue(arg_138_0, arg_138_1, arg_138_2, arg_138_3, arg_138_4, arg_138_5, arg_138_6, arg_138_7)
	local var_138_0 = LeanTween.value(go(arg_138_0), arg_138_1, arg_138_2, arg_138_3):setOnUpdate(System.Action_float(function(arg_139_0)
		if arg_138_5 then
			arg_138_5(arg_139_0)
		end
	end)):setOnComplete(System.Action(function()
		if arg_138_6 then
			arg_138_6()
		end
	end)):setDelay(arg_138_4 or 0)

	if arg_138_7 and arg_138_7 > 0 then
		var_138_0:setRepeat(arg_138_7)
	end

	return var_138_0
end

function rotateAni(arg_141_0, arg_141_1, arg_141_2)
	return LeanTween.rotate(rtf(arg_141_0), 360 * arg_141_1, arg_141_2):setLoopClamp()
end

function blinkAni(arg_142_0, arg_142_1, arg_142_2, arg_142_3)
	return LeanTween.alpha(rtf(arg_142_0), arg_142_3 or 0, arg_142_1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(arg_142_2 or 0)
end

function scaleAni(arg_143_0, arg_143_1, arg_143_2, arg_143_3)
	return LeanTween.scale(rtf(arg_143_0), arg_143_3 or 0, arg_143_1):setLoopPingPong(arg_143_2 or 0)
end

function floatAni(arg_144_0, arg_144_1, arg_144_2, arg_144_3)
	local var_144_0 = arg_144_0.localPosition.y + arg_144_1

	return LeanTween.moveY(rtf(arg_144_0), var_144_0, arg_144_2):setLoopPingPong(arg_144_3 or 0)
end

local var_0_12 = tostring

function tostring(arg_145_0)
	if arg_145_0 == nil then
		return "nil"
	end

	local var_145_0 = var_0_12(arg_145_0)

	if var_145_0 == nil then
		if type(arg_145_0) == "table" then
			return "{}"
		end

		return " ~nil"
	end

	return var_145_0
end

function wordVer(arg_146_0, arg_146_1)
	if arg_146_0.match(arg_146_0, ChatConst.EmojiCodeMatch) then
		return 0, arg_146_0
	end

	arg_146_1 = arg_146_1 or {}

	local var_146_0 = filterEgyUnicode(arg_146_0)

	if #var_146_0 ~= #arg_146_0 then
		if arg_146_1.isReplace then
			arg_146_0 = var_146_0
		else
			return 1
		end
	end

	local var_146_1 = wordSplit(arg_146_0)
	local var_146_2 = pg.word_template
	local var_146_3 = pg.word_legal_template

	arg_146_1.isReplace = arg_146_1.isReplace or false
	arg_146_1.replaceWord = arg_146_1.replaceWord or "*"

	local var_146_4 = #var_146_1
	local var_146_5 = 1
	local var_146_6 = ""
	local var_146_7 = 0

	while var_146_5 <= var_146_4 do
		local var_146_8, var_146_9, var_146_10 = wordLegalMatch(var_146_1, var_146_3, var_146_5)

		if var_146_8 then
			var_146_5 = var_146_9
			var_146_6 = var_146_6 .. var_146_10
		else
			local var_146_11, var_146_12, var_146_13 = wordVerMatch(var_146_1, var_146_2, arg_146_1, var_146_5, "", false, var_146_5, "")

			if var_146_11 then
				var_146_5 = var_146_12
				var_146_7 = var_146_7 + 1

				if arg_146_1.isReplace then
					var_146_6 = var_146_6 .. var_146_13
				end
			else
				if arg_146_1.isReplace then
					var_146_6 = var_146_6 .. var_146_1[var_146_5]
				end

				var_146_5 = var_146_5 + 1
			end
		end
	end

	if arg_146_1.isReplace then
		return var_146_7, var_146_6
	else
		return var_146_7
	end
end

function wordLegalMatch(arg_147_0, arg_147_1, arg_147_2, arg_147_3, arg_147_4)
	if arg_147_2 > #arg_147_0 then
		return arg_147_3, arg_147_2, arg_147_4
	end

	local var_147_0 = arg_147_0[arg_147_2]
	local var_147_1 = arg_147_1[var_147_0]

	arg_147_4 = arg_147_4 == nil and "" or arg_147_4

	if var_147_1 then
		if var_147_1.this then
			return wordLegalMatch(arg_147_0, var_147_1, arg_147_2 + 1, true, arg_147_4 .. var_147_0)
		else
			return wordLegalMatch(arg_147_0, var_147_1, arg_147_2 + 1, false, arg_147_4 .. var_147_0)
		end
	else
		return arg_147_3, arg_147_2, arg_147_4
	end
end

local var_0_13 = string.byte("a")
local var_0_14 = string.byte("z")
local var_0_15 = string.byte("A")
local var_0_16 = string.byte("Z")

local function var_0_17(arg_148_0)
	if not arg_148_0 then
		return arg_148_0
	end

	local var_148_0 = string.byte(arg_148_0)

	if var_148_0 > 128 then
		return
	end

	if var_148_0 >= var_0_13 and var_148_0 <= var_0_14 then
		return string.char(var_148_0 - 32)
	elseif var_148_0 >= var_0_15 and var_148_0 <= var_0_16 then
		return string.char(var_148_0 + 32)
	else
		return arg_148_0
	end
end

function wordVerMatch(arg_149_0, arg_149_1, arg_149_2, arg_149_3, arg_149_4, arg_149_5, arg_149_6, arg_149_7)
	if arg_149_3 > #arg_149_0 then
		return arg_149_5, arg_149_6, arg_149_7
	end

	local var_149_0 = arg_149_0[arg_149_3]
	local var_149_1 = arg_149_1[var_149_0]

	if var_149_1 then
		local var_149_2, var_149_3, var_149_4 = wordVerMatch(arg_149_0, var_149_1, arg_149_2, arg_149_3 + 1, arg_149_2.isReplace and arg_149_4 .. arg_149_2.replaceWord or arg_149_4, var_149_1.this or arg_149_5, var_149_1.this and arg_149_3 + 1 or arg_149_6, var_149_1.this and (arg_149_2.isReplace and arg_149_4 .. arg_149_2.replaceWord or arg_149_4) or arg_149_7)

		if var_149_2 then
			return var_149_2, var_149_3, var_149_4
		end
	end

	local var_149_5 = var_0_17(var_149_0)
	local var_149_6 = arg_149_1[var_149_5]

	if var_149_5 ~= var_149_0 and var_149_6 then
		local var_149_7, var_149_8, var_149_9 = wordVerMatch(arg_149_0, var_149_6, arg_149_2, arg_149_3 + 1, arg_149_2.isReplace and arg_149_4 .. arg_149_2.replaceWord or arg_149_4, var_149_6.this or arg_149_5, var_149_6.this and arg_149_3 + 1 or arg_149_6, var_149_6.this and (arg_149_2.isReplace and arg_149_4 .. arg_149_2.replaceWord or arg_149_4) or arg_149_7)

		if var_149_7 then
			return var_149_7, var_149_8, var_149_9
		end
	end

	return arg_149_5, arg_149_6, arg_149_7
end

function wordSplit(arg_150_0)
	local var_150_0 = {}

	for iter_150_0 in arg_150_0.gmatch(arg_150_0, "[\x01-\x7F�-�][�-�]*") do
		var_150_0[#var_150_0 + 1] = iter_150_0
	end

	return var_150_0
end

function contentWrap(arg_151_0, arg_151_1, arg_151_2)
	local var_151_0 = LuaHelper.WrapContent(arg_151_0, arg_151_1, arg_151_2)

	return #var_151_0 ~= #arg_151_0, var_151_0
end

function cancelRich(arg_152_0)
	local var_152_0

	for iter_152_0 = 1, 20 do
		local var_152_1

		arg_152_0, var_152_1 = string.gsub(arg_152_0, "<([^>]*)>", "%1")

		if var_152_1 <= 0 then
			break
		end
	end

	return arg_152_0
end

function cancelColorRich(arg_153_0)
	local var_153_0

	for iter_153_0 = 1, 20 do
		local var_153_1

		arg_153_0, var_153_1 = string.gsub(arg_153_0, "<color=#[a-zA-Z0-9]+>(.-)</color>", "%1")

		if var_153_1 <= 0 then
			break
		end
	end

	return arg_153_0
end

function getSkillConfig(arg_154_0)
	local var_154_0 = pg.buffCfg["buff_" .. arg_154_0]

	if not var_154_0 then
		return
	end

	local var_154_1 = Clone(var_154_0)

	var_154_1.name = getSkillName(arg_154_0)
	var_154_1.desc = HXSet.hxLan(var_154_1.desc)
	var_154_1.desc_get = HXSet.hxLan(var_154_1.desc_get)

	_.each(var_154_1, function(arg_155_0)
		arg_155_0.desc = HXSet.hxLan(arg_155_0.desc)
	end)

	return var_154_1
end

function getSkillName(arg_156_0)
	local var_156_0 = pg.skill_data_template[arg_156_0] or pg.skill_data_display[arg_156_0]

	if var_156_0 then
		return HXSet.hxLan(var_156_0.name)
	else
		return ""
	end
end

function getSkillDescGet(arg_157_0, arg_157_1)
	local var_157_0 = arg_157_1 and pg.skill_world_display[arg_157_0] and setmetatable({}, {
		__index = function(arg_158_0, arg_158_1)
			return pg.skill_world_display[arg_157_0][arg_158_1] or pg.skill_data_template[arg_157_0][arg_158_1]
		end
	}) or pg.skill_data_template[arg_157_0]

	if not var_157_0 then
		return ""
	end

	local var_157_1 = var_157_0.desc_get ~= "" and var_157_0.desc_get or var_157_0.desc

	for iter_157_0, iter_157_1 in pairs(var_157_0.desc_get_add) do
		local var_157_2 = setColorStr(iter_157_1[1], COLOR_GREEN)

		if iter_157_1[2] then
			var_157_2 = var_157_2 .. specialGSub(i18n("word_skill_desc_get"), "$1", setColorStr(iter_157_1[2], COLOR_GREEN))
		end

		var_157_1 = specialGSub(var_157_1, "$" .. iter_157_0, var_157_2)
	end

	return HXSet.hxLan(var_157_1)
end

function getSkillDescLearn(arg_159_0, arg_159_1, arg_159_2)
	local var_159_0 = arg_159_2 and pg.skill_world_display[arg_159_0] and setmetatable({}, {
		__index = function(arg_160_0, arg_160_1)
			return pg.skill_world_display[arg_159_0][arg_160_1] or pg.skill_data_template[arg_159_0][arg_160_1]
		end
	}) or pg.skill_data_template[arg_159_0]

	if not var_159_0 then
		return ""
	end

	local var_159_1 = var_159_0.desc

	if not var_159_0.desc_add then
		return HXSet.hxLan(var_159_1)
	end

	for iter_159_0, iter_159_1 in pairs(var_159_0.desc_add) do
		local var_159_2 = iter_159_1[arg_159_1][1]

		if iter_159_1[arg_159_1][2] then
			var_159_2 = var_159_2 .. specialGSub(i18n("word_skill_desc_learn"), "$1", iter_159_1[arg_159_1][2])
		end

		var_159_1 = specialGSub(var_159_1, "$" .. iter_159_0, setColorStr(var_159_2, COLOR_YELLOW))
	end

	return HXSet.hxLan(var_159_1)
end

function getSkillDesc(arg_161_0, arg_161_1, arg_161_2)
	local var_161_0 = arg_161_2 and pg.skill_world_display[arg_161_0] and setmetatable({}, {
		__index = function(arg_162_0, arg_162_1)
			return pg.skill_world_display[arg_161_0][arg_162_1] or pg.skill_data_template[arg_161_0][arg_162_1]
		end
	}) or pg.skill_data_template[arg_161_0]

	if not var_161_0 then
		return ""
	end

	local var_161_1 = var_161_0.desc

	if not var_161_0.desc_add then
		return HXSet.hxLan(var_161_1)
	end

	for iter_161_0, iter_161_1 in pairs(var_161_0.desc_add) do
		local var_161_2 = setColorStr(iter_161_1[arg_161_1][1], COLOR_GREEN)

		var_161_1 = specialGSub(var_161_1, "$" .. iter_161_0, var_161_2)
	end

	return HXSet.hxLan(var_161_1)
end

function specialGSub(arg_163_0, arg_163_1, arg_163_2)
	arg_163_0 = string.gsub(arg_163_0, "<color=#", "<color=NNN")
	arg_163_0 = string.gsub(arg_163_0, "#", "")
	arg_163_2 = string.gsub(arg_163_2, "%%", "%%%%")
	arg_163_0 = string.gsub(arg_163_0, arg_163_1, arg_163_2)
	arg_163_0 = string.gsub(arg_163_0, "<color=NNN", "<color=#")

	return arg_163_0
end

function topAnimation(arg_164_0, arg_164_1, arg_164_2, arg_164_3, arg_164_4, arg_164_5)
	local var_164_0 = {}

	arg_164_4 = arg_164_4 or 0.27

	local var_164_1 = 0.05

	if arg_164_0 then
		local var_164_2 = arg_164_0.transform.localPosition.x

		setAnchoredPosition(arg_164_0, {
			x = var_164_2 - 500
		})
		shiftPanel(arg_164_0, var_164_2, nil, 0.05, arg_164_4, true, true)
		setActive(arg_164_0, true)
	end

	setActive(arg_164_1, false)
	setActive(arg_164_2, false)
	setActive(arg_164_3, false)

	for iter_164_0 = 1, 3 do
		table.insert(var_164_0, LeanTween.delayedCall(arg_164_4 + 0.13 + var_164_1 * iter_164_0, System.Action(function()
			if arg_164_1 then
				setActive(arg_164_1, not arg_164_1.gameObject.activeSelf)
			end
		end)).uniqueId)
		table.insert(var_164_0, LeanTween.delayedCall(arg_164_4 + 0.02 + var_164_1 * iter_164_0, System.Action(function()
			if arg_164_2 then
				setActive(arg_164_2, not go(arg_164_2).activeSelf)
			end

			if arg_164_2 then
				setActive(arg_164_3, not go(arg_164_3).activeSelf)
			end
		end)).uniqueId)
	end

	if arg_164_5 then
		table.insert(var_164_0, LeanTween.delayedCall(arg_164_4 + 0.13 + var_164_1 * 3 + 0.1, System.Action(function()
			arg_164_5()
		end)).uniqueId)
	end

	return var_164_0
end

function cancelTweens(arg_168_0)
	assert(arg_168_0, "must provide cancel targets, LeanTween.cancelAll is not allow")

	for iter_168_0, iter_168_1 in ipairs(arg_168_0) do
		if iter_168_1 then
			LeanTween.cancel(iter_168_1)
		end
	end
end

function getOfflineTimeStamp(arg_169_0)
	local var_169_0 = pg.TimeMgr.GetInstance():GetServerTime() - arg_169_0
	local var_169_1 = ""

	if var_169_0 <= 59 then
		var_169_1 = i18n("just_now")
	elseif var_169_0 <= 3599 then
		var_169_1 = i18n("several_minutes_before", math.floor(var_169_0 / 60))
	elseif var_169_0 <= 86399 then
		var_169_1 = i18n("several_hours_before", math.floor(var_169_0 / 3600))
	else
		var_169_1 = i18n("several_days_before", math.floor(var_169_0 / 86400))
	end

	return var_169_1
end

PaintCameraAdjustOn = false

function cameraPaintViewAdjust(arg_170_0)
	if PaintCameraAdjustOn ~= arg_170_0 then
		local var_170_0 = GameObject.Find("UICamera/Canvas"):GetComponent(typeof(CanvasScaler))

		if arg_170_0 then
			var_170_0.screenMatchMode = CanvasScaler.ScreenMatchMode.MatchWidthOrHeight
			var_170_0.matchWidthOrHeight = 1
		else
			var_170_0.screenMatchMode = CanvasScaler.ScreenMatchMode.Expand
		end

		pg.CameraFixMgr.GetInstance():BlockCameraRatioControll(arg_170_0)

		PaintCameraAdjustOn = arg_170_0
	end
end

function ManhattonDist(arg_171_0, arg_171_1)
	return math.abs(arg_171_0.row - arg_171_1.row) + math.abs(arg_171_0.column - arg_171_1.column)
end

function checkFirstHelpShow(arg_172_0)
	local var_172_0 = getProxy(SettingsProxy)

	if not var_172_0:checkReadHelp(arg_172_0) then
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[arg_172_0].tip
		})
		var_172_0:recordReadHelp(arg_172_0)
	end
end

preOrientation = nil
preNotchFitterEnabled = false

function openPortrait(arg_173_0)
	preOrientation = Input.deviceOrientation:ToString()

	originalPrint("Begining Orientation:" .. preOrientation)

	Screen.autorotateToPortrait = true
	Screen.autorotateToPortraitUpsideDown = true

	cameraPaintViewAdjust(true)
end

function closePortrait(arg_174_0)
	Screen.autorotateToPortrait = false
	Screen.autorotateToPortraitUpsideDown = false

	originalPrint("Closing Orientation:" .. preOrientation)

	Screen.orientation = ScreenOrientation.LandscapeLeft

	local var_174_0 = Timer.New(function()
		Screen.orientation = ScreenOrientation.AutoRotation
	end, 0.2, 1):Start()

	cameraPaintViewAdjust(false)
end

function comma_value(arg_176_0)
	local var_176_0 = arg_176_0
	local var_176_1 = 0

	repeat
		local var_176_2

		var_176_0, var_176_2 = string.gsub(var_176_0, "^(-?%d+)(%d%d%d)", "%1,%2")
	until var_176_2 == 0

	return var_176_0
end

local var_0_18 = 0.2

function SwitchPanel(arg_177_0, arg_177_1, arg_177_2, arg_177_3, arg_177_4, arg_177_5)
	arg_177_3 = defaultValue(arg_177_3, var_0_18)

	if arg_177_5 then
		LeanTween.cancel(go(arg_177_0))
	end

	local var_177_0 = Vector3.New(tf(arg_177_0).localPosition.x, tf(arg_177_0).localPosition.y, tf(arg_177_0).localPosition.z)

	if arg_177_1 then
		var_177_0.x = arg_177_1
	end

	if arg_177_2 then
		var_177_0.y = arg_177_2
	end

	local var_177_1 = LeanTween.move(rtf(arg_177_0), var_177_0, arg_177_3):setEase(LeanTweenType.easeInOutSine)

	if arg_177_4 then
		var_177_1:setDelay(arg_177_4)
	end

	return var_177_1
end

function updateActivityTaskStatus(arg_178_0)
	if IslandTaskActhelper.IsIslandTaskAct(arg_178_0) then
		return
	end

	local var_178_0 = arg_178_0:getConfig("config_id")
	local var_178_1, var_178_2 = getActivityTask(arg_178_0, true)

	if not var_178_2 then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = arg_178_0.id
		})

		return true
	end

	return false
end

function updateCrusingActivityTask(arg_179_0)
	local var_179_0 = getProxy(TaskProxy)
	local var_179_1 = arg_179_0:getNDay()
	local var_179_2 = pg.TimeMgr.GetInstance():GetServerOverWeek(arg_179_0:getStartTime())

	for iter_179_0, iter_179_1 in ipairs(arg_179_0:getConfig("config_data")) do
		local var_179_3 = pg.battlepass_task_group[iter_179_1]

		if var_179_3 and var_179_2 >= var_179_3.group_mask then
			if underscore.any(underscore.flatten(var_179_3.task_group), function(arg_180_0)
				return var_179_0:getTaskVO(arg_180_0) == nil
			end) then
				pg.m02:sendNotification(GAME.CRUSING_CMD, {
					cmd = 1,
					activity_id = arg_179_0.id
				})

				return true
			end
		elseif not var_179_3 then
			warning("battlepass_task_group表中不存在 id = " .. iter_179_1)
		end
	end

	return false
end

function updateCrusingHei5ActivityTask(arg_181_0)
	local var_181_0 = getProxy(TaskProxy)
	local var_181_1 = arg_181_0:getNDay()
	local var_181_2 = pg.TimeMgr.GetInstance():GetServerOverWeek(arg_181_0:getStartTime())

	for iter_181_0, iter_181_1 in ipairs(arg_181_0:getConfig("config_data")) do
		local var_181_3 = pg.black_friday_battlepass_task_group[iter_181_1]

		if var_181_3 and var_181_2 >= var_181_3.group_mask then
			if underscore.any(underscore.flatten(var_181_3.task_group), function(arg_182_0)
				return var_181_0:getTaskVO(arg_182_0) == nil
			end) then
				pg.m02:sendNotification(GAME.CRUSING_CMD_HEI5, {
					cmd = 1,
					activity_id = arg_181_0.id
				})

				return true
			end
		elseif not var_181_3 then
			warning("black_friday_battlepass_task_group表中不存在 id = " .. iter_181_1)
		end
	end

	return false
end

function setShipCardFrame(arg_183_0, arg_183_1, arg_183_2)
	arg_183_0.localScale = Vector3.one
	arg_183_0.anchorMin = Vector2.zero
	arg_183_0.anchorMax = Vector2.one

	local var_183_0 = arg_183_2 or arg_183_1

	GetImageSpriteFromAtlasAsync("shipframe", var_183_0, arg_183_0)

	local var_183_1 = pg.frame_resource[var_183_0]

	if var_183_1 then
		local var_183_2 = var_183_1.param

		arg_183_0.offsetMin = Vector2(var_183_2[1], var_183_2[2])
		arg_183_0.offsetMax = Vector2(var_183_2[3], var_183_2[4])
	else
		arg_183_0.offsetMin = Vector2.zero
		arg_183_0.offsetMax = Vector2.zero
	end
end

function setRectShipCardFrame(arg_184_0, arg_184_1, arg_184_2)
	arg_184_0.localScale = Vector3.one
	arg_184_0.anchorMin = Vector2.zero
	arg_184_0.anchorMax = Vector2.one

	setImageSprite(arg_184_0, LoadSprite("shipframeb", "b" .. (arg_184_2 or arg_184_1)))

	local var_184_0 = "b" .. (arg_184_2 or arg_184_1)
	local var_184_1 = pg.frame_resource[var_184_0]

	if var_184_1 then
		local var_184_2 = var_184_1.param

		arg_184_0.offsetMin = Vector2(var_184_2[1], var_184_2[2])
		arg_184_0.offsetMax = Vector2(var_184_2[3], var_184_2[4])
	else
		arg_184_0.offsetMin = Vector2.zero
		arg_184_0.offsetMax = Vector2.zero
	end
end

function setFrameEffect(arg_185_0, arg_185_1)
	if arg_185_1 then
		local var_185_0 = arg_185_1 .. "(Clone)"
		local var_185_1 = false

		eachChild(arg_185_0, function(arg_186_0)
			setActive(arg_186_0, arg_186_0.name == var_185_0)

			var_185_1 = var_185_1 or arg_186_0.name == var_185_0
		end)

		if not var_185_1 then
			LoadAnyAsync("effect/" .. arg_185_1, "", typeof(GameObject), function(arg_187_0)
				if IsNil(arg_185_0) or findTF(arg_185_0, var_185_0) then
					Object.Destroy(arg_187_0)
				else
					setParent(arg_187_0, arg_185_0)
					setActive(arg_187_0, true)
				end
			end)
		end
	end

	setActive(arg_185_0, arg_185_1)
end

function setProposeMarkIcon(arg_188_0, arg_188_1)
	local var_188_0 = arg_188_0:Find("proposeShipCard(Clone)")
	local var_188_1 = arg_188_1.propose and not arg_188_1:ShowPropose()

	if var_188_0 then
		setActive(var_188_0, var_188_1)
	elseif var_188_1 then
		LoadAnyAsync("ui/proposeShipCard", "", typeof(GameObject), function(arg_189_0)
			if IsNil(arg_188_0) or arg_188_0:Find("proposeShipCard(Clone)") then
				Destroy(arg_189_0)
			else
				setParent(arg_189_0, arg_188_0, false)
			end
		end)
	end
end

function flushShipCard(arg_190_0, arg_190_1)
	local var_190_0 = arg_190_1:rarity2bgPrint()
	local var_190_1 = findTF(arg_190_0, "content/bg")

	GetImageSpriteFromAtlasAsync("bg/star_level_card_" .. var_190_0, "", var_190_1)

	local var_190_2 = findTF(arg_190_0, "content/ship_icon")
	local var_190_3 = arg_190_1 and {
		"shipYardIcon/" .. arg_190_1:getPainting(),
		arg_190_1:getPainting()
	} or {
		"shipYardIcon/unknown",
		""
	}

	GetImageSpriteFromAtlasAsync(var_190_3[1], var_190_3[2], var_190_2)

	local var_190_4 = arg_190_1:getShipType()
	local var_190_5 = findTF(arg_190_0, "content/info/top/type")

	GetImageSpriteFromAtlasAsync("shiptype", shipType2print(var_190_4), var_190_5)
	setText(findTF(arg_190_0, "content/dockyard/lv/Text"), defaultValue(arg_190_1.level, 1))

	local var_190_6 = arg_190_1:getStar()
	local var_190_7 = arg_190_1:getMaxStar()
	local var_190_8 = findTF(arg_190_0, "content/front/stars")

	setActive(var_190_8, true)

	local var_190_9 = findTF(var_190_8, "star_tpl")
	local var_190_10 = var_190_8.childCount

	for iter_190_0 = 1, Ship.CONFIG_MAX_STAR do
		local var_190_11 = var_190_10 < iter_190_0 and cloneTplTo(var_190_9, var_190_8) or var_190_8:GetChild(iter_190_0 - 1)

		setActive(var_190_11, iter_190_0 <= var_190_7)
		triggerToggle(var_190_11, iter_190_0 <= var_190_6)
	end

	local var_190_12 = findTF(arg_190_0, "content/front/frame")
	local var_190_13, var_190_14 = arg_190_1:GetFrameAndEffect()

	setShipCardFrame(var_190_12, var_190_0, var_190_13)
	setFrameEffect(findTF(arg_190_0, "content/front/bg_other"), var_190_14)
	setProposeMarkIcon(arg_190_0:Find("content/dockyard/propose"), arg_190_1)
end

function TweenItemAlphaAndWhite(arg_191_0)
	LeanTween.cancel(arg_191_0)

	local var_191_0 = GetOrAddComponent(arg_191_0, "CanvasGroup")

	var_191_0.alpha = 0

	LeanTween.alphaCanvas(var_191_0, 1, 0.2):setUseEstimatedTime(true)

	local var_191_1 = findTF(arg_191_0.transform, "white_mask")

	if var_191_1 then
		setActive(var_191_1, false)
	end
end

function ClearTweenItemAlphaAndWhite(arg_192_0)
	LeanTween.cancel(arg_192_0)

	GetOrAddComponent(arg_192_0, "CanvasGroup").alpha = 0
end

function getGroupOwnSkins(arg_193_0)
	local var_193_0 = {}
	local var_193_1 = getProxy(ShipSkinProxy):getSkinList()
	local var_193_2 = getProxy(CollectionProxy):getShipGroup(arg_193_0)

	if var_193_2 then
		local var_193_3 = ShipGroup.getSkinList(arg_193_0)

		for iter_193_0, iter_193_1 in ipairs(var_193_3) do
			if iter_193_1.skin_type == ShipSkin.SKIN_TYPE_DEFAULT or table.contains(var_193_1, iter_193_1.id) or iter_193_1.skin_type == ShipSkin.SKIN_TYPE_REMAKE and var_193_2.trans or iter_193_1.skin_type == ShipSkin.SKIN_TYPE_PROPOSE and var_193_2.married == 1 then
				var_193_0[iter_193_1.id] = true
			end
		end
	end

	return var_193_0
end

function split(arg_194_0, arg_194_1)
	local var_194_0 = {}

	if not arg_194_0 then
		return nil
	end

	local var_194_1 = #arg_194_0
	local var_194_2 = 1

	while var_194_2 <= var_194_1 do
		local var_194_3 = string.find(arg_194_0, arg_194_1, var_194_2)

		if var_194_3 == nil then
			table.insert(var_194_0, string.sub(arg_194_0, var_194_2, var_194_1))

			break
		end

		table.insert(var_194_0, string.sub(arg_194_0, var_194_2, var_194_3 - 1))

		if var_194_3 == var_194_1 then
			table.insert(var_194_0, "")

			break
		end

		var_194_2 = var_194_3 + 1
	end

	return var_194_0
end

function NumberToChinese(arg_195_0, arg_195_1)
	local var_195_0 = ""
	local var_195_1 = #arg_195_0

	for iter_195_0 = 1, var_195_1 do
		local var_195_2 = string.sub(arg_195_0, iter_195_0, iter_195_0)

		if var_195_2 ~= "0" or var_195_2 == "0" and not arg_195_1 then
			if arg_195_1 then
				if var_195_1 >= 2 then
					if iter_195_0 == 1 then
						if var_195_2 == "1" then
							var_195_0 = i18n("number_" .. 10)
						else
							var_195_0 = i18n("number_" .. var_195_2) .. i18n("number_" .. 10)
						end
					else
						var_195_0 = var_195_0 .. i18n("number_" .. var_195_2)
					end
				else
					var_195_0 = var_195_0 .. i18n("number_" .. var_195_2)
				end
			else
				var_195_0 = var_195_0 .. i18n("number_" .. var_195_2)
			end
		end
	end

	return var_195_0
end

function getActivityTask(arg_196_0, arg_196_1)
	local var_196_0 = getProxy(TaskProxy)
	local var_196_1 = arg_196_0:getConfig("config_data")
	local var_196_2 = arg_196_0:getNDay(arg_196_0.data1)
	local var_196_3
	local var_196_4
	local var_196_5

	for iter_196_0 = math.max(arg_196_0.data3, 1), math.min(var_196_2, #var_196_1) do
		local var_196_6 = _.flatten({
			var_196_1[iter_196_0]
		})

		for iter_196_1, iter_196_2 in ipairs(var_196_6) do
			local var_196_7 = var_196_0:getTaskById(iter_196_2)

			if var_196_7 then
				return var_196_7.id, var_196_7
			end

			if var_196_4 then
				var_196_5 = var_196_0:getFinishTaskById(iter_196_2)

				if var_196_5 then
					var_196_4 = var_196_5
				elseif arg_196_1 then
					return iter_196_2
				else
					return var_196_4.id, var_196_4
				end
			else
				var_196_4 = var_196_0:getFinishTaskById(iter_196_2)
				var_196_5 = var_196_5 or iter_196_2
			end
		end
	end

	if var_196_4 then
		return var_196_4.id, var_196_4
	else
		return var_196_5
	end
end

function setImageFromImage(arg_197_0, arg_197_1, arg_197_2)
	local var_197_0 = GetComponent(arg_197_0, "Image")

	var_197_0.sprite = GetComponent(arg_197_1, "Image").sprite

	if arg_197_2 then
		var_197_0:SetNativeSize()
	end
end

function skinTimeStamp(arg_198_0)
	local var_198_0, var_198_1, var_198_2, var_198_3 = pg.TimeMgr.GetInstance():parseTimeFrom(arg_198_0)

	if var_198_0 >= 1 then
		return i18n("limit_skin_time_day", var_198_0)
	elseif var_198_0 <= 0 and var_198_1 > 0 then
		return i18n("limit_skin_time_day_min", var_198_1, var_198_2)
	elseif var_198_0 <= 0 and var_198_1 <= 0 and (var_198_2 > 0 or var_198_3 > 0) then
		return i18n("limit_skin_time_min", math.max(var_198_2, 1))
	elseif var_198_0 <= 0 and var_198_1 <= 0 and var_198_2 <= 0 and var_198_3 <= 0 then
		return i18n("limit_skin_time_overtime")
	end
end

function skinCommdityTimeStamp(arg_199_0)
	local var_199_0 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_199_1 = math.max(arg_199_0 - var_199_0, 0)
	local var_199_2 = math.floor(var_199_1 / 86400)

	if var_199_2 > 0 then
		return i18n("time_remaining_tip") .. var_199_2 .. i18n("word_date")
	else
		local var_199_3 = math.floor(var_199_1 / 3600)

		if var_199_3 > 0 then
			return i18n("time_remaining_tip") .. var_199_3 .. i18n("word_hour")
		else
			local var_199_4 = math.floor(var_199_1 / 60)

			if var_199_4 > 0 then
				return i18n("time_remaining_tip") .. var_199_4 .. i18n("word_minute")
			else
				return i18n("time_remaining_tip") .. var_199_1 .. i18n("word_second")
			end
		end
	end
end

function InstagramTimeStamp(arg_200_0)
	local var_200_0 = pg.TimeMgr.GetInstance():GetServerTime() - arg_200_0
	local var_200_1 = var_200_0 / 86400

	if var_200_1 > 1 then
		return i18n("ins_word_day", math.floor(var_200_1))
	else
		local var_200_2 = var_200_0 / 3600

		if var_200_2 > 1 then
			return i18n("ins_word_hour", math.floor(var_200_2))
		else
			local var_200_3 = var_200_0 / 60

			if var_200_3 > 1 then
				return i18n("ins_word_minu", math.floor(var_200_3))
			else
				return i18n("ins_word_minu", 1)
			end
		end
	end
end

function InstagramReplyTimeStamp(arg_201_0)
	local var_201_0 = pg.TimeMgr.GetInstance():GetServerTime() - arg_201_0
	local var_201_1 = var_201_0 / 86400

	if var_201_1 > 1 then
		return i18n1(math.floor(var_201_1) .. "d")
	else
		local var_201_2 = var_201_0 / 3600

		if var_201_2 > 1 then
			return i18n1(math.floor(var_201_2) .. "h")
		else
			local var_201_3 = var_201_0 / 60

			if var_201_3 > 1 then
				return i18n1(math.floor(var_201_3) .. "min")
			else
				return i18n1("1min")
			end
		end
	end
end

function attireTimeStamp(arg_202_0)
	local var_202_0, var_202_1, var_202_2, var_202_3 = pg.TimeMgr.GetInstance():parseTimeFrom(arg_202_0)

	if var_202_0 <= 0 and var_202_1 <= 0 and var_202_2 <= 0 and var_202_3 <= 0 then
		return i18n("limit_skin_time_overtime")
	else
		return i18n("attire_time_stamp", var_202_0, var_202_1, var_202_2)
	end
end

function checkExist(arg_203_0, ...)
	local var_203_0 = {
		...
	}

	for iter_203_0, iter_203_1 in ipairs(var_203_0) do
		if arg_203_0 == nil then
			break
		end

		assert(type(arg_203_0) == "table", "type error : intermediate target should be table")
		assert(type(iter_203_1) == "table", "type error : param should be table")

		if type(arg_203_0[iter_203_1[1]]) == "function" then
			arg_203_0 = arg_203_0[iter_203_1[1]](arg_203_0, unpack(iter_203_1[2] or {}))
		else
			arg_203_0 = arg_203_0[iter_203_1[1]]
		end
	end

	return arg_203_0
end

function AcessWithinNull(arg_204_0, arg_204_1)
	if arg_204_0 == nil then
		return
	end

	assert(type(arg_204_0) == "table")

	return arg_204_0[arg_204_1]
end

function showRepairMsgbox()
	local var_205_0 = {
		text = i18n("msgbox_repair"),
		onCallback = function()
			if PathMgr.FileExists(Application.persistentDataPath .. "/hashes.csv") then
				BundleWizard.Inst:GetGroupMgr("DEFAULT_RES"):StartVerifyForLua()
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
			end
		end
	}
	local var_205_1 = {
		text = i18n("msgbox_repair_l2d"),
		onCallback = function()
			if PathMgr.FileExists(Application.persistentDataPath .. "/hashes-live2d.csv") then
				BundleWizard.Inst:GetGroupMgr("L2D"):StartVerifyForLua()
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
			end
		end
	}
	local var_205_2 = {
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
			var_205_2,
			var_205_1,
			var_205_0
		}
	})
end

function resourceVerify(arg_209_0, arg_209_1)
	if CSharpVersion > 35 then
		BundleWizard.Inst:GetGroupMgr("DEFAULT_RES"):StartVerifyForLua()

		return
	end

	local var_209_0 = Application.persistentDataPath .. "/hashes.csv"
	local var_209_1
	local var_209_2 = PathMgr.ReadAllLines(var_209_0)
	local var_209_3 = {}

	if arg_209_0 then
		setActive(arg_209_0, true)
	else
		pg.UIMgr.GetInstance():LoadingOn()
	end

	local function var_209_4()
		if arg_209_0 then
			setActive(arg_209_0, false)
		else
			pg.UIMgr.GetInstance():LoadingOff()
		end

		print(var_209_1)

		if var_209_1 then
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

	local var_209_5 = var_209_2.Length
	local var_209_6

	local function var_209_7(arg_212_0)
		if arg_212_0 < 0 then
			var_209_4()

			return
		end

		if arg_209_1 then
			setSlider(arg_209_1, 0, var_209_5, var_209_5 - arg_212_0)
		end

		local var_212_0 = string.split(var_209_2[arg_212_0], ",")
		local var_212_1 = var_212_0[1]
		local var_212_2 = var_212_0[3]
		local var_212_3 = PathMgr.getAssetBundle(var_212_1)

		if PathMgr.FileExists(var_212_3) then
			local var_212_4 = PathMgr.ReadAllBytes(PathMgr.getAssetBundle(var_212_1))

			if var_212_2 == HashUtil.CalcMD5(var_212_4) then
				onNextTick(function()
					var_209_7(arg_212_0 - 1)
				end)

				return
			end
		end

		var_209_1 = var_212_1

		var_209_4()
	end

	var_209_7(var_209_5 - 1)
end

function splitByWordEN(arg_214_0, arg_214_1)
	local var_214_0 = string.split(arg_214_0, " ")
	local var_214_1 = ""
	local var_214_2 = ""
	local var_214_3 = arg_214_1:GetComponent(typeof(RectTransform))
	local var_214_4 = arg_214_1:GetComponent(typeof(Text))
	local var_214_5 = var_214_3.rect.width

	for iter_214_0, iter_214_1 in ipairs(var_214_0) do
		local var_214_6 = var_214_2

		var_214_2 = var_214_2 == "" and iter_214_1 or var_214_2 .. " " .. iter_214_1

		setText(arg_214_1, var_214_2)

		if var_214_5 < var_214_4.preferredWidth then
			var_214_1 = var_214_1 == "" and var_214_6 or var_214_1 .. "\n" .. var_214_6
			var_214_2 = iter_214_1
		end

		if iter_214_0 >= #var_214_0 then
			var_214_1 = var_214_1 == "" and var_214_2 or var_214_1 .. "\n" .. var_214_2
		end
	end

	return var_214_1
end

function checkBirthFormat(arg_215_0)
	if #arg_215_0 ~= 8 then
		return false
	end

	local var_215_0 = 0
	local var_215_1 = #arg_215_0

	while var_215_0 < var_215_1 do
		local var_215_2 = string.byte(arg_215_0, var_215_0 + 1)

		if var_215_2 < 48 or var_215_2 > 57 then
			return false
		end

		var_215_0 = var_215_0 + 1
	end

	return true
end

function isHalfBodyLive2D(arg_216_0)
	local var_216_0 = {
		"biaoqiang",
		"z23",
		"lafei",
		"lingbo",
		"mingshi",
		"xuefeng"
	}

	return _.any(var_216_0, function(arg_217_0)
		return arg_217_0 == arg_216_0
	end)
end

function GetServerState(arg_218_0)
	local var_218_0 = -1
	local var_218_1 = 0
	local var_218_2 = 1
	local var_218_3 = 2
	local var_218_4 = NetConst.GetServerStateUrl()

	if PLATFORM_CODE == PLATFORM_CH then
		var_218_4 = string.gsub(var_218_4, "https", "http")
	end

	VersionMgr.Inst:WebRequest(var_218_4, function(arg_219_0, arg_219_1)
		local var_219_0 = true
		local var_219_1 = false

		for iter_219_0 in string.gmatch(arg_219_1, "\"state\":%d") do
			if iter_219_0 ~= "\"state\":1" then
				var_219_0 = false
			end

			var_219_1 = true
		end

		if not var_219_1 then
			var_219_0 = false
		end

		if arg_218_0 ~= nil then
			arg_218_0(var_219_0 and var_218_2 or var_218_1)
		end
	end)
end

function setScrollText(arg_220_0, arg_220_1)
	GetOrAddComponent(arg_220_0, "ScrollText"):SetText(arg_220_1)
end

function changeToScrollText(arg_221_0, arg_221_1)
	local var_221_0 = GetComponent(arg_221_0, typeof(Text))

	assert(var_221_0, "without component<Text>")

	local var_221_1 = arg_221_0:Find("subText")

	if not var_221_1 then
		var_221_1 = cloneTplTo(arg_221_0, arg_221_0, "subText")

		eachChild(arg_221_0, function(arg_222_0)
			setActive(arg_222_0, arg_222_0 == var_221_1)
		end)

		arg_221_0:GetComponent(typeof(Text)).enabled = false
	end

	setScrollText(var_221_1, arg_221_1)
end

function setScrollTextWithSize(arg_223_0, arg_223_1, arg_223_2, arg_223_3)
	local var_223_0 = arg_223_3 < GetPerceptualSize(arg_223_2)

	setActive(arg_223_1, var_223_0)
	setActive(arg_223_0, not var_223_0)

	if var_223_0 then
		setScrollText(arg_223_1, arg_223_2)
	else
		setText(arg_223_0, arg_223_2)
	end
end

local var_0_19
local var_0_20
local var_0_21
local var_0_22

local function var_0_23(arg_224_0, arg_224_1, arg_224_2)
	local var_224_0 = arg_224_0:Find("base")
	local var_224_1, var_224_2, var_224_3 = Equipment.GetInfoTrans(arg_224_1, arg_224_2)

	if arg_224_1.nextValue then
		local var_224_4 = {
			name = arg_224_1.name,
			type = arg_224_1.type,
			value = arg_224_1.nextValue
		}
		local var_224_5, var_224_6 = Equipment.GetInfoTrans(var_224_4, arg_224_2)

		var_224_2 = var_224_2 .. setColorStr("   >   " .. var_224_6, COLOR_GREEN)
	end

	setText(var_224_0:Find("name"), var_224_1)

	if var_224_3 then
		local var_224_7 = "<color=#afff72>(+" .. ys.Battle.BattleConst.UltimateBonus.AuxBoostValue * 100 .. "%)</color>"

		setText(var_224_0:Find("value"), var_224_2 .. var_224_7)
	else
		setText(var_224_0:Find("value"), var_224_2)
	end

	setActive(var_224_0:Find("value/up"), arg_224_1.compare and arg_224_1.compare > 0)
	setActive(var_224_0:Find("value/down"), arg_224_1.compare and arg_224_1.compare < 0)
	triggerToggle(var_224_0, arg_224_1.lock_open)

	if not arg_224_1.lock_open and arg_224_1.sub and #arg_224_1.sub > 0 then
		GetComponent(var_224_0, typeof(Toggle)).enabled = true
	else
		setActive(var_224_0:Find("name/close"), false)
		setActive(var_224_0:Find("name/open"), false)

		GetComponent(var_224_0, typeof(Toggle)).enabled = false
	end
end

local function var_0_24(arg_225_0, arg_225_1, arg_225_2, arg_225_3)
	var_0_23(arg_225_0, arg_225_2, arg_225_3)

	if not arg_225_2.sub or #arg_225_2.sub == 0 then
		return
	end

	var_0_21(arg_225_0:Find("subs"), arg_225_1, arg_225_2.sub, arg_225_3)
end

function var_0_21(arg_226_0, arg_226_1, arg_226_2, arg_226_3)
	removeAllChildren(arg_226_0)
	var_0_22(arg_226_0, arg_226_1, arg_226_2, arg_226_3)
end

function var_0_22(arg_227_0, arg_227_1, arg_227_2, arg_227_3)
	for iter_227_0, iter_227_1 in ipairs(arg_227_2) do
		local var_227_0 = cloneTplTo(arg_227_1, arg_227_0)

		var_0_24(var_227_0, arg_227_1, iter_227_1, arg_227_3)
	end
end

function updateEquipInfo(arg_228_0, arg_228_1, arg_228_2, arg_228_3)
	local var_228_0 = arg_228_0:Find("attr_tpl")

	var_0_21(arg_228_0:Find("attrs"), var_228_0, arg_228_1.attrs, arg_228_3)
	setActive(arg_228_0:Find("skill"), arg_228_2)

	if arg_228_2 then
		var_0_24(arg_228_0:Find("skill/attr"), var_228_0, {
			name = i18n("skill"),
			value = setColorStr(arg_228_2.name, "#FFDE00FF")
		}, arg_228_3)
		setText(arg_228_0:Find("skill/value/Text"), getSkillDescGet(arg_228_2.id))
	end

	setActive(arg_228_0:Find("weapon"), #arg_228_1.weapon.sub > 0)

	if #arg_228_1.weapon.sub > 0 then
		var_0_21(arg_228_0:Find("weapon"), var_228_0, {
			arg_228_1.weapon
		}, arg_228_3)
	end

	setActive(arg_228_0:Find("equip_info"), #arg_228_1.equipInfo.sub > 0)

	if #arg_228_1.equipInfo.sub > 0 then
		var_0_21(arg_228_0:Find("equip_info"), var_228_0, {
			arg_228_1.equipInfo
		}, arg_228_3)
	end

	var_0_24(arg_228_0:Find("part/attr"), var_228_0, {
		name = i18n("equip_info_23")
	}, arg_228_3)

	local var_228_1 = arg_228_0:Find("part/value")
	local var_228_2 = var_228_1:Find("label")
	local var_228_3 = {}
	local var_228_4 = {}

	if #arg_228_1.part[1] == 0 and #arg_228_1.part[2] == 0 then
		setmetatable(var_228_3, {
			__index = function(arg_229_0, arg_229_1)
				return true
			end
		})
		setmetatable(var_228_4, {
			__index = function(arg_230_0, arg_230_1)
				return true
			end
		})
	else
		for iter_228_0, iter_228_1 in ipairs(arg_228_1.part[1]) do
			var_228_3[iter_228_1] = true
		end

		for iter_228_2, iter_228_3 in ipairs(arg_228_1.part[2]) do
			var_228_4[iter_228_3] = true
		end
	end

	local var_228_5 = ShipType.MergeFengFanType(ShipType.FilterOverQuZhuType(ShipType.AllShipType), var_228_3, var_228_4)

	UIItemList.StaticAlign(var_228_1, var_228_2, #var_228_5, function(arg_231_0, arg_231_1, arg_231_2)
		arg_231_1 = arg_231_1 + 1

		if arg_231_0 == UIItemList.EventUpdate then
			local var_231_0 = var_228_5[arg_231_1]

			GetImageSpriteFromAtlasAsync("shiptype", ShipType.Type2CNLabel(var_231_0), arg_231_2)
			setActive(arg_231_2:Find("main"), var_228_3[var_231_0] and not var_228_4[var_231_0])
			setActive(arg_231_2:Find("sub"), var_228_4[var_231_0] and not var_228_3[var_231_0])
			setImageAlpha(arg_231_2, not var_228_3[var_231_0] and not var_228_4[var_231_0] and 0.3 or 1)
		end
	end)
end

function updateEquipUpgradeInfo(arg_232_0, arg_232_1, arg_232_2)
	local var_232_0 = arg_232_0:Find("attr_tpl")

	var_0_21(arg_232_0:Find("attrs"), var_232_0, arg_232_1.attrs, arg_232_2)
	setActive(arg_232_0:Find("weapon"), #arg_232_1.weapon.sub > 0)

	if #arg_232_1.weapon.sub > 0 then
		var_0_21(arg_232_0:Find("weapon"), var_232_0, {
			arg_232_1.weapon
		}, arg_232_2)
	end

	setActive(arg_232_0:Find("equip_info"), #arg_232_1.equipInfo.sub > 0)

	if #arg_232_1.equipInfo.sub > 0 then
		var_0_21(arg_232_0:Find("equip_info"), var_232_0, {
			arg_232_1.equipInfo
		}, arg_232_2)
	end
end

function SetCanvasOverrideSorting(arg_233_0, arg_233_1)
	local var_233_0 = arg_233_0.parent

	arg_233_0:SetParent(pg.LayerWeightMgr.GetInstance().uiOrigin, false)

	if isActive(arg_233_0) then
		GetOrAddComponent(arg_233_0, typeof(Canvas)).overrideSorting = arg_233_1
	else
		setActive(arg_233_0, true)

		GetOrAddComponent(arg_233_0, typeof(Canvas)).overrideSorting = arg_233_1

		setActive(arg_233_0, false)
	end

	arg_233_0:SetParent(var_233_0, false)
end

function SetTFLayerOrder(arg_234_0, arg_234_1)
	local var_234_0 = {}
	local var_234_1 = arg_234_0:GetComponentsInChildren(typeof(Renderer), true):ToTable()

	table.insertto(var_234_0, var_234_1)

	local var_234_2 = arg_234_0:GetComponentsInChildren(typeof(Canvas), true):ToTable()

	table.insertto(var_234_0, var_234_2)

	for iter_234_0, iter_234_1 in ipairs(var_234_0) do
		iter_234_1.sortingOrder = arg_234_1
	end
end

function createNewGameObject(arg_235_0, arg_235_1)
	local var_235_0 = GameObject.New()

	if arg_235_0 then
		var_235_0.name = "model"
	end

	var_235_0.layer = arg_235_1 or Layer.UI

	return GetOrAddComponent(var_235_0, "RectTransform")
end

function CreateShell(arg_236_0)
	if type(arg_236_0) ~= "table" and type(arg_236_0) ~= "userdata" then
		return arg_236_0
	end

	local var_236_0 = setmetatable({
		__index = arg_236_0
	}, arg_236_0)

	return setmetatable({}, var_236_0)
end

function CameraFittingSettin(arg_237_0)
	local var_237_0 = GetComponent(arg_237_0, typeof(Camera))
	local var_237_1 = 1.7777777777777777
	local var_237_2 = Screen.width / Screen.height

	if var_237_2 < var_237_1 then
		local var_237_3 = var_237_2 / var_237_1

		var_237_0.rect = var_0_0.Rect.New(0, (1 - var_237_3) / 2, 1, var_237_3)
	end
end

function SwitchSpecialChar(arg_238_0, arg_238_1)
	if PLATFORM_CODE ~= PLATFORM_US then
		arg_238_0 = arg_238_0:gsub(" ", " ")
		arg_238_0 = arg_238_0:gsub("\t", "    ")
	end

	if not arg_238_1 then
		arg_238_0 = arg_238_0:gsub("\n", " ")
	end

	return arg_238_0
end

function AfterCheck(arg_239_0, arg_239_1)
	local var_239_0 = {}

	for iter_239_0, iter_239_1 in ipairs(arg_239_0) do
		var_239_0[iter_239_0] = iter_239_1[1]()
	end

	arg_239_1()

	for iter_239_2, iter_239_3 in ipairs(arg_239_0) do
		if var_239_0[iter_239_2] ~= iter_239_3[1]() then
			iter_239_3[2]()
		end

		var_239_0[iter_239_2] = iter_239_3[1]()
	end
end

function CompareFuncs(arg_240_0, arg_240_1)
	local var_240_0 = {}

	local function var_240_1(arg_241_0, arg_241_1)
		var_240_0[arg_241_0] = var_240_0[arg_241_0] or {}
		var_240_0[arg_241_0][arg_241_1] = var_240_0[arg_241_0][arg_241_1] or arg_240_0[arg_241_0](arg_241_1)

		return var_240_0[arg_241_0][arg_241_1]
	end

	return function(arg_242_0, arg_242_1)
		local var_242_0 = 1

		while var_242_0 <= #arg_240_0 do
			local var_242_1 = var_240_1(var_242_0, arg_242_0)
			local var_242_2 = var_240_1(var_242_0, arg_242_1)

			if var_242_1 == var_242_2 then
				var_242_0 = var_242_0 + 1
			else
				return var_242_1 < var_242_2
			end
		end

		return tobool(arg_240_1)
	end
end

function DropResultIntegration(arg_243_0)
	local var_243_0 = {}
	local var_243_1 = 1

	while var_243_1 <= #arg_243_0 do
		local var_243_2 = arg_243_0[var_243_1].type
		local var_243_3 = arg_243_0[var_243_1].id

		var_243_0[var_243_2] = var_243_0[var_243_2] or {}

		if var_243_0[var_243_2][var_243_3] then
			local var_243_4 = arg_243_0[var_243_0[var_243_2][var_243_3]]
			local var_243_5 = table.remove(arg_243_0, var_243_1)

			var_243_4.count = var_243_4.count + var_243_5.count
		else
			var_243_0[var_243_2][var_243_3] = var_243_1
			var_243_1 = var_243_1 + 1
		end
	end

	local var_243_6 = {
		function(arg_244_0)
			local var_244_0 = arg_244_0.type
			local var_244_1 = arg_244_0.id

			if var_244_0 == DROP_TYPE_SHIP then
				return 1
			elseif var_244_0 == DROP_TYPE_RESOURCE then
				if var_244_1 == 1 then
					return 2
				else
					return 3
				end
			elseif var_244_0 == DROP_TYPE_ITEM then
				if var_244_1 == 59010 then
					return 4
				elseif var_244_1 == 59900 then
					return 5
				else
					local var_244_2 = Item.getConfigData(var_244_1)
					local var_244_3 = var_244_2 and var_244_2.type or 0

					if var_244_3 == 9 then
						return 6
					elseif var_244_3 == 5 then
						return 7
					elseif var_244_3 == 4 then
						return 8
					elseif var_244_3 == 7 then
						return 9
					end
				end
			elseif var_244_0 == DROP_TYPE_VITEM and var_244_1 == 59011 then
				return 4
			end

			return 100
		end,
		function(arg_245_0)
			local var_245_0

			if arg_245_0.type == DROP_TYPE_SHIP then
				var_245_0 = pg.ship_data_statistics[arg_245_0.id]
			elseif arg_245_0.type == DROP_TYPE_ITEM then
				var_245_0 = Item.getConfigData(arg_245_0.id)
			end

			return (var_245_0 and var_245_0.rarity or 0) * -1
		end,
		function(arg_246_0)
			return arg_246_0.id
		end
	}

	table.sort(arg_243_0, CompareFuncs(var_243_6))
end

local function var_0_25()
	local var_247_0 = {}
	local var_247_1 = pg.TimeMgr.GetInstance():GetServerTime()

	for iter_247_0, iter_247_1 in ipairs(pg.login.all) do
		if pg.login[iter_247_1].date ~= "stop" then
			local var_247_2, var_247_3 = parseTimeConfig(pg.login[iter_247_1].date)

			assert(not var_247_3)

			if pg.TimeMgr.GetInstance():inTime(var_247_2, var_247_1) then
				table.insert(var_247_0, iter_247_1)
			end
		end
	end

	local function var_247_4(arg_248_0)
		local var_248_0 = pg.login[arg_248_0].effective_channel

		if type(var_248_0) == "table" then
			return var_248_0
		end

		if not var_248_0 or var_248_0 <= 0 then
			return {}
		end

		return {
			var_248_0
		}
	end

	local var_247_5 = {}

	if PLATFORM_CODE == PLATFORM_CH then
		local var_247_6 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()

		for iter_247_2, iter_247_3 in ipairs(var_247_0) do
			local var_247_7 = var_247_4(iter_247_3)

			if _.any(var_247_7, function(arg_249_0)
				return arg_249_0 == var_247_6
			end) or #var_247_7 == 0 then
				table.insert(var_247_5, iter_247_3)
			end
		end
	else
		for iter_247_4, iter_247_5 in ipairs(var_247_0) do
			if #var_247_4(iter_247_5) == 0 then
				table.insert(var_247_5, iter_247_5)
			end
		end
	end

	if #var_247_5 <= 0 then
		return 1
	end

	if #var_247_5 == 1 then
		return var_247_5[1]
	end

	table.sort(var_247_5, function(arg_250_0, arg_250_1)
		local var_250_0 = var_247_4(arg_250_0)
		local var_250_1 = var_247_4(arg_250_1)

		if #var_250_0 == #var_250_1 then
			return arg_250_1 < arg_250_0
		else
			return #var_250_0 > #var_250_1
		end
	end)

	return var_247_5[1]
end

function getLoginConfig()
	if LOGIN_HX and PlayerProxy.GetDeviceMaxPlayerLevel() <= pg.gameset.LOGIN_HX_LV.key_value then
		return false, "login", "", false, ""
	end

	local var_251_0 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_251_1 = var_0_25()
	local var_251_2 = pg.login[var_251_1].login_static

	var_251_2 = var_251_2 ~= "" and var_251_2 or "login"

	local var_251_3 = pg.login[var_251_1].login_cri
	local var_251_4 = var_251_3 ~= "" and true or false
	local var_251_5 = pg.login[var_251_1].op_play == 1 and true or false
	local var_251_6 = noEmptyStr(pg.login[var_251_1].op_time)
	local var_251_7 = ""

	if not var_251_6 or var_251_6 == "stop" then
		var_251_5 = false
	else
		local var_251_8, var_251_9 = parseTimeConfig(pg.login[var_251_1].date)

		assert(not var_251_9)

		var_251_7 = table.concat(var_251_8[2][1])

		if not pg.TimeMgr.GetInstance():inTime(var_251_8, var_251_0) then
			var_251_5 = false
		end
	end

	return var_251_4, var_251_4 and var_251_3 or var_251_2, pg.login[var_251_1].bgm, var_251_5, var_251_7
end

function setIntimacyIcon(arg_252_0, arg_252_1, arg_252_2)
	local var_252_0 = {}
	local var_252_1

	seriesAsync({
		function(arg_253_0)
			if arg_252_0.childCount > 0 then
				var_252_1 = arg_252_0:GetChild(0)

				arg_253_0()
			else
				LoadAnyAsync("template/intimacytpl", "", typeof(GameObject), function(arg_254_0)
					if arg_252_0.childCount == 0 then
						var_252_1 = tf(arg_254_0)

						setParent(var_252_1, arg_252_0)
						arg_253_0()
					end
				end)
			end
		end,
		function(arg_255_0)
			setImageAlpha(var_252_1, arg_252_2 and 0 or 1)
			eachChild(var_252_1, function(arg_256_0)
				setActive(arg_256_0, false)
			end)

			if arg_252_2 then
				local var_255_0 = var_252_1:Find(arg_252_2 .. "(Clone)")

				if not var_255_0 then
					LoadAnyAsync("ui/" .. arg_252_2, "", typeof(GameObject), function(arg_257_0)
						setParent(arg_257_0, var_252_1)
						setActive(arg_257_0, true)
					end)
				else
					setActive(var_255_0, true)
				end
			elseif arg_252_1 then
				setImageSprite(var_252_1, LoadSprite("energy", arg_252_1), true)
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

function switch(arg_260_0, arg_260_1, arg_260_2, ...)
	while type(arg_260_1[arg_260_0]) ~= "function" do
		if arg_260_1[arg_260_0] == nil then
			return existCall(arg_260_2, ...)
		else
			arg_260_0 = arg_260_1[arg_260_0]
		end
	end

	return arg_260_1[arg_260_0](...)
end

function parseTimeConfig(arg_261_0)
	if type(arg_261_0[1]) == "table" then
		return arg_261_0[2], arg_261_0[1]
	else
		return arg_261_0
	end
end

local var_0_27 = {
	__add = function(arg_262_0, arg_262_1)
		return NewPos(arg_262_0.x + arg_262_1.x, arg_262_0.y + arg_262_1.y)
	end,
	__sub = function(arg_263_0, arg_263_1)
		return NewPos(arg_263_0.x - arg_263_1.x, arg_263_0.y - arg_263_1.y)
	end,
	__mul = function(arg_264_0, arg_264_1)
		if type(arg_264_1) == "number" then
			return NewPos(arg_264_0.x * arg_264_1, arg_264_0.y * arg_264_1)
		else
			return NewPos(arg_264_0.x * arg_264_1.x, arg_264_0.y * arg_264_1.y)
		end
	end,
	__eq = function(arg_265_0, arg_265_1)
		return arg_265_0.x == arg_265_1.x and arg_265_0.y == arg_265_1.y
	end,
	__tostring = function(arg_266_0)
		return arg_266_0.x .. "_" .. arg_266_0.y
	end
}

function NewPos(arg_267_0, arg_267_1)
	assert(arg_267_0 and arg_267_1)

	local var_267_0 = setmetatable({
		x = arg_267_0,
		y = arg_267_1
	}, var_0_27)

	function var_267_0.SqrMagnitude(arg_268_0)
		return arg_268_0.x * arg_268_0.x + arg_268_0.y * arg_268_0.y
	end

	function var_267_0.Normalize(arg_269_0)
		local var_269_0 = arg_269_0:SqrMagnitude()

		if var_269_0 > 1e-05 then
			return arg_269_0 * (1 / math.sqrt(var_269_0))
		else
			return NewPos(0, 0)
		end
	end

	return var_267_0
end

local var_0_28

function Timekeeping()
	warning(Time.realtimeSinceStartup - (var_0_28 or Time.realtimeSinceStartup), Time.realtimeSinceStartup)

	var_0_28 = Time.realtimeSinceStartup
end

function GetRomanDigit(arg_271_0)
	return (string.char(226, 133, 160 + (arg_271_0 - 1)))
end

function GetRomanDigitPlus(arg_272_0)
	if arg_272_0 > 0 and arg_272_0 <= 10 then
		return GetRomanDigit(arg_272_0)
	else
		return switch(arg_272_0, {
			[11] = function()
				return "XI"
			end
		}, function()
			return arg_272_0
		end)
	end
end

function quickPlayAnimator(arg_275_0, arg_275_1)
	arg_275_0:GetComponent(typeof(Animator)):Play(arg_275_1, -1, 0)
end

function quickCheckAndPlayAnimator(arg_276_0, arg_276_1)
	local var_276_0 = arg_276_0:GetComponent(typeof(Animator))

	var_276_0.enabled = true

	local var_276_1 = Animator.StringToHash(arg_276_1)

	if var_276_0:HasState(0, var_276_1) then
		var_276_0:Play(arg_276_1, -1, 0)
	end
end

function quickPlayAnimation(arg_277_0, arg_277_1)
	local var_277_0 = arg_277_0:GetComponent(typeof(Animation))

	var_277_0:Stop()
	var_277_0:Play(arg_277_1)
end

function getSurveyUrl(arg_278_0)
	local var_278_0 = pg.survey_data_template[arg_278_0]
	local var_278_1

	if not IsUnityEditor then
		if PLATFORM_CODE == PLATFORM_CH then
			local var_278_2 = getProxy(UserProxy):GetCacheGatewayInServerLogined()

			if var_278_2 == PLATFORM_ANDROID then
				if LuaHelper.GetCHPackageType() == PACKAGE_TYPE_BILI then
					var_278_1 = var_278_0.main_url
				else
					var_278_1 = var_278_0.uo_url
				end
			elseif var_278_2 == PLATFORM_IPHONEPLAYER then
				var_278_1 = var_278_0.ios_url
			end
		elseif PLATFORM_CODE == PLATFORM_US or PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_KR then
			var_278_1 = var_278_0.main_url
		end
	else
		var_278_1 = var_278_0.main_url
	end

	local var_278_3 = getProxy(PlayerProxy):getRawData().id
	local var_278_4 = getProxy(UserProxy):getRawData().arg2 or ""
	local var_278_5
	local var_278_6 = PLATFORM == PLATFORM_ANDROID and 1 or PLATFORM == PLATFORM_IPHONEPLAYER and 2 or 3
	local var_278_7 = getProxy(UserProxy):getRawData()
	local var_278_8 = getProxy(ServerProxy):getRawData()[var_278_7 and var_278_7.server or 0]
	local var_278_9 = var_278_8 and var_278_8.id or ""
	local var_278_10 = getProxy(PlayerProxy):getRawData().level
	local var_278_11 = var_278_3 .. "_" .. arg_278_0
	local var_278_12 = var_278_1
	local var_278_13 = {
		var_278_3,
		var_278_4,
		var_278_6,
		var_278_9,
		var_278_10,
		var_278_11
	}

	if var_278_12 then
		for iter_278_0, iter_278_1 in ipairs(var_278_13) do
			var_278_12 = string.gsub(var_278_12, "$" .. iter_278_0, tostring(iter_278_1))
		end
	end

	originalPrint("survey url", tostring(var_278_12))

	return var_278_12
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

function FilterVarchar(arg_280_0)
	assert(type(arg_280_0) == "string" or type(arg_280_0) == "table")

	if arg_280_0 == "" then
		return nil
	end

	return arg_280_0
end

function getGameset(arg_281_0)
	local var_281_0 = pg.gameset[arg_281_0]

	assert(var_281_0)

	return {
		var_281_0.key_value,
		var_281_0.description
	}
end

function getDorm3dGameset(arg_282_0)
	local var_282_0 = pg.dorm3d_set[arg_282_0]

	assert(var_282_0)

	return {
		var_282_0.key_value_int,
		var_282_0.key_value_varchar
	}
end

function GetChargePrice(arg_283_0)
	if PLATFORM_CODE == PLATFORM_US then
		return math.floor(arg_283_0 / 100) .. "." .. arg_283_0 - math.floor(arg_283_0 / 100) * 100
	else
		return arg_283_0
	end
end

function GetItemsOverflowDic(arg_284_0)
	arg_284_0 = arg_284_0 or {}

	local var_284_0 = {
		[DROP_TYPE_ITEM] = {},
		[DROP_TYPE_RESOURCE] = {},
		[DROP_TYPE_EQUIP] = 0,
		[DROP_TYPE_SHIP] = 0,
		[DROP_TYPE_WORLD_ITEM] = 0
	}

	while #arg_284_0 > 0 do
		local var_284_1 = table.remove(arg_284_0)

		switch(var_284_1.type, {
			[DROP_TYPE_ITEM] = function()
				if var_284_1:getConfig("open_directly") == 1 then
					for iter_285_0, iter_285_1 in ipairs(var_284_1:getConfig("display_icon")) do
						local var_285_0 = Drop.Create(iter_285_1)

						var_285_0.count = var_285_0.count * var_284_1.count

						table.insert(arg_284_0, var_285_0)
					end
				elseif var_284_1:getSubClass():IsShipExpType() then
					var_284_0[var_284_1.type][var_284_1.id] = defaultValue(var_284_0[var_284_1.type][var_284_1.id], 0) + var_284_1.count
				end
			end,
			[DROP_TYPE_RESOURCE] = function()
				var_284_0[var_284_1.type][var_284_1.id] = defaultValue(var_284_0[var_284_1.type][var_284_1.id], 0) + var_284_1.count
			end,
			[DROP_TYPE_EQUIP] = function()
				var_284_0[var_284_1.type] = var_284_0[var_284_1.type] + var_284_1.count
			end,
			[DROP_TYPE_SHIP] = function()
				var_284_0[var_284_1.type] = var_284_0[var_284_1.type] + var_284_1.count
			end,
			[DROP_TYPE_WORLD_ITEM] = function()
				var_284_0[var_284_1.type] = var_284_0[var_284_1.type] + var_284_1.count
			end
		})
	end

	return var_284_0
end

function CheckOverflow(arg_290_0, arg_290_1)
	local var_290_0 = {}
	local var_290_1 = arg_290_0[DROP_TYPE_RESOURCE][PlayerConst.ResGold] or 0
	local var_290_2 = arg_290_0[DROP_TYPE_RESOURCE][PlayerConst.ResOil] or 0
	local var_290_3 = arg_290_0[DROP_TYPE_EQUIP]
	local var_290_4 = arg_290_0[DROP_TYPE_SHIP]
	local var_290_5 = getProxy(PlayerProxy):getRawData()
	local var_290_6 = false

	if arg_290_1 then
		local var_290_7 = var_290_5:OverStore(PlayerConst.ResStoreGold, var_290_1)
		local var_290_8 = var_290_5:OverStore(PlayerConst.ResStoreOil, var_290_2)

		if var_290_7 > 0 or var_290_8 > 0 then
			var_290_0.isStoreOverflow = {
				var_290_7,
				var_290_8
			}
		end
	else
		if var_290_1 > 0 and var_290_5:GoldMax(var_290_1) then
			return false, "gold"
		end

		if var_290_2 > 0 and var_290_5:OilMax(var_290_2) then
			return false, "oil"
		end
	end

	var_290_0.isExpBookOverflow = {}

	for iter_290_0, iter_290_1 in pairs(arg_290_0[DROP_TYPE_ITEM]) do
		local var_290_9 = Item.getConfigData(iter_290_0)

		if getProxy(BagProxy):getItemCountById(iter_290_0) + iter_290_1 > var_290_9.max_num then
			table.insert(var_290_0.isExpBookOverflow, iter_290_0)
		end
	end

	local var_290_10 = getProxy(EquipmentProxy):getCapacity()

	if var_290_3 > 0 and var_290_10 >= var_290_5:getMaxEquipmentBag() then
		return false, "equip"
	end

	local var_290_11 = getProxy(BayProxy):getShipCount()

	if var_290_4 > 0 and var_290_4 + var_290_11 > var_290_5:getMaxShipBag() then
		return false, "ship"
	end

	return true, var_290_0
end

function CheckEquipLimit(arg_291_0)
	local var_291_0 = {}

	for iter_291_0, iter_291_1 in pairs(arg_291_0) do
		if iter_291_1.type == DROP_TYPE_EQUIP then
			local var_291_1 = iter_291_1:getConfig("group")

			if pg.equip_data_limit[var_291_1] then
				var_291_0[var_291_1] = defaultValue(var_291_0[var_291_1], 0) + iter_291_1.count
			end
		end
	end

	local var_291_2 = {}

	for iter_291_2, iter_291_3 in pairs(var_291_0) do
		local var_291_3 = pg.equip_data_limit[iter_291_2]
		local var_291_4 = pg.equip_data_template.get_id_list_by_group[iter_291_2]
		local var_291_5 = underscore.reduce(var_291_4, 0, function(arg_292_0, arg_292_1)
			local var_292_0 = getProxy(EquipmentProxy):getEquipmentById(arg_292_1)

			return arg_292_0 + (var_292_0 and var_292_0.count or 0) + getProxy(BayProxy):GetEquipCountInShips(arg_292_1)
		end)

		if var_291_5 + iter_291_3 > var_291_3.max then
			table.insert(var_291_2, {
				iter_291_2,
				var_291_5 + iter_291_3 - var_291_3.max
			})
		end
	end

	if #var_291_2 == 0 then
		return false
	end

	return var_291_2
end

function CheckShipExpOverflow(arg_293_0)
	local var_293_0 = getProxy(BagProxy)

	for iter_293_0, iter_293_1 in pairs(arg_293_0[DROP_TYPE_ITEM]) do
		if var_293_0:getItemCountById(iter_293_0) + iter_293_1 > Item.getConfigData(iter_293_0).max_num then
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

function RegisterDetailButton(arg_294_0, arg_294_1, arg_294_2)
	Drop.Change(arg_294_2)
	switch(arg_294_2.type, {
		[DROP_TYPE_ITEM] = function()
			if Item.StaticIsExchangeSkinType(arg_294_2:getConfig("type"), arg_294_2:getConfig("virtual_type")) then
				local var_295_0 = Item.New({
					id = arg_294_2.id
				})
				local var_295_1 = var_295_0:getConfig("usage_arg")
				local var_295_2 = var_295_1[3]

				if var_295_0:IsVItemSkinCoupon() or Item.InTimeLimitSkinAssigned(arg_294_2.id) then
					var_295_2 = table.mergeArray(var_295_1[2], var_295_2, true)
				end

				local var_295_3 = {}

				for iter_295_0, iter_295_1 in ipairs(var_295_1[2]) do
					var_295_3[iter_295_1] = true
				end

				onButton(arg_294_0, arg_294_1, function()
					arg_294_0:closeView()
					pg.m02:sendNotification(GAME.LOAD_LAYERS, {
						parentContext = getProxy(ContextProxy):getCurrentContext(),
						context = Context.New({
							viewComponent = NewSelectSkinLayer,
							mediator = NewSkinAtlasMediator,
							data = {
								mode = SelectSkinLayer.MODE_VIEW,
								itemId = arg_294_2.id,
								selectableSkinList = underscore.map(var_295_2, function(arg_297_0)
									return SelectableSkin.New({
										id = arg_297_0,
										isTimeLimit = var_295_3[arg_297_0] or false
									})
								end)
							}
						})
					})
				end, SFX_PANEL)
				setActive(arg_294_1, true)
			elseif arg_294_2:getConfig("usage") ~= ItemUsage.EX_RE_MAP then
				local var_295_4 = getProxy(TechnologyProxy):getItemCanUnlockBluePrint(arg_294_2.id) and "tech" or arg_294_2:getConfig("type")

				if var_0_29[var_295_4] then
					local var_295_5 = {
						item2Row = true,
						content = i18n(var_0_29[var_295_4]),
						itemList = underscore.map(arg_294_2:getConfig("display_icon"), function(arg_298_0)
							return Drop.Create(arg_298_0)
						end)
					}

					if var_295_4 == 11 then
						onButton(arg_294_0, arg_294_1, function()
							arg_294_0:emit(BaseUI.ON_DROP_LIST_OWN, var_295_5)
						end, SFX_PANEL)
					else
						onButton(arg_294_0, arg_294_1, function()
							arg_294_0:emit(BaseUI.ON_DROP_LIST, var_295_5)
						end, SFX_PANEL)
					end
				end

				setActive(arg_294_1, tobool(var_0_29[var_295_4]))
			end
		end,
		[DROP_TYPE_EQUIP] = function()
			onButton(arg_294_0, arg_294_1, function()
				arg_294_0:emit(BaseUI.ON_DROP, arg_294_2)
			end, SFX_PANEL)
			setActive(arg_294_1, true)
		end,
		[DROP_TYPE_SPWEAPON] = function()
			onButton(arg_294_0, arg_294_1, function()
				arg_294_0:emit(BaseUI.ON_DROP, arg_294_2)
			end, SFX_PANEL)
			setActive(arg_294_1, true)
		end,
		[DROP_TYPE_GALLERY] = function()
			onButton(arg_294_0, arg_294_1, function()
				arg_294_0:emit(BaseUI.ON_NEW_STYLE_DROP, {
					useDeepShow = true,
					drop = arg_294_2
				})
			end, SFX_PANEL)
			setActive(arg_294_1, true)
		end
	}, function()
		setActive(arg_294_1, false)
	end)
end

function RegisterNewStyleDetailButton(arg_308_0, arg_308_1, arg_308_2)
	Drop.Change(arg_308_2)
	switch(arg_308_2.type, {
		[DROP_TYPE_ITEM] = function()
			local var_309_0 = getProxy(TechnologyProxy):getItemCanUnlockBluePrint(arg_308_2.id) and "tech" or arg_308_2:getConfig("type")

			if var_0_29[var_309_0] then
				local var_309_1 = {
					useDeepShow = true,
					showOwn = var_309_0 == 11,
					content = i18n(var_0_29[var_309_0]),
					itemList = underscore.map(arg_308_2:getConfig("display_icon"), function(arg_310_0)
						return Drop.Create(arg_310_0)
					end)
				}

				onButton(arg_308_0, arg_308_1, function()
					arg_308_0:emit(BaseUI.ON_NEW_STYLE_ITEMS, var_309_1)
				end, SFX_PANEL)
			end

			setActive(arg_308_1, tobool(var_0_29[var_309_0]))
		end
	}, function()
		setActive(arg_308_1, false)
	end)
end

function UpdateOwnDisplay(arg_313_0, arg_313_1)
	local var_313_0, var_313_1 = arg_313_1:getOwnedCount()

	setActive(arg_313_0, var_313_1 and var_313_0 > 0)

	if var_313_1 and var_313_0 > 0 then
		setText(arg_313_0:Find("label"), i18n("word_own1"))
		setText(arg_313_0:Find("Text"), var_313_0)
	end
end

function Damp(arg_314_0, arg_314_1, arg_314_2)
	arg_314_1 = Mathf.Max(1, arg_314_1)

	local var_314_0 = Mathf.Epsilon

	if arg_314_1 < var_314_0 or var_314_0 > Mathf.Abs(arg_314_0) then
		return arg_314_0
	end

	if arg_314_2 < var_314_0 then
		return 0
	end

	local var_314_1 = -4.605170186

	return arg_314_0 * (1 - Mathf.Exp(var_314_1 * arg_314_2 / arg_314_1))
end

function parseEquipCode(arg_315_0)
	local var_315_0 = {}

	if arg_315_0 and arg_315_0 ~= "" then
		local var_315_1 = base64.dec(arg_315_0)

		var_315_0 = string.split(var_315_1, "/")
		var_315_0[5], var_315_0[6] = unpack(string.split(var_315_0[5], "\\"))

		if #var_315_0 < 6 or arg_315_0 ~= base64.enc(table.concat({
			table.concat(underscore.first(var_315_0, 5), "/"),
			var_315_0[6]
		}, "\\")) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_illegal"))

			var_315_0 = {}
		end
	end

	for iter_315_0 = 1, 6 do
		var_315_0[iter_315_0] = var_315_0[iter_315_0] and tonumber(var_315_0[iter_315_0], 32) or 0
	end

	return var_315_0
end

function buildEquipCode(arg_316_0)
	local var_316_0 = underscore.map(arg_316_0:getAllEquipments(), function(arg_317_0)
		return ConversionBase(32, arg_317_0 and arg_317_0.id or 0)
	end)
	local var_316_1 = {
		table.concat(var_316_0, "/"),
		ConversionBase(32, checkExist(arg_316_0:GetSpWeapon(), {
			"id"
		}) or 0)
	}

	return base64.enc(table.concat(var_316_1, "\\"))
end

function buildEquipAndSpCode(arg_318_0, arg_318_1)
	local var_318_0 = underscore.map(arg_318_0, function(arg_319_0)
		return ConversionBase(32, arg_319_0 and arg_319_0.id or 0)
	end)
	local var_318_1 = {
		table.concat(var_318_0, "/"),
		ConversionBase(32, checkExist(arg_318_1, {
			"id"
		}) or 0)
	}

	return base64.enc(table.concat(var_318_1, "\\"))
end

function setDirectorSpeed(arg_320_0, arg_320_1)
	GetComponent(arg_320_0, typeof(TimelineSpeed)):SetTimelineSpeed(arg_320_1)
end

function setDefaultZeroMetatable(arg_321_0)
	return setmetatable(arg_321_0, {
		__index = function(arg_322_0, arg_322_1)
			if rawget(arg_322_0, arg_322_1) == nil then
				arg_322_0[arg_322_1] = 0
			end

			return arg_322_0[arg_322_1]
		end
	})
end

function checkABExist(arg_323_0)
	if EDITOR_TOOL then
		return AssetBundleHelper.BundleExist(arg_323_0)
	else
		return PathMgr.FileExists(PathMgr.getAssetBundle(arg_323_0))
	end
end

function compareNumber(arg_324_0, arg_324_1, arg_324_2)
	return switch(arg_324_1, {
		[">"] = function()
			return arg_324_0 > arg_324_2
		end,
		[">="] = function()
			return arg_324_0 >= arg_324_2
		end,
		["="] = function()
			return arg_324_0 == arg_324_2
		end,
		["<"] = function()
			return arg_324_0 < arg_324_2
		end,
		["<="] = function()
			return arg_324_0 <= arg_324_2
		end
	})
end

function ArabicToRoman(arg_330_0)
	local var_330_0 = {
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

	local function var_330_1(arg_331_0, arg_331_1)
		return select(2, arg_331_0:gsub(arg_331_1, ""))
	end

	local var_330_2 = ""

	while arg_330_0 > 0 do
		for iter_330_0, iter_330_1 in pairs(var_330_0) do
			local var_330_3 = iter_330_1[2]
			local var_330_4 = iter_330_1[1]

			while var_330_4 <= arg_330_0 do
				var_330_2 = var_330_2 .. var_330_3
				arg_330_0 = arg_330_0 - var_330_4
			end
		end
	end

	if arg_330_0 > 10000 then
		local var_330_5 = var_330_1(var_330_2, "M")

		var_330_2 = "M*" .. var_330_5 .. " " .. var_330_2
	end

	return var_330_2
end

function stringInset(arg_332_0, ...)
	for iter_332_0, iter_332_1 in ipairs({
		...
	}) do
		arg_332_0 = string.gsub(arg_332_0, "$" .. iter_332_0, iter_332_1)
	end

	return arg_332_0
end

function StringStartsWith(arg_333_0, arg_333_1)
	return string.sub(arg_333_0, 1, string.len(arg_333_1)) == arg_333_1
end

function GetActTimeDesc(arg_334_0, arg_334_1, arg_334_2, arg_334_3, arg_334_4, arg_334_5, arg_334_6, arg_334_7, arg_334_8)
	if arg_334_0 then
		arg_334_1 = false
	end

	if arg_334_1 then
		return i18n("act_remaster_time_desc", arg_334_2, arg_334_3, arg_334_4, arg_334_5)
	else
		local var_334_0 = arg_334_6
		local var_334_1 = arg_334_7
		local var_334_2 = arg_334_8
		local var_334_3 = var_334_0
		local var_334_4 = var_334_1
		local var_334_5 = var_334_2

		if var_334_0 == "23" and var_334_1 == "59" and var_334_2 == "59" then
			var_334_3 = "24"

			local var_334_6 = "0"
			local var_334_7 = "0"
		end

		if arg_334_0 then
			if var_334_0 == "00" and var_334_1 == "00" and var_334_2 == "00" then
				return i18n("act_remaster_time_desc_with_hours_without_ch", arg_334_2, arg_334_3, arg_334_4, arg_334_5 - 1, "23", "59", "59")
			else
				return i18n("act_remaster_time_desc_with_hours_without_ch", arg_334_2, arg_334_3, arg_334_4, arg_334_5, var_334_0, var_334_1, var_334_2)
			end
		else
			return i18n("act_remaster_time_desc_with_hours", arg_334_2, arg_334_3, arg_334_4, arg_334_5, var_334_3)
		end
	end
end

function addSubLayer(arg_335_0, arg_335_1, arg_335_2, arg_335_3, arg_335_4)
	if arg_335_2 then
		while arg_335_1.parent do
			arg_335_1 = arg_335_1.parent
		end
	end

	local var_335_0 = {
		parentContext = arg_335_1,
		context = arg_335_0,
		callback = arg_335_3
	}

	var_335_0 = arg_335_4 and table.merge(var_335_0, arg_335_4) or var_335_0

	pg.m02:sendNotification(GAME.LOAD_LAYERS, var_335_0)
end

function PackIntToString(arg_336_0, arg_336_1)
	return tostring(arg_336_0) .. "," .. tostring(arg_336_1)
end

function UnpackIntFromString(arg_337_0)
	local var_337_0, var_337_1 = string.match(arg_337_0, "(%-?%d+),(%-?%d+)")

	return tonumber(var_337_0), tonumber(var_337_1)
end

function getRandomIdxByWeights(arg_338_0)
	local var_338_0 = 0

	for iter_338_0, iter_338_1 in ipairs(arg_338_0) do
		var_338_0 = var_338_0 + iter_338_1
	end

	assert(var_338_0 ~= 0, "总权重为0")

	local var_338_1 = math.random(1, var_338_0)
	local var_338_2 = 0

	for iter_338_2, iter_338_3 in ipairs(arg_338_0) do
		var_338_2 = var_338_2 + iter_338_3

		if var_338_1 <= var_338_2 then
			return iter_338_2
		end
	end

	return #arg_338_0
end
