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

local var_0_2 = setmetatable({}, {
	__mode = "k"
})

function UpdateNpcTag(arg_20_0, arg_20_1, arg_20_2, arg_20_3)
	if IsNil(arg_20_0) then
		return
	end

	local var_20_0 = tobool(arg_20_1 and arg_20_1:isActivityNpc()) and arg_20_2 ~= false

	setActive(arg_20_0, var_20_0)

	if not var_20_0 then
		return
	end

	local var_20_1 = arg_20_0:GetComponent(typeof(Image))

	if IsNil(var_20_1) then
		return
	end

	local var_20_2 = var_0_2[var_20_1]

	if not var_20_2 then
		var_20_2 = {
			sprite = var_20_1.sprite,
			size = var_20_1.rectTransform.sizeDelta
		}
		var_0_2[var_20_1] = var_20_2
	end

	if arg_20_1:getGroupId() == pg.gameset.special_npc_flag.key_value then
		GetImageSpriteFromAtlasAsync("ui/CommonUI_atlas", arg_20_3 or "npc_tag", arg_20_0, true)
	else
		var_0_1[var_20_1] = nil
		var_20_1.enabled = true
		var_20_1.sprite = var_20_2.sprite
		var_20_1.rectTransform.sizeDelta = var_20_2.size
	end
end

function SetAction(arg_21_0, arg_21_1, arg_21_2)
	local var_21_0 = GetComponent(arg_21_0, "SkeletonAnimation").AnimationState

	var_21_0:SetAnimation(0, arg_21_1, defaultValue(arg_21_2, true))
	var_21_0:Update(Time.deltaTime)
end

function SetActionCallback(arg_22_0, arg_22_1)
	GetOrAddComponent(arg_22_0, typeof(SpineAnimUI)):SetActionCallBack(arg_22_1)
end

function emojiText(arg_23_0, arg_23_1)
	local var_23_0 = GetComponent(arg_23_0, "TextMesh")
	local var_23_1 = GetComponent(arg_23_0, "MeshRenderer")
	local var_23_2 = Shader.Find("UI/Unlit/Transparent")
	local var_23_3 = var_23_1.materials
	local var_23_4 = {
		var_23_3[0]
	}
	local var_23_5 = {}
	local var_23_6 = 0
	local var_23_7 = {}
	local var_23_8 = string.gsub(arg_23_1, "#(%d+)#", function(arg_24_0)
		if not var_23_5[arg_24_0] then
			var_23_6 = var_23_6 + 1
			var_23_7["emoji" .. arg_24_0] = Material.New(var_23_2)

			table.insert(var_23_4, mat)

			var_23_5[arg_24_0] = var_23_6

			local var_24_0 = var_23_6
		end

		return "<quad material=" .. var_23_6 .. " />"
	end)
	local var_23_9 = AssetBundleHelper.LoadManyAssets("emojis", underscore.keys(var_23_7))

	for iter_23_0, iter_23_1 in ipairs(underscore.keys(var_23_7)) do
		var_23_7[iter_23_1].mainTexture = var_23_9[iter_23_0]
	end

	var_23_0.text = var_23_8
	var_23_1.materials = var_23_4
end

function setPaintingImg(arg_25_0, arg_25_1)
	local var_25_0 = LoadSprite("painting/" .. arg_25_1) or LoadSprite("painting/unknown")

	setImageSprite(arg_25_0, var_25_0)
	resetAspectRatio(arg_25_0)
end

local var_0_3 = {}
local var_0_4 = {
	pifu = "skin_card_shift",
	biandui = "formation_shift"
}

function checkCullResume(arg_26_0, arg_26_1)
	if IsNil(arg_26_0) then
		return true
	end

	local var_26_0 = arg_26_1

	if not var_26_0 then
		local var_26_1 = GetComponent(arg_26_0, "CanvasRenderer")

		var_26_0 = not IsNil(var_26_1) and not ReflectionHelp.RefCallMethodEx(typeof("UnityEngine.CanvasRenderer"), "GetMaterial", var_26_1, {
			typeof("System.Int32")
		}, {
			0
		})
	end

	if var_26_0 then
		local var_26_2 = arg_26_0:GetComponentsInChildren(typeof(var_0_0.UI.Graphic)):ToTable()

		for iter_26_0, iter_26_1 in ipairs(var_26_2) do
			iter_26_1:SetAllDirty()
		end

		return false
	end

	return true
end

function PaintingShiftTransform(arg_27_0, arg_27_1, arg_27_2)
	local var_27_0 = arg_27_0.parent:GetComponent(typeof(RectTransform))
	local var_27_1 = var_0_4[arg_27_1]

	if var_27_1 ~= nil and arg_27_2 ~= nil then
		local var_27_2 = pg.ship_skin_newmainui_shift[arg_27_2.skinID]

		if var_27_2 then
			local var_27_3 = var_27_2[var_27_1]

			var_27_0.localEulerAngles = Vector3(0, 0, var_27_3[5] and var_27_3[5] or 0)

			return
		end
	end

	var_27_0.localEulerAngles = Vector3(0, 0, 0)
end

function checkPaintingPrefab(arg_28_0, arg_28_1, arg_28_2, arg_28_3, arg_28_4)
	local var_28_0 = findTF(arg_28_0, "fitter")

	assert(var_28_0, "请添加子物体fitter")
	removeAllChildren(var_28_0)

	local var_28_1 = GetOrAddComponent(var_28_0, "PaintingScaler")

	var_28_1.FrameName = arg_28_2 or ""
	var_28_1.Tween = 1

	local var_28_2 = arg_28_4 or "painting/"
	local var_28_3 = arg_28_1

	if not arg_28_3 and checkABExist(var_28_2 .. arg_28_1 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. arg_28_1, 0) ~= 0 then
		arg_28_1 = arg_28_1 .. "_n"
	end

	return var_28_0, arg_28_1, var_28_3, var_28_2
end

function onLoadedPaintingPrefab(arg_29_0, arg_29_1, arg_29_2)
	setParent(arg_29_0, arg_29_1, false)

	local var_29_0 = findTF(arg_29_0, "Touch")

	if not IsNil(var_29_0) then
		setActive(var_29_0, false)
	end

	local var_29_1 = findTF(arg_29_0, "Drag")

	if not IsNil(var_29_1) then
		setActive(var_29_1, false)
	end

	local var_29_2 = findTF(arg_29_0, "hx")

	if not IsNil(var_29_2) then
		setActive(var_29_2, HXSet.isHx())
	end

	ShipExpressionHelper.SetExpression(arg_29_0, arg_29_2)
end

function setColorCount(arg_30_0, arg_30_1, arg_30_2)
	setText(arg_30_0, string.format(arg_30_1 < arg_30_2 and "<color=" .. COLOR_RED .. ">%d</color>/%d" or "%d/%d", arg_30_1, arg_30_2))
end

function customColorCount(arg_31_0, arg_31_1, arg_31_2, arg_31_3, arg_31_4)
	arg_31_0.text = _customColorCount(arg_31_1, arg_31_2, arg_31_3, arg_31_4)
end

function _customColorCount(arg_32_0, arg_32_1, arg_32_2, arg_32_3)
	local var_32_0 = arg_32_0 < arg_32_1 and arg_32_3 or arg_32_2

	return string.format("<color=" .. var_32_0 .. ">%d</color>/%d" or "%d/%d", arg_32_0, arg_32_1)
end

function setColorStr(arg_33_0, arg_33_1)
	return "<color=" .. arg_33_1 .. ">" .. arg_33_0 .. "</color>"
end

function setSizeStr(arg_34_0, arg_34_1)
	local var_34_0, var_34_1 = string.gsub(arg_34_0, "[<]size=%d+[>]", "<size=" .. arg_34_1 .. ">")

	if var_34_1 == 0 then
		var_34_0 = "<size=" .. arg_34_1 .. ">" .. var_34_0 .. "</size>"
	end

	return var_34_0
end

function getBgm(arg_35_0, arg_35_1)
	local var_35_0 = pg.voice_bgm[arg_35_0]

	if pg.CriMgr.GetInstance():IsDefaultBGM() then
		return var_35_0 and var_35_0.default_bgm or nil
	elseif var_35_0 then
		if var_35_0.special_bgm and type(var_35_0.special_bgm) == "table" and #var_35_0.special_bgm > 0 and _.all(var_35_0.special_bgm, function(arg_36_0)
			return type(arg_36_0) == "table" and #arg_36_0 > 2 and type(arg_36_0[2]) == "number"
		end) then
			local var_35_1 = Clone(var_35_0.special_bgm)

			table.sort(var_35_1, function(arg_37_0, arg_37_1)
				return arg_37_0[2] > arg_37_1[2]
			end)

			local var_35_2 = ""

			_.each(var_35_1, function(arg_38_0)
				if var_35_2 ~= "" then
					return
				end

				local var_38_0 = arg_38_0[1]
				local var_38_1 = arg_38_0[3]

				switch(var_38_0, {
					function()
						local var_39_0 = var_38_1[1]
						local var_39_1 = var_38_1[2]

						if #var_39_0 == 1 then
							if var_39_0[1] ~= "always" then
								return
							end
						elseif not pg.TimeMgr.GetInstance():inTime(var_39_0) then
							return
						end

						_.each(var_39_1, function(arg_40_0)
							if var_35_2 ~= "" then
								return
							end

							if #arg_40_0 == 2 and pg.TimeMgr.GetInstance():inPeriod(arg_40_0[1]) then
								var_35_2 = arg_40_0[2]
							elseif #arg_40_0 == 3 and pg.TimeMgr.GetInstance():inPeriod(arg_40_0[1], arg_40_0[2]) then
								var_35_2 = arg_40_0[3]
							end
						end)
					end,
					function()
						local var_41_0 = false
						local var_41_1 = ""

						_.each(var_38_1, function(arg_42_0)
							if #arg_42_0 ~= 2 or var_41_0 then
								return
							end

							if pg.NewStoryMgr.GetInstance():IsPlayed(arg_42_0[1]) then
								var_35_2 = arg_42_0[2]

								if var_35_2 ~= "" then
									var_41_1 = var_35_2
								else
									var_35_2 = var_41_1
								end
							else
								var_41_0 = true
							end
						end)
					end,
					function()
						if not arg_35_1 then
							return
						end

						_.each(var_38_1, function(arg_44_0)
							if #arg_44_0 == 2 and arg_44_0[1] == arg_35_1 then
								var_35_2 = arg_44_0[2]

								return
							end
						end)
					end
				})
			end)

			return var_35_2 ~= "" and var_35_2 or var_35_0.bgm
		else
			return var_35_0 and var_35_0.bgm or nil
		end
	else
		return nil
	end
end

function playStory(arg_45_0, arg_45_1)
	pg.NewStoryMgr.GetInstance():Play(arg_45_0, arg_45_1)
end

function errorMessage(arg_46_0)
	local var_46_0 = ERROR_MESSAGE[arg_46_0]

	if var_46_0 == nil then
		var_46_0 = ERROR_MESSAGE[9999] .. ":" .. arg_46_0
	end

	return var_46_0
end

function errorTip(arg_47_0, arg_47_1, ...)
	local var_47_0 = pg.gametip[arg_47_0 .. "_error"]
	local var_47_1

	if var_47_0 then
		var_47_1 = var_47_0.tip
	else
		var_47_1 = pg.gametip.common_error.tip
	end

	local var_47_2 = arg_47_0 .. "_error_" .. arg_47_1

	if pg.gametip[var_47_2] then
		local var_47_3 = i18n(var_47_2, ...)

		return var_47_1 .. var_47_3
	else
		local var_47_4 = "common_error_" .. arg_47_1

		if pg.gametip[var_47_4] then
			local var_47_5 = i18n(var_47_4, ...)

			return var_47_1 .. var_47_5
		else
			local var_47_6 = errorMessage(arg_47_1)

			return var_47_1 .. arg_47_1 .. ":" .. var_47_6
		end
	end
end

function colorNumber(arg_48_0, arg_48_1)
	local var_48_0 = "@COLOR_SCOPE"
	local var_48_1 = {}

	arg_48_0 = string.gsub(arg_48_0, "<color=#%x+>", function(arg_49_0)
		table.insert(var_48_1, arg_49_0)

		return var_48_0
	end)
	arg_48_0 = string.gsub(arg_48_0, "%d+%.?%d*%%*", function(arg_50_0)
		return "<color=" .. arg_48_1 .. ">" .. arg_50_0 .. "</color>"
	end)

	if #var_48_1 > 0 then
		local var_48_2 = 0

		return (string.gsub(arg_48_0, var_48_0, function(arg_51_0)
			var_48_2 = var_48_2 + 1

			return var_48_1[var_48_2]
		end))
	else
		return arg_48_0
	end
end

function getBounds(arg_52_0)
	local var_52_0 = LuaHelper.GetWorldCorners(rtf(arg_52_0))
	local var_52_1 = Bounds.New(var_52_0[0], Vector3.zero)

	var_52_1:Encapsulate(var_52_0[2])

	return var_52_1
end

local function var_0_5(arg_53_0, arg_53_1)
	arg_53_0.localScale = Vector3.one
	arg_53_0.anchorMin = Vector2.zero
	arg_53_0.anchorMax = Vector2.one
	arg_53_0.offsetMin = Vector2(arg_53_1[1], arg_53_1[2])
	arg_53_0.offsetMax = Vector2(-arg_53_1[3], -arg_53_1[4])
end

local var_0_6 = {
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
local var_0_7 = {
	["IconColorful(Clone)"] = 1,
	["Item_duang5(Clone)"] = 99,
	specialFrame = 2
}

function setFrame(arg_54_0, arg_54_1, arg_54_2)
	arg_54_1 = tostring(arg_54_1)

	local var_54_0, var_54_1 = unpack((string.split(arg_54_1, "_")))

	if var_54_1 or tonumber(var_54_0) > 5 then
		arg_54_2 = arg_54_2 or "frame" .. arg_54_1
	end

	GetImageSpriteFromAtlasAsync("weaponframes", "frame", arg_54_0)

	local var_54_2 = arg_54_2 and Color.white or Color.NewHex(ItemRarity.Rarity2FrameHexColor(var_54_0 and tonumber(var_54_0) or ItemRarity.Gray))

	setImageColor(arg_54_0, var_54_2)

	local var_54_3 = findTF(arg_54_0, "specialFrame")

	if arg_54_2 then
		if var_54_3 then
			setActive(var_54_3, true)
		else
			var_54_3 = cloneTplTo(arg_54_0, arg_54_0, "specialFrame")

			removeAllChildren(var_54_3)
		end

		var_0_5(var_54_3, var_0_6[arg_54_2] or var_0_6.other)
		GetImageSpriteFromAtlasAsync("weaponframes", arg_54_2, var_54_3)
	elseif var_54_3 then
		setActive(var_54_3, false)
	end
end

local var_0_8 = setmetatable({}, {
	__mode = "k"
})

function setIconColorful(arg_55_0, arg_55_1, arg_55_2, arg_55_3)
	arg_55_3 = arg_55_3 or {
		[ItemRarity.SSR] = {
			name = "IconColorful",
			active = function(arg_56_0, arg_56_1)
				return not arg_56_1.noIconColorful and arg_56_0 == ItemRarity.SSR
			end
		}
	}

	local var_55_0 = findTF(arg_55_0, "icon_bg/frame")

	var_0_8[var_55_0] = var_0_8[var_55_0] or {}

	local var_55_1 = var_0_8[var_55_0]

	for iter_55_0, iter_55_1 in pairs(arg_55_3) do
		local var_55_2 = iter_55_1.name
		local var_55_3 = iter_55_1.active(arg_55_1, arg_55_2)

		var_55_1[var_55_2] = var_55_3 and true or false

		local var_55_4 = var_55_0:Find(var_55_2 .. "(Clone)")

		if var_55_4 then
			setActive(var_55_4, var_55_3)
		elseif var_55_3 then
			LoadAnyAsync("ui/" .. var_55_2, "", typeof(GameObject), function(arg_57_0)
				if IsNil(arg_55_0) or var_55_0:Find(var_55_2 .. "(Clone)") then
					Object.Destroy(arg_57_0)
				else
					local var_57_0 = var_0_7[arg_57_0.name] or 999
					local var_57_1 = underscore.range(var_55_0.childCount):chain():map(function(arg_58_0)
						return var_55_0:GetChild(arg_58_0 - 1)
					end):map(function(arg_59_0)
						return var_0_7[arg_59_0.name] or 0
					end):value()
					local var_57_2 = 0

					for iter_57_0 = #var_57_1, 1, -1 do
						if var_57_0 > var_57_1[iter_57_0] then
							var_57_2 = iter_57_0

							break
						end
					end

					setParent(arg_57_0, var_55_0)
					tf(arg_57_0):SetSiblingIndex(var_57_2)

					local var_57_3 = var_0_8[var_55_0]

					setActive(arg_57_0, var_57_3 ~= nil and var_57_3[var_55_2] == true)
				end
			end)
		end
	end
end

function setIconStars(arg_60_0, arg_60_1, arg_60_2)
	local var_60_0 = findTF(arg_60_0, "icon_bg/startpl")
	local var_60_1 = findTF(arg_60_0, "icon_bg/stars")

	if var_60_1 and var_60_0 then
		setActive(var_60_1, false)
		setActive(var_60_0, false)
	end

	if not var_60_1 or not arg_60_1 then
		return
	end

	for iter_60_0 = 1, math.max(arg_60_2, var_60_1.childCount) do
		setActive(iter_60_0 > var_60_1.childCount and cloneTplTo(var_60_0, var_60_1) or var_60_1:GetChild(iter_60_0 - 1), iter_60_0 <= arg_60_2)
	end

	setActive(var_60_1, true)
end

local function var_0_9(arg_61_0, arg_61_1)
	local var_61_0 = findTF(arg_61_0, "icon_bg/slv")

	if not IsNil(var_61_0) then
		setActive(var_61_0, arg_61_1 > 0)
		setText(findTF(var_61_0, "Text"), arg_61_1)
	end
end

function setIconName(arg_62_0, arg_62_1, arg_62_2)
	local var_62_0 = findTF(arg_62_0, "name")

	if not IsNil(var_62_0) then
		setText(var_62_0, arg_62_1)
		setTextAlpha(var_62_0, (arg_62_2.hideName or arg_62_2.anonymous) and 0 or 1)
	end
end

function setIconCount(arg_63_0, arg_63_1)
	local var_63_0 = findTF(arg_63_0, "icon_bg/count")

	if not IsNil(var_63_0) then
		setText(var_63_0, arg_63_1 and (type(arg_63_1) ~= "number" or arg_63_1 > 0) and arg_63_1 or "")
	end
end

function updateEquipment(arg_64_0, arg_64_1, arg_64_2)
	arg_64_2 = arg_64_2 or {}

	assert(arg_64_1, "equipmentVo can not be nil.")

	local var_64_0 = EquipmentRarity.Rarity2Print(arg_64_1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_64_0, findTF(arg_64_0, "icon_bg"))
	setFrame(findTF(arg_64_0, "icon_bg/frame"), var_64_0)

	local var_64_1 = findTF(arg_64_0, "icon_bg/icon")

	var_0_5(var_64_1, {
		16,
		16,
		16,
		16
	})
	GetImageSpriteFromAtlasAsync("equips/" .. arg_64_1:getConfig("icon"), "", var_64_1)
	setIconStars(arg_64_0, true, arg_64_1:getConfig("rarity"))
	var_0_9(arg_64_0, arg_64_1:getConfig("level") - 1)
	setIconName(arg_64_0, arg_64_1:getConfig("name"), arg_64_2)
	setIconCount(arg_64_0, arg_64_1.count)
	setIconColorful(arg_64_0, arg_64_1:getConfig("rarity") - 1, arg_64_2)
end

function updateItem(arg_65_0, arg_65_1, arg_65_2)
	arg_65_2 = arg_65_2 or {}

	local var_65_0 = ItemRarity.Rarity2Print(arg_65_1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_65_0, findTF(arg_65_0, "icon_bg"))

	local var_65_1

	if arg_65_1:getConfig("type") == 9 then
		var_65_1 = "frame_design"
	elseif arg_65_1:getConfig("type") == 100 then
		var_65_1 = "frame_dorm"
	elseif arg_65_1.id == 44004 then
		var_65_1 = "frame8_1"
	elseif arg_65_2.frame then
		var_65_1 = arg_65_2.frame
	end

	setFrame(findTF(arg_65_0, "icon_bg/frame"), var_65_0, var_65_1)

	local var_65_2 = findTF(arg_65_0, "icon_bg/icon")
	local var_65_3 = arg_65_1.icon or arg_65_1:getConfig("icon")

	if arg_65_1:getConfig("type") == Item.LOVE_LETTER_TYPE then
		assert(arg_65_1.extra, "without extra data")

		var_65_3 = "SquareIcon/" .. ShipGroup.getDefaultSkin(arg_65_1.extra).painting
	end

	GetImageSpriteFromAtlasAsync(var_65_3, "", var_65_2)
	setIconStars(arg_65_0, false)
	setIconName(arg_65_0, arg_65_1:getName(), arg_65_2)
	setIconColorful(arg_65_0, arg_65_1:getConfig("rarity"), arg_65_2)
end

function updateIslandUnlock(arg_66_0, arg_66_1)
	local var_66_0 = arg_66_1:getConfigTable().cmd_icon

	setIslandRarityFrame(arg_66_0, arg_66_1)
	setActive(findTF(arg_66_0, "icon_bg/count_bg"), false)
	GetImageSpriteFromAtlasAsync("island/" .. var_66_0, "", findTF(arg_66_0, "icon_bg/icon"))
	setIconName(arg_66_0, "", {})
end

function updateIslandInvitation(arg_67_0, arg_67_1)
	local var_67_0 = pg.island_chara_template[arg_67_1.id].invite_item
	local var_67_1 = pg.island_item_data_template[var_67_0].icon

	setIslandRarityFrame(arg_67_0, arg_67_1)
	setActive(findTF(arg_67_0, "icon_bg/count_bg"), arg_67_1.count > 0)
	setText(findTF(arg_67_0, "icon_bg/count_bg/count"), arg_67_1.count)
	GetImageSpriteFromAtlasAsync("island/" .. var_67_1, "", findTF(arg_67_0, "icon_bg/icon"))
	setIconName(arg_67_0, "", {})
end

function updateIslandItem(arg_68_0, arg_68_1)
	local var_68_0 = arg_68_1:getConfigTable().icon
	local var_68_1 = arg_68_1:getConfigTable().name

	setIslandRarityFrame(arg_68_0, arg_68_1)
	setActive(findTF(arg_68_0, "icon_bg/count_bg"), arg_68_1.count > 0)
	setText(findTF(arg_68_0, "icon_bg/count_bg/count"), arg_68_1.count)
	GetImageSpriteFromAtlasAsync("island/" .. var_68_0, "", findTF(arg_68_0, "icon_bg/icon"))
	setIconName(arg_68_0, var_68_1, {})
end

function updateIslandFurniture(arg_69_0, arg_69_1)
	local var_69_0 = arg_69_1:getConfigTable().rarity
	local var_69_1 = arg_69_1:getConfigTable().icon
	local var_69_2 = arg_69_1:getConfigTable().name

	setIslandRarityFrame(arg_69_0, arg_69_1)
	setActive(findTF(arg_69_0, "icon_bg/count_bg"), arg_69_1.count > 0)
	setText(findTF(arg_69_0, "icon_bg/count_bg/count"), arg_69_1.count)
	GetImageSpriteFromAtlasAsync("island/IslandFurnitureIcon/" .. var_69_1, "", findTF(arg_69_0, "icon_bg/icon"))
	setIconName(arg_69_0, var_69_2, {})
end

function updateDefaultIconTpl(arg_70_0, arg_70_1, arg_70_2)
	arg_70_2 = arg_70_2 or {}

	local var_70_0 = arg_70_1:getDropRarity()
	local var_70_1 = ItemRarity.Rarity2Print(var_70_0)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_70_1, arg_70_0:Find("icon_bg"))
	setFrame(arg_70_0:Find("icon_bg/frame"), var_70_1)

	local var_70_2 = arg_70_0:Find("icon_bg/icon")

	for iter_70_0, iter_70_1 in ipairs({
		arg_70_1:getIcon(),
		arg_70_1:getDefaultIcon()
	}) do
		if noEmptyStr(iter_70_1) and checkABExist(iter_70_1) then
			GetImageSpriteFromAtlasAsync(iter_70_1, "", var_70_2)

			break
		end
	end

	setIconStars(arg_70_0, false)
	setIconName(arg_70_0, arg_70_1:getName(), arg_70_2)
	setIconColorful(arg_70_0, var_70_0, arg_70_2)
end

function updateIslandDefaultIconTpl(arg_71_0, arg_71_1, arg_71_2)
	GetImageSpriteFromAtlasAsync(arg_71_1:getIcon(), "", findTF(arg_71_0, "icon_bg/icon"))
	setActive(findTF(arg_71_0, "icon_bg/count_bg"), arg_71_1.count > 0)
	setText(findTF(arg_71_0, "icon_bg/count_bg/count"), arg_71_1.count)
	setIconName(arg_71_0, arg_71_1:getName(), {})
	setIslandRarityFrame(arg_71_0, arg_71_1)
end

function setIslandRarityFrame(arg_72_0, arg_72_1)
	local var_72_0 = arg_72_1:getIslandRarity()
	local var_72_1 = IslandItemRarity.Rarity2FrameName(var_72_0)

	GetImageSpriteFromAtlasAsync("island/islandframe", var_72_1, findTF(arg_72_0, "icon_bg"))

	if not IsNil(findTF(arg_72_0, "icon_bg/frame")) then
		GetImageSpriteFromAtlasAsync("island/islandframe", var_72_1, findTF(arg_72_0, "icon_bg/frame"))
	end
end

function getIslandSeasonPtInfo()
	local var_73_0 = pg.island_set.season_pt_show.key_value_int
	local var_73_1 = pg.island_item_data_template[var_73_0]

	return {
		name = var_73_1.name,
		icon = var_73_1.icon
	}
end

function updateIslandSeasonPt(arg_74_0, arg_74_1)
	local var_74_0 = Drop.New({
		type = DROP_TYPE_ISLAND_ITEM,
		id = pg.island_set.season_pt_show.key_value_int,
		count = arg_74_1.count
	})

	updateIslandItem(arg_74_0, var_74_0)
end

function updateIslandCardDiy(arg_75_0, arg_75_1)
	GetImageSpriteFromAtlasAsync(arg_75_1:getIcon(), "", findTF(arg_75_0, "icon_bg/icon"))
	setActive(findTF(arg_75_0, "icon_bg/count_bg"), arg_75_1.count > 0)
	setText(findTF(arg_75_0, "icon_bg/count_bg/count"), arg_75_1.count)
	setIconName(arg_75_0, arg_75_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_75_0, arg_75_1)
end

function updateIslandSpeedupTicket(arg_76_0, arg_76_1)
	local var_76_0 = arg_76_1:getConfigTable().icon

	GetImageSpriteFromAtlasAsync("island/" .. var_76_0, "", findTF(arg_76_0, "icon_bg/icon"))
	setActive(findTF(arg_76_0, "icon_bg/count_bg"), arg_76_1.count > 0)
	setText(findTF(arg_76_0, "icon_bg/count_bg/count"), arg_76_1.count)
	setIconName(arg_76_0, arg_76_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_76_0, arg_76_1)
end

function updateIslandSkin(arg_77_0, arg_77_1)
	local var_77_0 = arg_77_1:getConfigTable().icon

	GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. var_77_0, "", findTF(arg_77_0, "icon_bg/icon"))
	setActive(findTF(arg_77_0, "icon_bg/count_bg"), arg_77_1.count > 0)
	setText(findTF(arg_77_0, "icon_bg/count_bg/count"), arg_77_1.count)
	setIconName(arg_77_0, arg_77_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_77_0, arg_77_1)
end

function updateIslandDress(arg_78_0, arg_78_1)
	local var_78_0 = arg_78_1:getConfigTable().icon

	GetImageSpriteFromAtlasAsync("island/IslandDressIcon/" .. var_78_0, "", findTF(arg_78_0, "icon_bg/icon"))
	setActive(findTF(arg_78_0, "icon_bg/count_bg"), arg_78_1.count > 0)
	setText(findTF(arg_78_0, "icon_bg/count_bg/count"), arg_78_1.count)
	setIconName(arg_78_0, arg_78_1:getConfigTable().name, {})
	setIslandRarityFrame(arg_78_0, arg_78_1)
end

function updateIslandWatherCollect(arg_79_0, arg_79_1)
	local var_79_0 = arg_79_1:getConfigTable().icon
	local var_79_1 = arg_79_1:getConfigTable().name

	setText(findTF(arg_79_0, "icon_bg/count"), arg_79_1.count)
	GetImageSpriteFromAtlasAsync("island/" .. var_79_0, "", findTF(arg_79_0, "icon_bg/icon"))
	setIconName(arg_79_0, var_79_1, {})
	setIslandRarityFrame(arg_79_0, arg_79_1)
end

function updateWorldItem(arg_80_0, arg_80_1, arg_80_2)
	arg_80_2 = arg_80_2 or {}

	local var_80_0 = ItemRarity.Rarity2Print(arg_80_1:getConfig("rarity"))

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_80_0, findTF(arg_80_0, "icon_bg"))
	setFrame(findTF(arg_80_0, "icon_bg/frame"), var_80_0)

	local var_80_1 = findTF(arg_80_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(arg_80_1.icon or arg_80_1:getConfig("icon"), "", var_80_1)
	setIconStars(arg_80_0, false)
	setIconName(arg_80_0, arg_80_1:getConfig("name"), arg_80_2)

	if arg_80_1.id == 101 then
		originalPrint(" >>>>>>>>>> setting 101")
	end

	setIconColorful(arg_80_0, arg_80_1:getConfig("rarity"), arg_80_2)
end

function updateWorldCollection(arg_81_0, arg_81_1, arg_81_2)
	arg_81_2 = arg_81_2 or {}

	assert(arg_81_1:getConfigTable(), "world_collection_file_template 和 world_collection_record_template 表中找不到配置: " .. arg_81_1.id)

	local var_81_0 = arg_81_1:getDropRarity()
	local var_81_1 = ItemRarity.Rarity2Print(var_81_0)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_81_1, findTF(arg_81_0, "icon_bg"))
	setFrame(findTF(arg_81_0, "icon_bg/frame"), var_81_1)

	local var_81_2 = findTF(arg_81_0, "icon_bg/icon")
	local var_81_3 = WorldCollectionProxy.GetCollectionType(arg_81_1.id) == WorldCollectionProxy.WorldCollectionType.FILE and "shoucangguangdie" or "shoucangjiaojuan"

	GetImageSpriteFromAtlasAsync("props/" .. var_81_3, "", var_81_2)
	setIconStars(arg_81_0, false)
	setIconName(arg_81_0, arg_81_1:getName(), arg_81_2)
	setIconColorful(arg_81_0, var_81_0, arg_81_2)
end

function updateWorldBuff(arg_82_0, arg_82_1, arg_82_2)
	arg_82_2 = arg_82_2 or {}

	local var_82_0 = pg.world_SLGbuff_data[arg_82_1]

	assert(var_82_0, "找不到大世界buff配置: " .. arg_82_1)

	local var_82_1 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_82_1, findTF(arg_82_0, "icon_bg"))
	setFrame(findTF(arg_82_0, "icon_bg/frame"), var_82_1)

	local var_82_2 = findTF(arg_82_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("world/buff/" .. var_82_0.icon, "", var_82_2)

	local var_82_3 = arg_82_0:Find("icon_bg/stars")

	if not IsNil(var_82_3) then
		setActive(var_82_3, false)
	end

	local var_82_4 = findTF(arg_82_0, "name")

	if not IsNil(var_82_4) then
		setText(var_82_4, var_82_0.name)
	end

	local var_82_5 = findTF(arg_82_0, "icon_bg/count")

	if not IsNil(var_82_5) then
		SetActive(var_82_5, false)
	end
end

function updateShip(arg_83_0, arg_83_1, arg_83_2)
	arg_83_2 = arg_83_2 or {}

	local var_83_0 = arg_83_1:rarity2bgPrint()
	local var_83_1 = arg_83_1:getPainting()

	if arg_83_2.anonymous then
		var_83_0 = "1"
		var_83_1 = "unknown"
	end

	if arg_83_2.unknown_small then
		var_83_1 = "unknown_small"
	end

	local var_83_2 = findTF(arg_83_0, "icon_bg/new")

	if var_83_2 then
		if arg_83_2.isSkin then
			setActive(var_83_2, not arg_83_2.isTimeLimit and arg_83_2.isNew)
		else
			setActive(var_83_2, arg_83_1.virgin)
		end
	end

	local var_83_3 = findTF(arg_83_0, "icon_bg/timelimit")

	if var_83_3 then
		setActive(var_83_3, arg_83_2.isTimeLimit)
	end

	local var_83_4 = findTF(arg_83_0, "icon_bg")

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. (arg_83_2.isSkin and "_skin" or var_83_0), var_83_4)

	local var_83_5 = findTF(arg_83_0, "icon_bg/frame")
	local var_83_6

	if arg_83_1.isNpc then
		var_83_6 = "frame_npc"
	elseif arg_83_1:ShowPropose() then
		var_83_6 = "frame_prop"

		if arg_83_1:isMetaShip() then
			var_83_6 = var_83_6 .. "_meta"
		end
	elseif arg_83_2.isSkin then
		var_83_6 = "frame_skin"
	end

	setFrame(var_83_5, var_83_0, var_83_6)

	if arg_83_2.gray then
		setGray(var_83_4, true, true)
	end

	local var_83_7 = findTF(arg_83_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync((arg_83_2.Q and "QIcon/" or "SquareIcon/") .. var_83_1, "", var_83_7)

	local var_83_8 = findTF(arg_83_0, "icon_bg/lv")

	if var_83_8 then
		setActive(var_83_8, not arg_83_1.isNpc)

		if not arg_83_1.isNpc then
			local var_83_9 = findTF(var_83_8, "Text")

			if var_83_9 and arg_83_1.level then
				setText(var_83_9, arg_83_1.level)
			end
		end
	end

	local var_83_10 = findTF(arg_83_0, "ship_type")

	if var_83_10 then
		setActive(var_83_10, true)
		setImageSprite(var_83_10, LoadSprite("shiptype", shipType2print(arg_83_1:getShipType())))
	end

	local var_83_11 = var_83_4:Find("npc")

	if not IsNil(var_83_11) then
		if var_83_2 and go(var_83_2).activeSelf then
			setActive(var_83_11, false)
		else
			setActive(var_83_11, arg_83_1:isActivityNpc())
		end
	end

	local var_83_12 = arg_83_0:Find("group_locked")

	if var_83_12 then
		setActive(var_83_12, not arg_83_2.isSkin and not getProxy(CollectionProxy):getShipGroup(arg_83_1.groupId))
	end

	setIconStars(arg_83_0, arg_83_2.initStar, arg_83_1:getStar())
	setIconName(arg_83_0, arg_83_2.isSkin and arg_83_1:GetSkinConfig().name or arg_83_1:getName(), arg_83_2)
	setIconColorful(arg_83_0, arg_83_2.isSkin and ItemRarity.Gold or arg_83_1:getRarity() - 1, arg_83_2)
end

function updateCommander(arg_84_0, arg_84_1, arg_84_2)
	arg_84_2 = arg_84_2 or {}

	local var_84_0 = arg_84_1:getDropRarity()
	local var_84_1 = ItemRarity.Rarity2Print(var_84_0)
	local var_84_2 = arg_84_1:getConfig("painting")

	if arg_84_2.anonymous then
		var_84_1 = 1
		var_84_2 = "unknown"
	end

	local var_84_3 = findTF(arg_84_0, "icon_bg")

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_84_1, var_84_3)

	local var_84_4 = findTF(arg_84_0, "icon_bg/frame")

	setFrame(var_84_4, var_84_1)

	if arg_84_2.gray then
		setGray(var_84_3, true, true)
	end

	local var_84_5 = findTF(arg_84_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("CommanderIcon/" .. var_84_2, "", var_84_5)
	setIconStars(arg_84_0, arg_84_2.initStar, 0)
	setIconName(arg_84_0, arg_84_1:getName(), arg_84_2)
end

function updateStrategy(arg_85_0, arg_85_1, arg_85_2)
	arg_85_2 = arg_85_2 or {}

	local var_85_0 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_85_0, findTF(arg_85_0, "icon_bg"))
	setFrame(findTF(arg_85_0, "icon_bg/frame"), var_85_0)

	local var_85_1 = findTF(arg_85_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync((arg_85_1.isWorldBuff and "world/buff/" or "strategyicon/") .. arg_85_1:getIcon(), "", var_85_1)
	setIconStars(arg_85_0, false)
	setIconName(arg_85_0, arg_85_1:getName(), arg_85_2)
	setIconColorful(arg_85_0, ItemRarity.Gray, arg_85_2)
end

function updateFurniture(arg_86_0, arg_86_1, arg_86_2)
	arg_86_2 = arg_86_2 or {}

	local var_86_0 = arg_86_1:getDropRarity()
	local var_86_1 = ItemRarity.Rarity2Print(var_86_0)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_86_1, findTF(arg_86_0, "icon_bg"))
	setFrame(findTF(arg_86_0, "icon_bg/frame"), var_86_1)

	local var_86_2 = findTF(arg_86_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("furnitureicon/" .. arg_86_1:getIcon(), "", var_86_2)
	setIconStars(arg_86_0, false)
	setIconName(arg_86_0, arg_86_1:getName(), arg_86_2)
	setIconColorful(arg_86_0, var_86_0, arg_86_2)
end

function updateSpWeapon(arg_87_0, arg_87_1, arg_87_2)
	arg_87_2 = arg_87_2 or {}

	assert(arg_87_1, "spWeaponVO can not be nil.")
	assert(isa(arg_87_1, SpWeapon), "spWeaponVO is not Equipment.")

	local var_87_0 = ItemRarity.Rarity2Print(arg_87_1:GetRarity())

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_87_0, findTF(arg_87_0, "icon_bg"))
	setFrame(findTF(arg_87_0, "icon_bg/frame"), var_87_0)

	local var_87_1 = findTF(arg_87_0, "icon_bg/icon")

	var_0_5(var_87_1, {
		16,
		16,
		16,
		16
	})
	GetImageSpriteFromAtlasAsync(arg_87_1:GetIconPath(), "", var_87_1)
	setIconStars(arg_87_0, true, arg_87_1:GetRarity())
	var_0_9(arg_87_0, arg_87_1:GetLevel() - 1)
	setIconName(arg_87_0, arg_87_1:GetName(), arg_87_2)
	setIconCount(arg_87_0, arg_87_1.count)
	setIconColorful(arg_87_0, arg_87_1:GetRarity(), arg_87_2)
end

function UpdateSpWeaponSlot(arg_88_0, arg_88_1, arg_88_2)
	local var_88_0 = ItemRarity.Rarity2Print(arg_88_1:GetRarity())

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_88_0, findTF(arg_88_0, "Icon/Mask/icon_bg"))

	local var_88_1 = findTF(arg_88_0, "Icon/Mask/icon_bg/icon")

	arg_88_2 = arg_88_2 or {
		16,
		16,
		16,
		16
	}

	var_0_5(var_88_1, arg_88_2)
	GetImageSpriteFromAtlasAsync(arg_88_1:GetIconPath(), "", var_88_1)

	local var_88_2 = arg_88_1:GetLevel() - 1
	local var_88_3 = findTF(arg_88_0, "Icon/LV")

	setActive(var_88_3, var_88_2 > 0)
	setText(findTF(var_88_3, "Text"), var_88_2)
end

function updateDorm3dIcon(arg_89_0, arg_89_1)
	local var_89_0 = arg_89_1:getDropRarityDorm()

	GetImageSpriteFromAtlasAsync("weaponframes", "dorm3d_" .. ItemRarity.Rarity2Print(var_89_0), arg_89_0)

	local var_89_1 = arg_89_0:Find("icon")

	GetImageSpriteFromAtlasAsync(arg_89_1:getIcon(), "", var_89_1)
	setText(arg_89_0:Find("count/Text"), "x" .. arg_89_1.count)
	setText(arg_89_0:Find("name/Text"), arg_89_1:getName())
end

local var_0_10

function findCullAndClipWorldRect(arg_90_0)
	if #arg_90_0 == 0 then
		return false
	end

	local var_90_0 = arg_90_0[1].canvasRect

	for iter_90_0 = 1, #arg_90_0 do
		var_90_0 = rectIntersect(var_90_0, arg_90_0[iter_90_0].canvasRect)
	end

	if var_90_0.width <= 0 or var_90_0.height <= 0 then
		return false
	end

	var_0_10 = var_0_10 or GameObject.Find("UICamera/Canvas").transform

	local var_90_1 = var_0_10:TransformPoint(Vector3(var_90_0.x, var_90_0.y, 0))
	local var_90_2 = var_0_10:TransformPoint(Vector3(var_90_0.x + var_90_0.width, var_90_0.y + var_90_0.height, 0))

	return true, Vector4(var_90_1.x, var_90_1.y, var_90_2.x, var_90_2.y)
end

function rectIntersect(arg_91_0, arg_91_1)
	local var_91_0 = math.max(arg_91_0.x, arg_91_1.x)
	local var_91_1 = math.min(arg_91_0.x + arg_91_0.width, arg_91_1.x + arg_91_1.width)
	local var_91_2 = math.max(arg_91_0.y, arg_91_1.y)
	local var_91_3 = math.min(arg_91_0.y + arg_91_0.height, arg_91_1.y + arg_91_1.height)

	if var_91_0 <= var_91_1 and var_91_2 <= var_91_3 then
		return var_0_0.Rect.New(var_91_0, var_91_2, var_91_1 - var_91_0, var_91_3 - var_91_2)
	end

	return var_0_0.Rect.New(0, 0, 0, 0)
end

function getDropInfo(arg_92_0)
	local var_92_0 = {}

	for iter_92_0, iter_92_1 in ipairs(arg_92_0) do
		local var_92_1 = Drop.Create(iter_92_1)

		var_92_1.count = var_92_1.count or 1

		if var_92_1.type == DROP_TYPE_EMOJI then
			table.insert(var_92_0, var_92_1:getName())
		else
			table.insert(var_92_0, var_92_1:getName() .. "x" .. var_92_1.count)
		end
	end

	return table.concat(var_92_0, "、")
end

function updateDrop(arg_93_0, arg_93_1, arg_93_2)
	Drop.Change(arg_93_1)

	arg_93_2 = arg_93_2 or {}

	local var_93_0 = {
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
	local var_93_1

	for iter_93_0, iter_93_1 in ipairs(var_93_0) do
		local var_93_2 = arg_93_0:Find(iter_93_1[1])

		if arg_93_1.type ~= iter_93_1[2] and not IsNil(var_93_2) then
			setActive(var_93_2, false)
		end
	end

	if not IsNil(arg_93_0:Find("icon_bg/frame")) then
		arg_93_0:Find("icon_bg/frame"):GetComponent(typeof(Image)).enabled = true

		setIconColorful(arg_93_0, arg_93_1:getDropRarity(), arg_93_2, {
			[ItemRarity.Gold] = {
				name = "Item_duang5",
				active = function(arg_94_0, arg_94_1)
					return arg_94_1.fromAwardLayer and arg_94_0 >= ItemRarity.Gold
				end
			}
		})
		var_0_5(findTF(arg_93_0, "icon_bg/icon"), {
			2,
			2,
			2,
			2
		})
	end

	arg_93_1:UpdateDropTpl(arg_93_0, arg_93_2)
	setIconCount(arg_93_0, arg_93_2.count or arg_93_1:getCount())
end

function updateCustomDrop(arg_95_0, arg_95_1, arg_95_2)
	Drop.Change(arg_95_1)

	arg_95_2 = arg_95_2 or {}

	arg_95_1:UpdateCustomDropTpl(arg_95_0, arg_95_2)
end

function updateBuff(arg_96_0, arg_96_1, arg_96_2)
	arg_96_2 = arg_96_2 or {}

	local var_96_0 = ItemRarity.Rarity2Print(ItemRarity.Gray)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_96_0, findTF(arg_96_0, "icon_bg"))

	local var_96_1 = pg.benefit_buff_template[arg_96_1]

	setFrame(findTF(arg_96_0, "icon_bg/frame"), var_96_0)
	setText(findTF(arg_96_0, "icon_bg/count"), 1)

	local var_96_2 = findTF(arg_96_0, "icon_bg/icon")
	local var_96_3 = var_96_1.icon

	GetImageSpriteFromAtlasAsync(var_96_3, "", var_96_2)
	setIconStars(arg_96_0, false)
	setIconName(arg_96_0, var_96_1.name, arg_96_2)
	setIconColorful(arg_96_0, ItemRarity.Gold, arg_96_2)
end

function updateAttire(arg_97_0, arg_97_1, arg_97_2, arg_97_3)
	local var_97_0 = 4

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_97_0, findTF(arg_97_0, "icon_bg"))
	setFrame(findTF(arg_97_0, "icon_bg/frame"), var_97_0)

	local var_97_1 = findTF(arg_97_0, "icon_bg/icon")
	local var_97_2

	if arg_97_1 == AttireConst.TYPE_CHAT_FRAME then
		var_97_2 = "ChatFrame4Display/" .. arg_97_2.id
	elseif arg_97_1 == AttireConst.TYPE_ICON_FRAME then
		var_97_2 = "IconFrame4Display/" .. arg_97_2.id
	end

	GetImageSpriteFromAtlasAsync(var_97_2, "", var_97_1)
	setIconName(arg_97_0, arg_97_2.name, arg_97_3)
	setIconStars(arg_97_0, false)
end

function updateAttireCombatUI(arg_98_0, arg_98_1, arg_98_2, arg_98_3)
	local var_98_0 = arg_98_2.rare

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_98_0, findTF(arg_98_0, "icon_bg"))
	setFrame(findTF(arg_98_0, "icon_bg/frame"), var_98_0, "frame_battle_ui")

	local var_98_1 = findTF(arg_98_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("Props/" .. arg_98_2.display_icon, "", var_98_1)
	setIconName(arg_98_0, arg_98_2.name, arg_98_3)
end

function updateActivityMedal(arg_99_0, arg_99_1, arg_99_2)
	local var_99_0 = ItemRarity.Rarity2Print(arg_99_1.rarity)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_99_0, findTF(arg_99_0, "icon_bg"))
	setFrame(findTF(arg_99_0, "icon_bg/frame"), var_99_0)

	local var_99_1 = findTF(arg_99_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(arg_99_1.icon, "", var_99_1)
	setIconName(arg_99_0, arg_99_1.name, arg_99_2)
end

function updateCover(arg_100_0, arg_100_1, arg_100_2)
	local var_100_0 = arg_100_1:getDropRarity()

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_100_0, findTF(arg_100_0, "icon_bg"))
	setFrame(findTF(arg_100_0, "icon_bg/frame"), var_100_0)

	local var_100_1 = findTF(arg_100_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(arg_100_1:getIcon(), "", var_100_1)
	setIconName(arg_100_0, arg_100_1:getName(), arg_100_2)
	setIconStars(arg_100_0, false)
end

function updateGallery(arg_101_0, arg_101_1, arg_101_2)
	local var_101_0 = arg_101_1:getDropRarity()

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_101_0, findTF(arg_101_0, "icon_bg"))
	setFrame(findTF(arg_101_0, "icon_bg/frame"), var_101_0)

	local var_101_1 = findTF(arg_101_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync(GalleryConst.DROP_ICON_PATH, "", var_101_1)
	setIconName(arg_101_0, arg_101_1:getName(), arg_101_2)
	setIconStars(arg_101_0, false)
end

function updateEmoji(arg_102_0, arg_102_1, arg_102_2)
	local var_102_0 = findTF(arg_102_0, "icon_bg/icon")
	local var_102_1 = "icon_emoji"

	GetImageSpriteFromAtlasAsync("Props/" .. var_102_1, "", var_102_0)

	local var_102_2 = 4

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_102_2, findTF(arg_102_0, "icon_bg"))
	setFrame(findTF(arg_102_0, "icon_bg/frame"), var_102_2)
	setIconName(arg_102_0, arg_102_1.name, arg_102_2)
end

function updateEquipmentSkin(arg_103_0, arg_103_1, arg_103_2)
	arg_103_2 = arg_103_2 or {}

	local var_103_0 = EquipmentRarity.Rarity2Print(arg_103_1.rarity)

	GetImageSpriteFromAtlasAsync("weaponframes", "bg" .. var_103_0, findTF(arg_103_0, "icon_bg"))
	setFrame(findTF(arg_103_0, "icon_bg/frame"), var_103_0, "frame_skin")

	local var_103_1 = findTF(arg_103_0, "icon_bg/icon")

	GetImageSpriteFromAtlasAsync("equips/" .. arg_103_1.icon, "", var_103_1)
	setIconStars(arg_103_0, false)
	setIconName(arg_103_0, arg_103_1.name, arg_103_2)
	setIconCount(arg_103_0, arg_103_1.count)
	setIconColorful(arg_103_0, arg_103_1.rarity - 1, arg_103_2)
end

function NoPosMsgBox(arg_104_0, arg_104_1, arg_104_2, arg_104_3)
	local var_104_0
	local var_104_1 = {}

	if arg_104_1 then
		table.insert(var_104_1, {
			text = "text_noPos_clear",
			atuoClose = true,
			onCallback = arg_104_1
		})
	end

	if arg_104_2 then
		table.insert(var_104_1, {
			text = "text_noPos_buy",
			atuoClose = true,
			onCallback = arg_104_2
		})
	end

	if arg_104_3 then
		table.insert(var_104_1, {
			text = "text_noPos_intensify",
			atuoClose = true,
			onCallback = arg_104_3
		})
	end

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		hideYes = true,
		hideNo = true,
		content = arg_104_0,
		custom = var_104_1
	})
end

function openDestroyEquip()
	if pg.m02:hasMediator(EquipmentMediator.__cname) then
		local var_105_0 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(EquipmentMediator)

		if var_105_0 and var_105_0.data.shipId then
			pg.m02:sendNotification(GAME.REMOVE_LAYERS, {
				context = var_105_0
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
		local var_106_0 = getProxy(ContextProxy):getCurrentContext():getContextByMediator(EquipmentMediator)

		if var_106_0 and var_106_0.data.shipId then
			pg.m02:sendNotification(GAME.REMOVE_LAYERS, {
				context = var_106_0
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
		onClick = function(arg_109_0, arg_109_1)
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
				page = 3,
				shipId = arg_109_0.id,
				shipVOs = arg_109_1
			})
		end
	})
end

function GoShoppingMsgBox(arg_110_0, arg_110_1, arg_110_2)
	if arg_110_2 then
		local var_110_0 = ""

		for iter_110_0, iter_110_1 in ipairs(arg_110_2) do
			local var_110_1 = Item.getConfigData(iter_110_1[1])

			var_110_0 = var_110_0 .. i18n(iter_110_1[1] == 59001 and "text_noRes_info_tip" or "text_noRes_info_tip2", var_110_1.name, iter_110_1[2])

			if iter_110_0 < #arg_110_2 then
				var_110_0 = var_110_0 .. i18n("text_noRes_info_tip_link")
			end
		end

		if var_110_0 ~= "" then
			arg_110_0 = arg_110_0 .. "\n" .. i18n("text_noRes_tip", var_110_0)
		end
	end

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = arg_110_0,
		onYes = function()
			gotoChargeScene(arg_110_1, arg_110_2)
		end
	})
end

function shoppingBatch(arg_112_0, arg_112_1, arg_112_2, arg_112_3, arg_112_4)
	local var_112_0 = ShopConst.GetShopConfig(arg_112_0)

	assert(var_112_0, "shop_template中找不到商品id：" .. arg_112_0)

	local var_112_1 = getProxy(PlayerProxy):getData()[id2res(var_112_0.resource_type)]
	local var_112_2 = arg_112_1.price or var_112_0.resource_num
	local var_112_3 = math.floor(var_112_1 / var_112_2)

	var_112_3 = var_112_3 <= 0 and 1 or var_112_3
	var_112_3 = arg_112_2 ~= nil and arg_112_2 < var_112_3 and arg_112_2 or var_112_3

	local var_112_4 = true
	local var_112_5 = 1

	if var_112_0 ~= nil and arg_112_1.id then
		print(var_112_3 * var_112_0.num, "--", var_112_3)
		assert(Item.getConfigData(arg_112_1.id), "item config should be existence")

		local var_112_6 = Item.New({
			id = arg_112_1.id
		}):getConfig("name")

		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			needCounter = true,
			type = MSGBOX_TYPE_SINGLE_ITEM,
			drop = {
				type = DROP_TYPE_ITEM,
				id = arg_112_1.id
			},
			addNum = var_112_0.num,
			maxNum = var_112_3 * var_112_0.num,
			defaultNum = var_112_0.num,
			numUpdate = function(arg_113_0, arg_113_1)
				var_112_5 = math.floor(arg_113_1 / var_112_0.num)

				local var_113_0 = var_112_5 * var_112_2

				if var_113_0 > var_112_1 then
					setText(arg_113_0, i18n(arg_112_3, var_113_0, arg_113_1, COLOR_RED, var_112_6))

					var_112_4 = false
				else
					setText(arg_113_0, i18n(arg_112_3, var_113_0, arg_113_1, COLOR_GREEN, var_112_6))

					var_112_4 = true
				end
			end,
			onYes = function()
				if var_112_4 then
					pg.m02:sendNotification(GAME.SHOPPING, {
						id = arg_112_0,
						count = var_112_5
					})
				elseif arg_112_4 then
					pg.TipsMgr.GetInstance():ShowTips(i18n(arg_112_4))
					pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_OR_SKIN_FAILD)
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("main_playerInfoLayer_error_changeNameNoGem"))
				end
			end
		})
	end
end

function shoppingBatchNewStyle(arg_115_0, arg_115_1, arg_115_2, arg_115_3, arg_115_4)
	local var_115_0 = ShopConst.GetShopConfig(arg_115_0)

	assert(var_115_0, "shop_template中找不到商品id：" .. arg_115_0)

	local var_115_1 = getProxy(PlayerProxy):getData()[id2res(var_115_0.resource_type)]
	local var_115_2 = arg_115_1.price or var_115_0.resource_num
	local var_115_3 = math.floor(var_115_1 / var_115_2)

	var_115_3 = var_115_3 <= 0 and 1 or var_115_3
	var_115_3 = arg_115_2 ~= nil and arg_115_2 < var_115_3 and arg_115_2 or var_115_3

	local var_115_4 = true
	local var_115_5 = 1

	if var_115_0 ~= nil and arg_115_1.id then
		print(var_115_3 * var_115_0.num, "--", var_115_3)
		assert(Item.getConfigData(arg_115_1.id), "item config should be existence")

		local var_115_6 = Item.New({
			id = arg_115_1.id
		}):getConfig("name")

		pg.NewStyleMsgboxMgr.GetInstance():Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_SHOPPING, {
			drop = Drop.New({
				count = 1,
				type = DROP_TYPE_ITEM,
				id = arg_115_1.id
			}),
			price = var_115_2,
			addNum = var_115_0.num,
			maxNum = var_115_3 * var_115_0.num,
			defaultNum = var_115_0.num,
			numUpdate = function(arg_116_0, arg_116_1)
				var_115_5 = math.floor(arg_116_1 / var_115_0.num)

				local var_116_0 = var_115_5 * var_115_2

				if var_116_0 > var_115_1 then
					setTextInNewStyleBox(arg_116_0, i18n(arg_115_3, var_116_0, arg_116_1, COLOR_RED, var_115_6))

					var_115_4 = false
				else
					setTextInNewStyleBox(arg_116_0, i18n(arg_115_3, var_116_0, arg_116_1, "#238C40FF", var_115_6))

					var_115_4 = true
				end
			end,
			btnList = {
				{
					type = pg.NewStyleMsgboxMgr.BUTTON_TYPE.shopping,
					name = i18n("word_buy"),
					func = function()
						if var_115_4 then
							pg.m02:sendNotification(GAME.SHOPPING, {
								id = arg_115_0,
								count = var_115_5
							})
						elseif arg_115_4 then
							pg.TipsMgr.GetInstance():ShowTips(i18n(arg_115_4))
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

function gotoChargeScene(arg_118_0, arg_118_1)
	local var_118_0 = getProxy(ContextProxy)
	local var_118_1 = getProxy(ContextProxy):getCurrentContext()

	if instanceof(var_118_1.mediator, NewShopMainMediator) then
		var_118_1.mediator:getViewComponent():switchSubViewByTogger(arg_118_0)
	else
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
			wrap = arg_118_0 or ChargeScene.TYPE_ITEM,
			noRes = arg_118_1
		})
	end

	pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_OR_SKIN_FAILD)
end

function clearDrop(arg_119_0)
	local var_119_0 = findTF(arg_119_0, "icon_bg")
	local var_119_1 = findTF(arg_119_0, "icon_bg/frame")
	local var_119_2 = findTF(arg_119_0, "icon_bg/icon")
	local var_119_3 = findTF(arg_119_0, "icon_bg/icon/icon")

	clearImageSprite(var_119_0)
	clearImageSprite(var_119_1)
	clearImageSprite(var_119_2)

	if var_119_3 then
		clearImageSprite(var_119_3)
	end
end

local var_0_11 = {
	red = Color.New(1, 0.25, 0.25),
	blue = Color.New(0.11, 0.55, 0.64),
	yellow = Color.New(0.92, 0.52, 0)
}

function updateSkill(arg_120_0, arg_120_1, arg_120_2, arg_120_3)
	local var_120_0 = findTF(arg_120_0, "skill")
	local var_120_1 = findTF(arg_120_0, "lock")
	local var_120_2 = findTF(arg_120_0, "unknown")

	if arg_120_1 then
		setActive(var_120_0, true)
		setActive(var_120_2, false)
		setActive(var_120_1, not arg_120_2)
		LoadImageSpriteAsync("skillicon/" .. arg_120_1.icon, "", findTF(var_120_0, "icon"))

		local var_120_3 = arg_120_1.color or "blue"

		setText(findTF(var_120_0, "name"), shortenString(getSkillName(arg_120_1.id), arg_120_3 or 8))

		local var_120_4 = findTF(var_120_0, "level")

		setText(var_120_4, "LEVEL: " .. (arg_120_2 and arg_120_2.level or "??"))
		setTextColor(var_120_4, var_0_11[var_120_3])
	else
		setActive(var_120_0, false)
		setActive(var_120_2, true)
		setActive(var_120_1, false)
	end
end

local var_0_12 = true

function onBackButton(arg_121_0, arg_121_1, arg_121_2, arg_121_3)
	local var_121_0 = GetOrAddComponent(arg_121_1, "UILongPressTrigger")

	assert(arg_121_2, "callback should exist")

	var_121_0.longPressThreshold = defaultValue(arg_121_3, 1)

	local function var_121_1(arg_122_0)
		return function()
			if var_0_12 then
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(SOUND_BACK)
			end

			local var_123_0, var_123_1 = arg_121_2()

			if var_123_0 then
				arg_122_0(var_123_1)
			end
		end
	end

	local var_121_2 = var_121_0.onReleased

	pg.DelegateInfo.Add(arg_121_0, var_121_2)
	var_121_2:RemoveAllListeners()
	var_121_2:AddListener(var_121_1(function(arg_124_0)
		arg_124_0:emit(BaseUI.ON_BACK)
	end))

	local var_121_3 = var_121_0.onLongPressed

	pg.DelegateInfo.Add(arg_121_0, var_121_3)
	var_121_3:RemoveAllListeners()
	var_121_3:AddListener(var_121_1(function(arg_125_0)
		arg_125_0:emit(BaseUI.ON_HOME)
	end))
end

function GetZeroTime()
	return pg.TimeMgr.GetInstance():GetNextTime(0, 0, 0)
end

function GetHalfHour()
	return pg.TimeMgr.GetInstance():GetNextTime(0, 0, 0, 1800)
end

function GetNextHour(arg_128_0)
	local var_128_0 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_128_1, var_128_2 = pg.TimeMgr.GetInstance():parseTimeFrom(var_128_0)

	return var_128_1 * 86400 + (var_128_2 + arg_128_0) * 3600
end

function GetPerceptualSize(arg_129_0, arg_129_1)
	local function var_129_0(arg_130_0)
		if not arg_130_0 then
			return 0, 1
		elseif arg_130_0 > 240 then
			return 4, 1
		elseif arg_130_0 > 225 then
			return 3, 1
		elseif arg_130_0 > 192 then
			return 2, 1
		elseif arg_130_0 < 126 then
			return 1, arg_129_1 or 0.5
		else
			return 1, 1
		end
	end

	if type(arg_129_0) == "number" then
		return var_129_0(arg_129_0)
	end

	local var_129_1 = 1
	local var_129_2 = 0
	local var_129_3 = 0
	local var_129_4 = #arg_129_0

	while var_129_1 <= var_129_4 do
		local var_129_5 = string.byte(arg_129_0, var_129_1)
		local var_129_6, var_129_7 = var_129_0(var_129_5)

		var_129_1 = var_129_1 + var_129_6
		var_129_2 = var_129_2 + var_129_7
	end

	return var_129_2
end

function shortenString(arg_131_0, arg_131_1, arg_131_2)
	local var_131_0 = 1
	local var_131_1 = 0
	local var_131_2 = 0
	local var_131_3 = #arg_131_0

	while var_131_0 <= var_131_3 do
		local var_131_4 = string.byte(arg_131_0, var_131_0)
		local var_131_5, var_131_6 = GetPerceptualSize(var_131_4, arg_131_2)

		var_131_0 = var_131_0 + var_131_5
		var_131_1 = var_131_1 + var_131_6

		if arg_131_1 <= math.ceil(var_131_1) then
			var_131_2 = var_131_0

			break
		end
	end

	if var_131_2 == 0 or var_131_3 < var_131_2 then
		return arg_131_0
	end

	return string.sub(arg_131_0, 1, var_131_2 - 1) .. ".."
end

function shouldShortenString(arg_132_0, arg_132_1)
	local var_132_0 = 1
	local var_132_1 = 0
	local var_132_2 = 0
	local var_132_3 = #arg_132_0

	while var_132_0 <= var_132_3 do
		local var_132_4 = string.byte(arg_132_0, var_132_0)
		local var_132_5, var_132_6 = GetPerceptualSize(var_132_4)

		var_132_0 = var_132_0 + var_132_5
		var_132_1 = var_132_1 + var_132_6

		if arg_132_1 <= math.ceil(var_132_1) then
			var_132_2 = var_132_0

			break
		end
	end

	if var_132_2 == 0 or var_132_3 < var_132_2 then
		return false
	end

	return true
end

function nameValidityCheck(arg_133_0, arg_133_1, arg_133_2, arg_133_3)
	local var_133_0 = true
	local var_133_1, var_133_2 = utf8_to_unicode(arg_133_0)
	local var_133_3 = filterEgyUnicode(filterSpecChars(arg_133_0))
	local var_133_4 = wordVer(arg_133_0)

	if not checkSpaceValid(arg_133_0) then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_133_3[1]))

		var_133_0 = false
	elseif var_133_4 > 0 or var_133_3 ~= arg_133_0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_133_3[4]))

		var_133_0 = false
	elseif var_133_2 < arg_133_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_133_3[2]))

		var_133_0 = false
	elseif arg_133_2 < var_133_2 then
		pg.TipsMgr.GetInstance():ShowTips(i18n(arg_133_3[3]))

		var_133_0 = false
	end

	return var_133_0
end

function checkSpaceValid(arg_134_0)
	if PLATFORM_CODE == PLATFORM_US then
		return true
	end

	local var_134_0 = string.gsub(arg_134_0, " ", "")

	return arg_134_0 == string.gsub(var_134_0, "　", "")
end

function filterSpecChars(arg_135_0)
	local var_135_0 = {}
	local var_135_1 = 0
	local var_135_2 = 0
	local var_135_3 = 0
	local var_135_4 = 1

	while var_135_4 <= #arg_135_0 do
		local var_135_5 = string.byte(arg_135_0, var_135_4)

		if not var_135_5 then
			break
		end

		if var_135_5 >= 48 and var_135_5 <= 57 or var_135_5 >= 65 and var_135_5 <= 90 or var_135_5 == 95 or var_135_5 >= 97 and var_135_5 <= 122 then
			table.insert(var_135_0, string.char(var_135_5))
		elseif var_135_5 >= 228 and var_135_5 <= 233 then
			local var_135_6 = string.byte(arg_135_0, var_135_4 + 1)
			local var_135_7 = string.byte(arg_135_0, var_135_4 + 2)

			if var_135_6 and var_135_7 and var_135_6 >= 128 and var_135_6 <= 191 and var_135_7 >= 128 and var_135_7 <= 191 then
				var_135_4 = var_135_4 + 2

				table.insert(var_135_0, string.char(var_135_5, var_135_6, var_135_7))

				var_135_1 = var_135_1 + 1
			end
		elseif var_135_5 == 45 or var_135_5 == 40 or var_135_5 == 41 then
			table.insert(var_135_0, string.char(var_135_5))
		elseif var_135_5 == 194 then
			local var_135_8 = string.byte(arg_135_0, var_135_4 + 1)

			if var_135_8 == 183 then
				var_135_4 = var_135_4 + 1

				table.insert(var_135_0, string.char(var_135_5, var_135_8))

				var_135_1 = var_135_1 + 1
			end
		elseif var_135_5 == 239 then
			local var_135_9 = string.byte(arg_135_0, var_135_4 + 1)
			local var_135_10 = string.byte(arg_135_0, var_135_4 + 2)

			if var_135_9 == 188 and (var_135_10 == 136 or var_135_10 == 137) then
				var_135_4 = var_135_4 + 2

				table.insert(var_135_0, string.char(var_135_5, var_135_9, var_135_10))

				var_135_1 = var_135_1 + 1
			end
		elseif var_135_5 == 206 or var_135_5 == 207 then
			local var_135_11 = string.byte(arg_135_0, var_135_4 + 1)

			if var_135_5 == 206 and var_135_11 >= 177 or var_135_5 == 207 and var_135_11 <= 134 then
				var_135_4 = var_135_4 + 1

				table.insert(var_135_0, string.char(var_135_5, var_135_11))

				var_135_1 = var_135_1 + 1
			end
		elseif var_135_5 == 227 and PLATFORM_CODE == PLATFORM_JP then
			local var_135_12 = string.byte(arg_135_0, var_135_4 + 1)
			local var_135_13 = string.byte(arg_135_0, var_135_4 + 2)

			if var_135_12 and var_135_13 and var_135_12 > 128 and var_135_12 <= 191 and var_135_13 >= 128 and var_135_13 <= 191 then
				var_135_4 = var_135_4 + 2

				table.insert(var_135_0, string.char(var_135_5, var_135_12, var_135_13))

				var_135_2 = var_135_2 + 1
			end
		elseif var_135_5 >= 224 and PLATFORM_CODE == PLATFORM_KR then
			local var_135_14 = string.byte(arg_135_0, var_135_4 + 1)
			local var_135_15 = string.byte(arg_135_0, var_135_4 + 2)

			if var_135_14 and var_135_15 and var_135_14 >= 128 and var_135_14 <= 191 and var_135_15 >= 128 and var_135_15 <= 191 then
				var_135_4 = var_135_4 + 2

				table.insert(var_135_0, string.char(var_135_5, var_135_14, var_135_15))

				var_135_3 = var_135_3 + 1
			end
		elseif PLATFORM_CODE == PLATFORM_US then
			if var_135_4 ~= 1 and var_135_5 == 32 and string.byte(arg_135_0, var_135_4 + 1) ~= 32 then
				table.insert(var_135_0, string.char(var_135_5))
			end

			if var_135_5 >= 192 and var_135_5 <= 223 then
				local var_135_16 = string.byte(arg_135_0, var_135_4 + 1)

				var_135_4 = var_135_4 + 1

				if var_135_5 == 194 and var_135_16 and var_135_16 >= 128 then
					table.insert(var_135_0, string.char(var_135_5, var_135_16))
				elseif var_135_5 == 195 and var_135_16 and var_135_16 <= 191 then
					table.insert(var_135_0, string.char(var_135_5, var_135_16))
				end
			end
		end

		var_135_4 = var_135_4 + 1
	end

	return table.concat(var_135_0), var_135_1 + var_135_2 + var_135_3
end

function filterEgyUnicode(arg_136_0)
	arg_136_0 = string.gsub(arg_136_0, "�[�-�][�-�]", "")
	arg_136_0 = string.gsub(arg_136_0, "�[�-�]", "")

	return arg_136_0
end

function shiftPanel(arg_137_0, arg_137_1, arg_137_2, arg_137_3, arg_137_4, arg_137_5, arg_137_6, arg_137_7, arg_137_8)
	arg_137_3 = arg_137_3 or 0.2

	if arg_137_5 then
		LeanTween.cancel(go(arg_137_0))
	end

	local var_137_0 = rtf(arg_137_0)

	arg_137_1 = arg_137_1 or var_137_0.anchoredPosition.x
	arg_137_2 = arg_137_2 or var_137_0.anchoredPosition.y

	local var_137_1 = LeanTween.move(var_137_0, Vector3(arg_137_1, arg_137_2, 0), arg_137_3)

	arg_137_7 = arg_137_7 or LeanTweenType.easeInOutSine

	var_137_1:setEase(arg_137_7)

	if arg_137_4 then
		var_137_1:setDelay(arg_137_4)
	end

	if arg_137_6 then
		GetOrAddComponent(arg_137_0, "CanvasGroup").blocksRaycasts = false
	end

	var_137_1:setOnComplete(System.Action(function()
		if arg_137_8 then
			arg_137_8()
		end

		if arg_137_6 then
			GetOrAddComponent(arg_137_0, "CanvasGroup").blocksRaycasts = true
		end
	end))

	return var_137_1
end

function TweenValue(arg_139_0, arg_139_1, arg_139_2, arg_139_3, arg_139_4, arg_139_5, arg_139_6, arg_139_7)
	local var_139_0 = LeanTween.value(go(arg_139_0), arg_139_1, arg_139_2, arg_139_3):setOnUpdate(System.Action_float(function(arg_140_0)
		if arg_139_5 then
			arg_139_5(arg_140_0)
		end
	end)):setOnComplete(System.Action(function()
		if arg_139_6 then
			arg_139_6()
		end
	end)):setDelay(arg_139_4 or 0)

	if arg_139_7 and arg_139_7 > 0 then
		var_139_0:setRepeat(arg_139_7)
	end

	return var_139_0
end

function rotateAni(arg_142_0, arg_142_1, arg_142_2)
	return LeanTween.rotate(rtf(arg_142_0), 360 * arg_142_1, arg_142_2):setLoopClamp()
end

function blinkAni(arg_143_0, arg_143_1, arg_143_2, arg_143_3)
	return LeanTween.alpha(rtf(arg_143_0), arg_143_3 or 0, arg_143_1):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(arg_143_2 or 0)
end

function scaleAni(arg_144_0, arg_144_1, arg_144_2, arg_144_3)
	return LeanTween.scale(rtf(arg_144_0), arg_144_3 or 0, arg_144_1):setLoopPingPong(arg_144_2 or 0)
end

function floatAni(arg_145_0, arg_145_1, arg_145_2, arg_145_3)
	local var_145_0 = arg_145_0.localPosition.y + arg_145_1

	return LeanTween.moveY(rtf(arg_145_0), var_145_0, arg_145_2):setLoopPingPong(arg_145_3 or 0)
end

local var_0_13 = tostring

function tostring(arg_146_0)
	if arg_146_0 == nil then
		return "nil"
	end

	local var_146_0 = var_0_13(arg_146_0)

	if var_146_0 == nil then
		if type(arg_146_0) == "table" then
			return "{}"
		end

		return " ~nil"
	end

	return var_146_0
end

function wordVer(arg_147_0, arg_147_1)
	if arg_147_0.match(arg_147_0, ChatConst.EmojiCodeMatch) then
		return 0, arg_147_0
	end

	arg_147_1 = arg_147_1 or {}

	local var_147_0 = filterEgyUnicode(arg_147_0)

	if #var_147_0 ~= #arg_147_0 then
		if arg_147_1.isReplace then
			arg_147_0 = var_147_0
		else
			return 1
		end
	end

	local var_147_1 = wordSplit(arg_147_0)
	local var_147_2 = pg.word_template
	local var_147_3 = pg.word_legal_template

	arg_147_1.isReplace = arg_147_1.isReplace or false
	arg_147_1.replaceWord = arg_147_1.replaceWord or "*"

	local var_147_4 = #var_147_1
	local var_147_5 = 1
	local var_147_6 = ""
	local var_147_7 = 0

	while var_147_5 <= var_147_4 do
		local var_147_8, var_147_9, var_147_10 = wordLegalMatch(var_147_1, var_147_3, var_147_5)

		if var_147_8 then
			var_147_5 = var_147_9
			var_147_6 = var_147_6 .. var_147_10
		else
			local var_147_11, var_147_12, var_147_13 = wordVerMatch(var_147_1, var_147_2, arg_147_1, var_147_5, "", false, var_147_5, "")

			if var_147_11 then
				var_147_5 = var_147_12
				var_147_7 = var_147_7 + 1

				if arg_147_1.isReplace then
					var_147_6 = var_147_6 .. var_147_13
				end
			else
				if arg_147_1.isReplace then
					var_147_6 = var_147_6 .. var_147_1[var_147_5]
				end

				var_147_5 = var_147_5 + 1
			end
		end
	end

	if arg_147_1.isReplace then
		return var_147_7, var_147_6
	else
		return var_147_7
	end
end

function wordLegalMatch(arg_148_0, arg_148_1, arg_148_2, arg_148_3, arg_148_4)
	if arg_148_2 > #arg_148_0 then
		return arg_148_3, arg_148_2, arg_148_4
	end

	local var_148_0 = arg_148_0[arg_148_2]
	local var_148_1 = arg_148_1[var_148_0]

	arg_148_4 = arg_148_4 == nil and "" or arg_148_4

	if var_148_1 then
		if var_148_1.this then
			return wordLegalMatch(arg_148_0, var_148_1, arg_148_2 + 1, true, arg_148_4 .. var_148_0)
		else
			return wordLegalMatch(arg_148_0, var_148_1, arg_148_2 + 1, false, arg_148_4 .. var_148_0)
		end
	else
		return arg_148_3, arg_148_2, arg_148_4
	end
end

local var_0_14 = string.byte("a")
local var_0_15 = string.byte("z")
local var_0_16 = string.byte("A")
local var_0_17 = string.byte("Z")

local function var_0_18(arg_149_0)
	if not arg_149_0 then
		return arg_149_0
	end

	local var_149_0 = string.byte(arg_149_0)

	if var_149_0 > 128 then
		return
	end

	if var_149_0 >= var_0_14 and var_149_0 <= var_0_15 then
		return string.char(var_149_0 - 32)
	elseif var_149_0 >= var_0_16 and var_149_0 <= var_0_17 then
		return string.char(var_149_0 + 32)
	else
		return arg_149_0
	end
end

function wordVerMatch(arg_150_0, arg_150_1, arg_150_2, arg_150_3, arg_150_4, arg_150_5, arg_150_6, arg_150_7)
	if arg_150_3 > #arg_150_0 then
		return arg_150_5, arg_150_6, arg_150_7
	end

	local var_150_0 = arg_150_0[arg_150_3]
	local var_150_1 = arg_150_1[var_150_0]

	if var_150_1 then
		local var_150_2, var_150_3, var_150_4 = wordVerMatch(arg_150_0, var_150_1, arg_150_2, arg_150_3 + 1, arg_150_2.isReplace and arg_150_4 .. arg_150_2.replaceWord or arg_150_4, var_150_1.this or arg_150_5, var_150_1.this and arg_150_3 + 1 or arg_150_6, var_150_1.this and (arg_150_2.isReplace and arg_150_4 .. arg_150_2.replaceWord or arg_150_4) or arg_150_7)

		if var_150_2 then
			return var_150_2, var_150_3, var_150_4
		end
	end

	local var_150_5 = var_0_18(var_150_0)
	local var_150_6 = arg_150_1[var_150_5]

	if var_150_5 ~= var_150_0 and var_150_6 then
		local var_150_7, var_150_8, var_150_9 = wordVerMatch(arg_150_0, var_150_6, arg_150_2, arg_150_3 + 1, arg_150_2.isReplace and arg_150_4 .. arg_150_2.replaceWord or arg_150_4, var_150_6.this or arg_150_5, var_150_6.this and arg_150_3 + 1 or arg_150_6, var_150_6.this and (arg_150_2.isReplace and arg_150_4 .. arg_150_2.replaceWord or arg_150_4) or arg_150_7)

		if var_150_7 then
			return var_150_7, var_150_8, var_150_9
		end
	end

	return arg_150_5, arg_150_6, arg_150_7
end

function wordSplit(arg_151_0)
	local var_151_0 = {}

	for iter_151_0 in arg_151_0.gmatch(arg_151_0, "[\x01-\x7F�-�][�-�]*") do
		var_151_0[#var_151_0 + 1] = iter_151_0
	end

	return var_151_0
end

function contentWrap(arg_152_0, arg_152_1, arg_152_2)
	local var_152_0 = LuaHelper.WrapContent(arg_152_0, arg_152_1, arg_152_2)

	return #var_152_0 ~= #arg_152_0, var_152_0
end

function cancelRich(arg_153_0)
	local var_153_0

	for iter_153_0 = 1, 20 do
		local var_153_1

		arg_153_0, var_153_1 = string.gsub(arg_153_0, "<([^>]*)>", "%1")

		if var_153_1 <= 0 then
			break
		end
	end

	return arg_153_0
end

function cancelColorRich(arg_154_0)
	local var_154_0

	for iter_154_0 = 1, 20 do
		local var_154_1

		arg_154_0, var_154_1 = string.gsub(arg_154_0, "<color=#[a-zA-Z0-9]+>(.-)</color>", "%1")

		if var_154_1 <= 0 then
			break
		end
	end

	return arg_154_0
end

function getSkillConfig(arg_155_0)
	local var_155_0 = pg.buffCfg["buff_" .. arg_155_0]

	if not var_155_0 then
		return
	end

	local var_155_1 = Clone(var_155_0)

	var_155_1.name = getSkillName(arg_155_0)
	var_155_1.desc = HXSet.hxLan(var_155_1.desc)
	var_155_1.desc_get = HXSet.hxLan(var_155_1.desc_get)

	_.each(var_155_1, function(arg_156_0)
		arg_156_0.desc = HXSet.hxLan(arg_156_0.desc)
	end)

	return var_155_1
end

function getSkillName(arg_157_0)
	local var_157_0 = pg.skill_data_template[arg_157_0] or pg.skill_data_display[arg_157_0]

	if var_157_0 then
		return HXSet.hxLan(var_157_0.name)
	else
		return ""
	end
end

function getSkillDescGet(arg_158_0, arg_158_1)
	local var_158_0 = arg_158_1 and pg.skill_world_display[arg_158_0] and setmetatable({}, {
		__index = function(arg_159_0, arg_159_1)
			return pg.skill_world_display[arg_158_0][arg_159_1] or pg.skill_data_template[arg_158_0][arg_159_1]
		end
	}) or pg.skill_data_template[arg_158_0]

	if not var_158_0 then
		return ""
	end

	local var_158_1 = var_158_0.desc_get ~= "" and var_158_0.desc_get or var_158_0.desc

	for iter_158_0, iter_158_1 in pairs(var_158_0.desc_get_add) do
		local var_158_2 = setColorStr(iter_158_1[1], COLOR_GREEN)

		if iter_158_1[2] then
			var_158_2 = var_158_2 .. specialGSub(i18n("word_skill_desc_get"), "$1", setColorStr(iter_158_1[2], COLOR_GREEN))
		end

		var_158_1 = specialGSub(var_158_1, "$" .. iter_158_0, var_158_2)
	end

	return HXSet.hxLan(var_158_1)
end

function getSkillDescLearn(arg_160_0, arg_160_1, arg_160_2)
	local var_160_0 = arg_160_2 and pg.skill_world_display[arg_160_0] and setmetatable({}, {
		__index = function(arg_161_0, arg_161_1)
			return pg.skill_world_display[arg_160_0][arg_161_1] or pg.skill_data_template[arg_160_0][arg_161_1]
		end
	}) or pg.skill_data_template[arg_160_0]

	if not var_160_0 then
		return ""
	end

	local var_160_1 = var_160_0.desc

	if not var_160_0.desc_add then
		return HXSet.hxLan(var_160_1)
	end

	for iter_160_0, iter_160_1 in pairs(var_160_0.desc_add) do
		local var_160_2 = iter_160_1[arg_160_1][1]

		if iter_160_1[arg_160_1][2] then
			var_160_2 = var_160_2 .. specialGSub(i18n("word_skill_desc_learn"), "$1", iter_160_1[arg_160_1][2])
		end

		var_160_1 = specialGSub(var_160_1, "$" .. iter_160_0, setColorStr(var_160_2, COLOR_YELLOW))
	end

	return HXSet.hxLan(var_160_1)
end

function getSkillDesc(arg_162_0, arg_162_1, arg_162_2)
	local var_162_0 = arg_162_2 and pg.skill_world_display[arg_162_0] and setmetatable({}, {
		__index = function(arg_163_0, arg_163_1)
			return pg.skill_world_display[arg_162_0][arg_163_1] or pg.skill_data_template[arg_162_0][arg_163_1]
		end
	}) or pg.skill_data_template[arg_162_0]

	if not var_162_0 then
		return ""
	end

	local var_162_1 = var_162_0.desc

	if not var_162_0.desc_add then
		return HXSet.hxLan(var_162_1)
	end

	for iter_162_0, iter_162_1 in pairs(var_162_0.desc_add) do
		local var_162_2 = setColorStr(iter_162_1[arg_162_1][1], COLOR_GREEN)

		var_162_1 = specialGSub(var_162_1, "$" .. iter_162_0, var_162_2)
	end

	return HXSet.hxLan(var_162_1)
end

function specialGSub(arg_164_0, arg_164_1, arg_164_2)
	arg_164_0 = string.gsub(arg_164_0, "<color=#", "<color=NNN")
	arg_164_0 = string.gsub(arg_164_0, "#", "")
	arg_164_2 = string.gsub(arg_164_2, "%%", "%%%%")
	arg_164_0 = string.gsub(arg_164_0, arg_164_1, arg_164_2)
	arg_164_0 = string.gsub(arg_164_0, "<color=NNN", "<color=#")

	return arg_164_0
end

function topAnimation(arg_165_0, arg_165_1, arg_165_2, arg_165_3, arg_165_4, arg_165_5)
	local var_165_0 = {}

	arg_165_4 = arg_165_4 or 0.27

	local var_165_1 = 0.05

	if arg_165_0 then
		local var_165_2 = arg_165_0.transform.localPosition.x

		setAnchoredPosition(arg_165_0, {
			x = var_165_2 - 500
		})
		shiftPanel(arg_165_0, var_165_2, nil, 0.05, arg_165_4, true, true)
		setActive(arg_165_0, true)
	end

	setActive(arg_165_1, false)
	setActive(arg_165_2, false)
	setActive(arg_165_3, false)

	for iter_165_0 = 1, 3 do
		table.insert(var_165_0, LeanTween.delayedCall(arg_165_4 + 0.13 + var_165_1 * iter_165_0, System.Action(function()
			if arg_165_1 then
				setActive(arg_165_1, not arg_165_1.gameObject.activeSelf)
			end
		end)).uniqueId)
		table.insert(var_165_0, LeanTween.delayedCall(arg_165_4 + 0.02 + var_165_1 * iter_165_0, System.Action(function()
			if arg_165_2 then
				setActive(arg_165_2, not go(arg_165_2).activeSelf)
			end

			if arg_165_2 then
				setActive(arg_165_3, not go(arg_165_3).activeSelf)
			end
		end)).uniqueId)
	end

	if arg_165_5 then
		table.insert(var_165_0, LeanTween.delayedCall(arg_165_4 + 0.13 + var_165_1 * 3 + 0.1, System.Action(function()
			arg_165_5()
		end)).uniqueId)
	end

	return var_165_0
end

function cancelTweens(arg_169_0)
	assert(arg_169_0, "must provide cancel targets, LeanTween.cancelAll is not allow")

	for iter_169_0, iter_169_1 in ipairs(arg_169_0) do
		if iter_169_1 then
			LeanTween.cancel(iter_169_1)
		end
	end
end

function getOfflineTimeStamp(arg_170_0)
	local var_170_0 = pg.TimeMgr.GetInstance():GetServerTime() - arg_170_0
	local var_170_1 = ""

	if var_170_0 <= 59 then
		var_170_1 = i18n("just_now")
	elseif var_170_0 <= 3599 then
		var_170_1 = i18n("several_minutes_before", math.floor(var_170_0 / 60))
	elseif var_170_0 <= 86399 then
		var_170_1 = i18n("several_hours_before", math.floor(var_170_0 / 3600))
	else
		var_170_1 = i18n("several_days_before", math.floor(var_170_0 / 86400))
	end

	return var_170_1
end

PaintCameraAdjustOn = false

function cameraPaintViewAdjust(arg_171_0)
	if PaintCameraAdjustOn ~= arg_171_0 then
		local var_171_0 = GameObject.Find("UICamera/Canvas"):GetComponent(typeof(CanvasScaler))

		if arg_171_0 then
			var_171_0.screenMatchMode = CanvasScaler.ScreenMatchMode.MatchWidthOrHeight
			var_171_0.matchWidthOrHeight = 1
		else
			var_171_0.screenMatchMode = CanvasScaler.ScreenMatchMode.Expand
		end

		pg.CameraFixMgr.GetInstance():BlockCameraRatioControll(arg_171_0)

		PaintCameraAdjustOn = arg_171_0
	end
end

function ManhattonDist(arg_172_0, arg_172_1)
	return math.abs(arg_172_0.row - arg_172_1.row) + math.abs(arg_172_0.column - arg_172_1.column)
end

function checkFirstHelpShow(arg_173_0)
	local var_173_0 = getProxy(SettingsProxy)

	if not var_173_0:checkReadHelp(arg_173_0) then
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip[arg_173_0].tip
		})
		var_173_0:recordReadHelp(arg_173_0)
	end
end

preOrientation = nil
preNotchFitterEnabled = false

function openPortrait(arg_174_0)
	preOrientation = Input.deviceOrientation:ToString()

	originalPrint("Begining Orientation:" .. preOrientation)

	Screen.autorotateToPortrait = true
	Screen.autorotateToPortraitUpsideDown = true

	cameraPaintViewAdjust(true)
end

function closePortrait(arg_175_0)
	Screen.autorotateToPortrait = false
	Screen.autorotateToPortraitUpsideDown = false

	originalPrint("Closing Orientation:" .. preOrientation)

	Screen.orientation = ScreenOrientation.LandscapeLeft

	local var_175_0 = Timer.New(function()
		Screen.orientation = ScreenOrientation.AutoRotation
	end, 0.2, 1):Start()

	cameraPaintViewAdjust(false)
end

function comma_value(arg_177_0)
	local var_177_0 = arg_177_0
	local var_177_1 = 0

	repeat
		local var_177_2

		var_177_0, var_177_2 = string.gsub(var_177_0, "^(-?%d+)(%d%d%d)", "%1,%2")
	until var_177_2 == 0

	return var_177_0
end

local var_0_19 = 0.2

function SwitchPanel(arg_178_0, arg_178_1, arg_178_2, arg_178_3, arg_178_4, arg_178_5)
	arg_178_3 = defaultValue(arg_178_3, var_0_19)

	if arg_178_5 then
		LeanTween.cancel(go(arg_178_0))
	end

	local var_178_0 = Vector3.New(tf(arg_178_0).localPosition.x, tf(arg_178_0).localPosition.y, tf(arg_178_0).localPosition.z)

	if arg_178_1 then
		var_178_0.x = arg_178_1
	end

	if arg_178_2 then
		var_178_0.y = arg_178_2
	end

	local var_178_1 = LeanTween.move(rtf(arg_178_0), var_178_0, arg_178_3):setEase(LeanTweenType.easeInOutSine)

	if arg_178_4 then
		var_178_1:setDelay(arg_178_4)
	end

	return var_178_1
end

function updateActivityTaskStatus(arg_179_0)
	if IslandTaskActhelper.IsIslandTaskAct(arg_179_0) then
		return
	end

	local var_179_0 = arg_179_0:getConfig("config_id")
	local var_179_1, var_179_2 = getActivityTask(arg_179_0, true)

	if not var_179_2 then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = arg_179_0.id
		})

		return true
	end

	return false
end

function updateCrusingActivityTask(arg_180_0)
	local var_180_0 = getProxy(TaskProxy)
	local var_180_1 = arg_180_0:getNDay()
	local var_180_2 = pg.TimeMgr.GetInstance():GetServerOverWeek(arg_180_0:getStartTime())

	for iter_180_0, iter_180_1 in ipairs(arg_180_0:getConfig("config_data")) do
		local var_180_3 = pg.battlepass_task_group[iter_180_1]

		if var_180_3 and var_180_2 >= var_180_3.group_mask then
			if underscore.any(underscore.flatten(var_180_3.task_group), function(arg_181_0)
				return var_180_0:getTaskVO(arg_181_0) == nil
			end) then
				pg.m02:sendNotification(GAME.CRUSING_CMD, {
					cmd = 1,
					activity_id = arg_180_0.id
				})

				return true
			end
		elseif not var_180_3 then
			warning("battlepass_task_group表中不存在 id = " .. iter_180_1)
		end
	end

	return false
end

function updateCrusingHei5ActivityTask(arg_182_0)
	local var_182_0 = getProxy(TaskProxy)
	local var_182_1 = arg_182_0:getNDay()
	local var_182_2 = pg.TimeMgr.GetInstance():GetServerOverWeek(arg_182_0:getStartTime())

	for iter_182_0, iter_182_1 in ipairs(arg_182_0:getConfig("config_data")) do
		local var_182_3 = pg.black_friday_battlepass_task_group[iter_182_1]

		if var_182_3 and var_182_2 >= var_182_3.group_mask then
			if underscore.any(underscore.flatten(var_182_3.task_group), function(arg_183_0)
				return var_182_0:getTaskVO(arg_183_0) == nil
			end) then
				pg.m02:sendNotification(GAME.CRUSING_CMD_HEI5, {
					cmd = 1,
					activity_id = arg_182_0.id
				})

				return true
			end
		elseif not var_182_3 then
			warning("black_friday_battlepass_task_group表中不存在 id = " .. iter_182_1)
		end
	end

	return false
end

function setShipCardFrame(arg_184_0, arg_184_1, arg_184_2)
	arg_184_0.localScale = Vector3.one
	arg_184_0.anchorMin = Vector2.zero
	arg_184_0.anchorMax = Vector2.one

	local var_184_0 = arg_184_2 or arg_184_1

	GetImageSpriteFromAtlasAsync("shipframe", var_184_0, arg_184_0)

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

function setRectShipCardFrame(arg_185_0, arg_185_1, arg_185_2)
	arg_185_0.localScale = Vector3.one
	arg_185_0.anchorMin = Vector2.zero
	arg_185_0.anchorMax = Vector2.one

	setImageSprite(arg_185_0, LoadSprite("shipframeb", "b" .. (arg_185_2 or arg_185_1)))

	local var_185_0 = "b" .. (arg_185_2 or arg_185_1)
	local var_185_1 = pg.frame_resource[var_185_0]

	if var_185_1 then
		local var_185_2 = var_185_1.param

		arg_185_0.offsetMin = Vector2(var_185_2[1], var_185_2[2])
		arg_185_0.offsetMax = Vector2(var_185_2[3], var_185_2[4])
	else
		arg_185_0.offsetMin = Vector2.zero
		arg_185_0.offsetMax = Vector2.zero
	end
end

function setFrameEffect(arg_186_0, arg_186_1)
	if arg_186_1 then
		local var_186_0 = arg_186_1 .. "(Clone)"
		local var_186_1 = false

		eachChild(arg_186_0, function(arg_187_0)
			setActive(arg_187_0, arg_187_0.name == var_186_0)

			var_186_1 = var_186_1 or arg_187_0.name == var_186_0
		end)

		if not var_186_1 then
			LoadAnyAsync("effect/" .. arg_186_1, "", typeof(GameObject), function(arg_188_0)
				if IsNil(arg_186_0) or findTF(arg_186_0, var_186_0) then
					Object.Destroy(arg_188_0)
				else
					setParent(arg_188_0, arg_186_0)
					setActive(arg_188_0, true)
				end
			end)
		end
	end

	setActive(arg_186_0, arg_186_1)
end

function setProposeMarkIcon(arg_189_0, arg_189_1)
	local var_189_0 = arg_189_0:Find("proposeShipCard(Clone)")
	local var_189_1 = arg_189_1.propose and not arg_189_1:ShowPropose()

	if var_189_0 then
		setActive(var_189_0, var_189_1)
	elseif var_189_1 then
		LoadAnyAsync("ui/proposeShipCard", "", typeof(GameObject), function(arg_190_0)
			if IsNil(arg_189_0) or arg_189_0:Find("proposeShipCard(Clone)") then
				Destroy(arg_190_0)
			else
				setParent(arg_190_0, arg_189_0, false)
			end
		end)
	end
end

function flushShipCard(arg_191_0, arg_191_1)
	local var_191_0 = arg_191_1:rarity2bgPrint()
	local var_191_1 = findTF(arg_191_0, "content/bg")

	GetImageSpriteFromAtlasAsync("bg/star_level_card_" .. var_191_0, "", var_191_1)

	local var_191_2 = findTF(arg_191_0, "content/ship_icon")
	local var_191_3 = arg_191_1 and {
		"shipYardIcon/" .. arg_191_1:getPainting(),
		arg_191_1:getPainting()
	} or {
		"shipYardIcon/unknown",
		""
	}

	GetImageSpriteFromAtlasAsync(var_191_3[1], var_191_3[2], var_191_2)

	local var_191_4 = arg_191_1:getShipType()
	local var_191_5 = findTF(arg_191_0, "content/info/top/type")

	GetImageSpriteFromAtlasAsync("shiptype", shipType2print(var_191_4), var_191_5)
	setText(findTF(arg_191_0, "content/dockyard/lv/Text"), defaultValue(arg_191_1.level, 1))

	local var_191_6 = arg_191_1:getStar()
	local var_191_7 = arg_191_1:getMaxStar()
	local var_191_8 = findTF(arg_191_0, "content/front/stars")

	setActive(var_191_8, true)

	local var_191_9 = findTF(var_191_8, "star_tpl")
	local var_191_10 = var_191_8.childCount

	for iter_191_0 = 1, Ship.CONFIG_MAX_STAR do
		local var_191_11 = var_191_10 < iter_191_0 and cloneTplTo(var_191_9, var_191_8) or var_191_8:GetChild(iter_191_0 - 1)

		setActive(var_191_11, iter_191_0 <= var_191_7)
		triggerToggle(var_191_11, iter_191_0 <= var_191_6)
	end

	local var_191_12 = findTF(arg_191_0, "content/front/frame")
	local var_191_13, var_191_14 = arg_191_1:GetFrameAndEffect()

	setShipCardFrame(var_191_12, var_191_0, var_191_13)
	setFrameEffect(findTF(arg_191_0, "content/front/bg_other"), var_191_14)
	setProposeMarkIcon(arg_191_0:Find("content/dockyard/propose"), arg_191_1)
end

function TweenItemAlphaAndWhite(arg_192_0)
	LeanTween.cancel(arg_192_0)

	local var_192_0 = GetOrAddComponent(arg_192_0, "CanvasGroup")

	var_192_0.alpha = 0

	LeanTween.alphaCanvas(var_192_0, 1, 0.2):setUseEstimatedTime(true)

	local var_192_1 = findTF(arg_192_0.transform, "white_mask")

	if var_192_1 then
		setActive(var_192_1, false)
	end
end

function ClearTweenItemAlphaAndWhite(arg_193_0)
	LeanTween.cancel(arg_193_0)

	GetOrAddComponent(arg_193_0, "CanvasGroup").alpha = 0
end

function getGroupOwnSkins(arg_194_0)
	local var_194_0 = {}
	local var_194_1 = getProxy(ShipSkinProxy):getSkinList()
	local var_194_2 = getProxy(CollectionProxy):getShipGroup(arg_194_0)

	if var_194_2 then
		local var_194_3 = ShipGroup.getSkinList(arg_194_0)

		for iter_194_0, iter_194_1 in ipairs(var_194_3) do
			if iter_194_1.skin_type == ShipSkin.SKIN_TYPE_DEFAULT or table.contains(var_194_1, iter_194_1.id) or iter_194_1.skin_type == ShipSkin.SKIN_TYPE_REMAKE and var_194_2.trans or iter_194_1.skin_type == ShipSkin.SKIN_TYPE_PROPOSE and var_194_2.married == 1 then
				var_194_0[iter_194_1.id] = true
			end
		end
	end

	return var_194_0
end

function split(arg_195_0, arg_195_1)
	local var_195_0 = {}

	if not arg_195_0 then
		return nil
	end

	local var_195_1 = #arg_195_0
	local var_195_2 = 1

	while var_195_2 <= var_195_1 do
		local var_195_3 = string.find(arg_195_0, arg_195_1, var_195_2)

		if var_195_3 == nil then
			table.insert(var_195_0, string.sub(arg_195_0, var_195_2, var_195_1))

			break
		end

		table.insert(var_195_0, string.sub(arg_195_0, var_195_2, var_195_3 - 1))

		if var_195_3 == var_195_1 then
			table.insert(var_195_0, "")

			break
		end

		var_195_2 = var_195_3 + 1
	end

	return var_195_0
end

function NumberToChinese(arg_196_0, arg_196_1)
	local var_196_0 = ""
	local var_196_1 = #arg_196_0

	for iter_196_0 = 1, var_196_1 do
		local var_196_2 = string.sub(arg_196_0, iter_196_0, iter_196_0)

		if var_196_2 ~= "0" or var_196_2 == "0" and not arg_196_1 then
			if arg_196_1 then
				if var_196_1 >= 2 then
					if iter_196_0 == 1 then
						if var_196_2 == "1" then
							var_196_0 = i18n("number_" .. 10)
						else
							var_196_0 = i18n("number_" .. var_196_2) .. i18n("number_" .. 10)
						end
					else
						var_196_0 = var_196_0 .. i18n("number_" .. var_196_2)
					end
				else
					var_196_0 = var_196_0 .. i18n("number_" .. var_196_2)
				end
			else
				var_196_0 = var_196_0 .. i18n("number_" .. var_196_2)
			end
		end
	end

	return var_196_0
end

function getActivityTask(arg_197_0, arg_197_1)
	local var_197_0 = getProxy(TaskProxy)
	local var_197_1 = arg_197_0:getConfig("config_data")
	local var_197_2 = arg_197_0:getNDay(arg_197_0.data1)
	local var_197_3
	local var_197_4
	local var_197_5

	for iter_197_0 = math.max(arg_197_0.data3, 1), math.min(var_197_2, #var_197_1) do
		local var_197_6 = _.flatten({
			var_197_1[iter_197_0]
		})

		for iter_197_1, iter_197_2 in ipairs(var_197_6) do
			local var_197_7 = var_197_0:getTaskById(iter_197_2)

			if var_197_7 then
				return var_197_7.id, var_197_7
			end

			if var_197_4 then
				var_197_5 = var_197_0:getFinishTaskById(iter_197_2)

				if var_197_5 then
					var_197_4 = var_197_5
				elseif arg_197_1 then
					return iter_197_2
				else
					return var_197_4.id, var_197_4
				end
			else
				var_197_4 = var_197_0:getFinishTaskById(iter_197_2)
				var_197_5 = var_197_5 or iter_197_2
			end
		end
	end

	if var_197_4 then
		return var_197_4.id, var_197_4
	else
		return var_197_5
	end
end

function setImageFromImage(arg_198_0, arg_198_1, arg_198_2)
	local var_198_0 = GetComponent(arg_198_0, "Image")

	var_198_0.sprite = GetComponent(arg_198_1, "Image").sprite

	if arg_198_2 then
		var_198_0:SetNativeSize()
	end
end

function skinTimeStamp(arg_199_0)
	local var_199_0, var_199_1, var_199_2, var_199_3 = pg.TimeMgr.GetInstance():parseTimeFrom(arg_199_0)

	if var_199_0 >= 1 then
		return i18n("limit_skin_time_day", var_199_0)
	elseif var_199_0 <= 0 and var_199_1 > 0 then
		return i18n("limit_skin_time_day_min", var_199_1, var_199_2)
	elseif var_199_0 <= 0 and var_199_1 <= 0 and (var_199_2 > 0 or var_199_3 > 0) then
		return i18n("limit_skin_time_min", math.max(var_199_2, 1))
	elseif var_199_0 <= 0 and var_199_1 <= 0 and var_199_2 <= 0 and var_199_3 <= 0 then
		return i18n("limit_skin_time_overtime")
	end
end

function skinCommdityTimeStamp(arg_200_0)
	local var_200_0 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_200_1 = math.max(arg_200_0 - var_200_0, 0)
	local var_200_2 = math.floor(var_200_1 / 86400)

	if var_200_2 > 0 then
		return i18n("time_remaining_tip") .. var_200_2 .. i18n("word_date")
	else
		local var_200_3 = math.floor(var_200_1 / 3600)

		if var_200_3 > 0 then
			return i18n("time_remaining_tip") .. var_200_3 .. i18n("word_hour")
		else
			local var_200_4 = math.floor(var_200_1 / 60)

			if var_200_4 > 0 then
				return i18n("time_remaining_tip") .. var_200_4 .. i18n("word_minute")
			else
				return i18n("time_remaining_tip") .. var_200_1 .. i18n("word_second")
			end
		end
	end
end

function InstagramTimeStamp(arg_201_0)
	local var_201_0 = pg.TimeMgr.GetInstance():GetServerTime() - arg_201_0
	local var_201_1 = var_201_0 / 86400

	if var_201_1 > 1 then
		return i18n("ins_word_day", math.floor(var_201_1))
	else
		local var_201_2 = var_201_0 / 3600

		if var_201_2 > 1 then
			return i18n("ins_word_hour", math.floor(var_201_2))
		else
			local var_201_3 = var_201_0 / 60

			if var_201_3 > 1 then
				return i18n("ins_word_minu", math.floor(var_201_3))
			else
				return i18n("ins_word_minu", 1)
			end
		end
	end
end

function InstagramReplyTimeStamp(arg_202_0)
	local var_202_0 = pg.TimeMgr.GetInstance():GetServerTime() - arg_202_0
	local var_202_1 = var_202_0 / 86400

	if var_202_1 > 1 then
		return i18n1(math.floor(var_202_1) .. "d")
	else
		local var_202_2 = var_202_0 / 3600

		if var_202_2 > 1 then
			return i18n1(math.floor(var_202_2) .. "h")
		else
			local var_202_3 = var_202_0 / 60

			if var_202_3 > 1 then
				return i18n1(math.floor(var_202_3) .. "min")
			else
				return i18n1("1min")
			end
		end
	end
end

function attireTimeStamp(arg_203_0)
	local var_203_0, var_203_1, var_203_2, var_203_3 = pg.TimeMgr.GetInstance():parseTimeFrom(arg_203_0)

	if var_203_0 <= 0 and var_203_1 <= 0 and var_203_2 <= 0 and var_203_3 <= 0 then
		return i18n("limit_skin_time_overtime")
	else
		return i18n("attire_time_stamp", var_203_0, var_203_1, var_203_2)
	end
end

function checkExist(arg_204_0, ...)
	local var_204_0 = {
		...
	}

	for iter_204_0, iter_204_1 in ipairs(var_204_0) do
		if arg_204_0 == nil then
			break
		end

		assert(type(arg_204_0) == "table", "type error : intermediate target should be table")
		assert(type(iter_204_1) == "table", "type error : param should be table")

		if type(arg_204_0[iter_204_1[1]]) == "function" then
			arg_204_0 = arg_204_0[iter_204_1[1]](arg_204_0, unpack(iter_204_1[2] or {}))
		else
			arg_204_0 = arg_204_0[iter_204_1[1]]
		end
	end

	return arg_204_0
end

function AcessWithinNull(arg_205_0, arg_205_1)
	if arg_205_0 == nil then
		return
	end

	assert(type(arg_205_0) == "table")

	return arg_205_0[arg_205_1]
end

function showRepairMsgbox()
	local var_206_0 = {
		text = i18n("msgbox_repair"),
		onCallback = function()
			if PathMgr.FileExists(Application.persistentDataPath .. "/hashes.csv") then
				BundleWizard.Inst:GetGroupMgr("DEFAULT_RES"):StartVerifyForLua()
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
			end
		end
	}
	local var_206_1 = {
		text = i18n("msgbox_repair_l2d"),
		onCallback = function()
			if PathMgr.FileExists(Application.persistentDataPath .. "/hashes-live2d.csv") then
				BundleWizard.Inst:GetGroupMgr("L2D"):StartVerifyForLua()
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_no_cache"))
			end
		end
	}
	local var_206_2 = {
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
			var_206_2,
			var_206_1,
			var_206_0
		}
	})
end

function resourceVerify(arg_210_0, arg_210_1)
	if CSharpVersion > 35 then
		BundleWizard.Inst:GetGroupMgr("DEFAULT_RES"):StartVerifyForLua()

		return
	end

	local var_210_0 = Application.persistentDataPath .. "/hashes.csv"
	local var_210_1
	local var_210_2 = PathMgr.ReadAllLines(var_210_0)
	local var_210_3 = {}

	if arg_210_0 then
		setActive(arg_210_0, true)
	else
		pg.UIMgr.GetInstance():LoadingOn()
	end

	local function var_210_4()
		if arg_210_0 then
			setActive(arg_210_0, false)
		else
			pg.UIMgr.GetInstance():LoadingOff()
		end

		print(var_210_1)

		if var_210_1 then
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

	local var_210_5 = var_210_2.Length
	local var_210_6

	local function var_210_7(arg_213_0)
		if arg_213_0 < 0 then
			var_210_4()

			return
		end

		if arg_210_1 then
			setSlider(arg_210_1, 0, var_210_5, var_210_5 - arg_213_0)
		end

		local var_213_0 = string.split(var_210_2[arg_213_0], ",")
		local var_213_1 = var_213_0[1]
		local var_213_2 = var_213_0[3]
		local var_213_3 = PathMgr.getAssetBundle(var_213_1)

		if PathMgr.FileExists(var_213_3) then
			local var_213_4 = PathMgr.ReadAllBytes(PathMgr.getAssetBundle(var_213_1))

			if var_213_2 == HashUtil.CalcMD5(var_213_4) then
				onNextTick(function()
					var_210_7(arg_213_0 - 1)
				end)

				return
			end
		end

		var_210_1 = var_213_1

		var_210_4()
	end

	var_210_7(var_210_5 - 1)
end

function splitByWordEN(arg_215_0, arg_215_1)
	local var_215_0 = string.split(arg_215_0, " ")
	local var_215_1 = ""
	local var_215_2 = ""
	local var_215_3 = arg_215_1:GetComponent(typeof(RectTransform))
	local var_215_4 = arg_215_1:GetComponent(typeof(Text))
	local var_215_5 = var_215_3.rect.width

	for iter_215_0, iter_215_1 in ipairs(var_215_0) do
		local var_215_6 = var_215_2

		var_215_2 = var_215_2 == "" and iter_215_1 or var_215_2 .. " " .. iter_215_1

		setText(arg_215_1, var_215_2)

		if var_215_5 < var_215_4.preferredWidth then
			var_215_1 = var_215_1 == "" and var_215_6 or var_215_1 .. "\n" .. var_215_6
			var_215_2 = iter_215_1
		end

		if iter_215_0 >= #var_215_0 then
			var_215_1 = var_215_1 == "" and var_215_2 or var_215_1 .. "\n" .. var_215_2
		end
	end

	return var_215_1
end

function checkBirthFormat(arg_216_0)
	if #arg_216_0 ~= 8 then
		return false
	end

	local var_216_0 = 0
	local var_216_1 = #arg_216_0

	while var_216_0 < var_216_1 do
		local var_216_2 = string.byte(arg_216_0, var_216_0 + 1)

		if var_216_2 < 48 or var_216_2 > 57 then
			return false
		end

		var_216_0 = var_216_0 + 1
	end

	return true
end

function isHalfBodyLive2D(arg_217_0)
	local var_217_0 = {
		"biaoqiang",
		"z23",
		"lafei",
		"lingbo",
		"mingshi",
		"xuefeng"
	}

	return _.any(var_217_0, function(arg_218_0)
		return arg_218_0 == arg_217_0
	end)
end

function GetServerState(arg_219_0)
	local var_219_0 = -1
	local var_219_1 = 0
	local var_219_2 = 1
	local var_219_3 = 2
	local var_219_4 = NetConst.GetServerStateUrl()

	if PLATFORM_CODE == PLATFORM_CH then
		var_219_4 = string.gsub(var_219_4, "https", "http")
	end

	VersionMgr.Inst:WebRequest(var_219_4, function(arg_220_0, arg_220_1)
		local var_220_0 = true
		local var_220_1 = false

		for iter_220_0 in string.gmatch(arg_220_1, "\"state\":%d") do
			if iter_220_0 ~= "\"state\":1" then
				var_220_0 = false
			end

			var_220_1 = true
		end

		if not var_220_1 then
			var_220_0 = false
		end

		if arg_219_0 ~= nil then
			arg_219_0(var_220_0 and var_219_2 or var_219_1)
		end
	end)
end

function setScrollText(arg_221_0, arg_221_1)
	GetOrAddComponent(arg_221_0, "ScrollText"):SetText(arg_221_1)
end

function changeToScrollText(arg_222_0, arg_222_1)
	local var_222_0 = GetComponent(arg_222_0, typeof(Text))

	assert(var_222_0, "without component<Text>")

	local var_222_1 = arg_222_0:Find("subText")

	if not var_222_1 then
		var_222_1 = cloneTplTo(arg_222_0, arg_222_0, "subText")

		eachChild(arg_222_0, function(arg_223_0)
			setActive(arg_223_0, arg_223_0 == var_222_1)
		end)

		arg_222_0:GetComponent(typeof(Text)).enabled = false
	end

	setScrollText(var_222_1, arg_222_1)
end

function setScrollTextWithSize(arg_224_0, arg_224_1, arg_224_2, arg_224_3)
	local var_224_0 = arg_224_3 < GetPerceptualSize(arg_224_2)

	setActive(arg_224_1, var_224_0)
	setActive(arg_224_0, not var_224_0)

	if var_224_0 then
		setScrollText(arg_224_1, arg_224_2)
	else
		setText(arg_224_0, arg_224_2)
	end
end

local var_0_20
local var_0_21
local var_0_22
local var_0_23
local var_0_24
local var_0_25

local function var_0_26(arg_225_0, arg_225_1)
	local var_225_0 = arg_225_0:GetComponent(typeof(Text))
	local var_225_1 = arg_225_1 and tostring(arg_225_1) or ""
	local var_225_2 = var_225_0.font
	local var_225_3 = pg.FontMgr
	local var_225_4 = var_225_3.CheckTextFontHaveHan(var_225_2, var_225_1)
	local var_225_5 = arg_225_0:Find("__font_runs")
	local var_225_6 = var_225_4 and var_225_3.GetDefaultFont() or nil

	if not var_225_4 or not var_225_6 or IsNil(var_225_6) then
		if var_225_5 then
			setActive(var_225_5, false)

			arg_225_0:GetComponent(typeof(LayoutElement)).enabled = false
		end

		var_225_0.enabled = true
		var_225_0.text = var_225_1

		return
	end

	if not var_0_24 then
		var_0_24 = ReflectionHelp.RefGetField(typeof("UnityEngine.HorizontalWrapMode"), "Overflow")
		var_0_25 = ReflectionHelp.RefGetField(typeof("UnityEngine.VerticalWrapMode"), "Overflow")
	end

	local var_225_7 = arg_225_0.gameObject.layer

	local function var_225_8(arg_226_0, arg_226_1)
		local var_226_0 = GameObject.New(arg_226_0)

		var_226_0.layer = var_225_7

		local var_226_1 = GetOrAddComponent(var_226_0, typeof(RectTransform))

		setParent(var_226_1, arg_226_1)

		return var_226_1, var_226_0
	end

	local var_225_9

	if not var_225_5 then
		var_225_5 = var_225_8("__font_runs", arg_225_0)
		var_225_5.anchorMin = Vector2.zero
		var_225_5.anchorMax = Vector2.one
		var_225_5.offsetMin = Vector2.zero
		var_225_5.offsetMax = Vector2.zero
		var_225_9 = GetOrAddComponent(arg_225_0, typeof(LayoutElement))
	else
		var_225_9 = arg_225_0:GetComponent(typeof(LayoutElement))
	end

	setActive(var_225_5, true)

	var_225_0.text = var_225_1
	var_225_0.enabled = false

	local var_225_10 = var_225_0.fontSize
	local var_225_11 = var_225_0.fontStyle
	local var_225_12 = var_225_0.color
	local var_225_13 = var_225_0.lineSpacing
	local var_225_14 = var_225_0.supportRichText
	local var_225_15 = var_225_0.maskable
	local var_225_16

	if string.find(var_225_1, "[\r\n]") then
		var_225_16 = {
			{
				useHanFont = true,
				text = var_225_1
			}
		}
	else
		var_225_16 = var_225_3.SplitTextFontRuns(var_225_1, var_225_14)
	end

	local var_225_17 = #var_225_16 == 1 and var_225_0.alignment or TextAnchor.MiddleLeft

	local function var_225_18(arg_227_0, arg_227_1)
		local var_227_0 = "run_" .. arg_227_0
		local var_227_1 = var_225_5:Find(var_227_0)
		local var_227_2

		if not var_227_1 then
			local var_227_3
			local var_227_4

			var_227_1, var_227_4 = var_225_8(var_227_0, var_225_5)
			var_227_2 = var_227_4:AddComponent(typeof(Text))

			local var_227_5 = Vector2.New(0, 0.5)

			var_227_1.anchorMin = var_227_5
			var_227_1.anchorMax = var_227_5
			var_227_1.pivot = var_227_5
			var_227_2.horizontalOverflow = var_0_24
			var_227_2.verticalOverflow = var_0_25
			var_227_2.raycastTarget = false
		else
			var_227_2 = var_227_1:GetComponent(typeof(Text))
		end

		setActive(var_227_1, true)

		var_227_2.font = arg_227_1.useHanFont and var_225_6 or var_225_2
		var_227_2.fontSize = var_225_10
		var_227_2.fontStyle = var_225_11
		var_227_2.color = var_225_12
		var_227_2.lineSpacing = var_225_13
		var_227_2.supportRichText = var_225_14
		var_227_2.alignment = var_225_17
		var_227_2.maskable = var_225_15
		var_227_2.text = arg_227_1.text

		return var_227_1, math.ceil(var_227_2.preferredWidth), math.ceil(var_227_2.preferredHeight)
	end

	local var_225_19 = 0
	local var_225_20 = 0

	for iter_225_0, iter_225_1 in ipairs(var_225_16) do
		local var_225_21, var_225_22, var_225_23 = var_225_18(iter_225_0, iter_225_1)

		var_225_21.sizeDelta = Vector2.New(var_225_22, var_225_23)
		var_225_21.anchoredPosition = Vector2.New(var_225_19, 0)
		var_225_19 = var_225_19 + var_225_22
		var_225_20 = math.max(var_225_20, var_225_23)
	end

	for iter_225_2 = #var_225_16, var_225_5.childCount - 1 do
		setActive(var_225_5:GetChild(iter_225_2), false)
	end

	var_225_9.enabled = true
	var_225_9.preferredWidth = var_225_19
	var_225_9.preferredHeight = var_225_20
	arg_225_0.sizeDelta = Vector2.New(var_225_19, var_225_20)
end

local function var_0_27(arg_228_0, arg_228_1, arg_228_2)
	local var_228_0 = arg_228_0:Find("base")
	local var_228_1, var_228_2, var_228_3 = Equipment.GetInfoTrans(arg_228_1, arg_228_2)

	if arg_228_1.nextValue then
		local var_228_4 = {
			name = arg_228_1.name,
			type = arg_228_1.type,
			value = arg_228_1.nextValue
		}
		local var_228_5, var_228_6 = Equipment.GetInfoTrans(var_228_4, arg_228_2)

		var_228_2 = var_228_2 .. setColorStr("   >   " .. var_228_6, COLOR_GREEN)
	end

	setText(var_228_0:Find("name"), var_228_1)

	if var_228_3 then
		local var_228_7 = "<color=#afff72>(+" .. ys.Battle.BattleConst.UltimateBonus.AuxBoostValue * 100 .. "%)</color>"

		var_228_2 = var_228_2 .. var_228_7
	end

	var_0_26(var_228_0:Find("value"), var_228_2)
	setActive(var_228_0:Find("value/up"), arg_228_1.compare and arg_228_1.compare > 0)
	setActive(var_228_0:Find("value/down"), arg_228_1.compare and arg_228_1.compare < 0)
	triggerToggle(var_228_0, arg_228_1.lock_open)

	if not arg_228_1.lock_open and arg_228_1.sub and #arg_228_1.sub > 0 then
		GetComponent(var_228_0, typeof(Toggle)).enabled = true
	else
		setActive(var_228_0:Find("name/close"), false)
		setActive(var_228_0:Find("name/open"), false)

		GetComponent(var_228_0, typeof(Toggle)).enabled = false
	end
end

local function var_0_28(arg_229_0, arg_229_1, arg_229_2, arg_229_3)
	var_0_27(arg_229_0, arg_229_2, arg_229_3)

	if not arg_229_2.sub or #arg_229_2.sub == 0 then
		return
	end

	var_0_22(arg_229_0:Find("subs"), arg_229_1, arg_229_2.sub, arg_229_3)
end

function var_0_22(arg_230_0, arg_230_1, arg_230_2, arg_230_3)
	removeAllChildren(arg_230_0)
	var_0_23(arg_230_0, arg_230_1, arg_230_2, arg_230_3)
end

function var_0_23(arg_231_0, arg_231_1, arg_231_2, arg_231_3)
	for iter_231_0, iter_231_1 in ipairs(arg_231_2) do
		local var_231_0 = cloneTplTo(arg_231_1, arg_231_0)

		var_0_28(var_231_0, arg_231_1, iter_231_1, arg_231_3)
	end
end

function updateEquipInfo(arg_232_0, arg_232_1, arg_232_2, arg_232_3)
	local var_232_0 = arg_232_0:Find("attr_tpl")

	var_0_22(arg_232_0:Find("attrs"), var_232_0, arg_232_1.attrs, arg_232_3)
	setActive(arg_232_0:Find("skill"), arg_232_2)

	if arg_232_2 then
		var_0_28(arg_232_0:Find("skill/attr"), var_232_0, {
			name = i18n("skill"),
			value = setColorStr(arg_232_2.name, "#FFDE00FF")
		}, arg_232_3)
		setText(arg_232_0:Find("skill/value/Text"), getSkillDescGet(arg_232_2.id))
	end

	setActive(arg_232_0:Find("weapon"), #arg_232_1.weapon.sub > 0)

	if #arg_232_1.weapon.sub > 0 then
		var_0_22(arg_232_0:Find("weapon"), var_232_0, {
			arg_232_1.weapon
		}, arg_232_3)
	end

	setActive(arg_232_0:Find("equip_info"), #arg_232_1.equipInfo.sub > 0)

	if #arg_232_1.equipInfo.sub > 0 then
		var_0_22(arg_232_0:Find("equip_info"), var_232_0, {
			arg_232_1.equipInfo
		}, arg_232_3)
	end

	var_0_28(arg_232_0:Find("part/attr"), var_232_0, {
		name = i18n("equip_info_23")
	}, arg_232_3)

	local var_232_1 = arg_232_0:Find("part/value")
	local var_232_2 = var_232_1:Find("label")
	local var_232_3 = {}
	local var_232_4 = {}

	if #arg_232_1.part[1] == 0 and #arg_232_1.part[2] == 0 then
		setmetatable(var_232_3, {
			__index = function(arg_233_0, arg_233_1)
				return true
			end
		})
		setmetatable(var_232_4, {
			__index = function(arg_234_0, arg_234_1)
				return true
			end
		})
	else
		for iter_232_0, iter_232_1 in ipairs(arg_232_1.part[1]) do
			var_232_3[iter_232_1] = true
		end

		for iter_232_2, iter_232_3 in ipairs(arg_232_1.part[2]) do
			var_232_4[iter_232_3] = true
		end
	end

	local var_232_5 = ShipType.MergeFengFanType(ShipType.FilterOverQuZhuType(ShipType.AllShipType), var_232_3, var_232_4)

	UIItemList.StaticAlign(var_232_1, var_232_2, #var_232_5, function(arg_235_0, arg_235_1, arg_235_2)
		arg_235_1 = arg_235_1 + 1

		if arg_235_0 == UIItemList.EventUpdate then
			local var_235_0 = var_232_5[arg_235_1]

			GetImageSpriteFromAtlasAsync("shiptype", ShipType.Type2CNLabel(var_235_0), arg_235_2)
			setActive(arg_235_2:Find("main"), var_232_3[var_235_0] and not var_232_4[var_235_0])
			setActive(arg_235_2:Find("sub"), var_232_4[var_235_0] and not var_232_3[var_235_0])
			setImageAlpha(arg_235_2, not var_232_3[var_235_0] and not var_232_4[var_235_0] and 0.3 or 1)
		end
	end)
end

function updateEquipUpgradeInfo(arg_236_0, arg_236_1, arg_236_2)
	local var_236_0 = arg_236_0:Find("attr_tpl")

	var_0_22(arg_236_0:Find("attrs"), var_236_0, arg_236_1.attrs, arg_236_2)
	setActive(arg_236_0:Find("weapon"), #arg_236_1.weapon.sub > 0)

	if #arg_236_1.weapon.sub > 0 then
		var_0_22(arg_236_0:Find("weapon"), var_236_0, {
			arg_236_1.weapon
		}, arg_236_2)
	end

	setActive(arg_236_0:Find("equip_info"), #arg_236_1.equipInfo.sub > 0)

	if #arg_236_1.equipInfo.sub > 0 then
		var_0_22(arg_236_0:Find("equip_info"), var_236_0, {
			arg_236_1.equipInfo
		}, arg_236_2)
	end
end

function SetCanvasOverrideSorting(arg_237_0, arg_237_1)
	local var_237_0 = arg_237_0.parent

	arg_237_0:SetParent(pg.LayerWeightMgr.GetInstance().uiOrigin, false)

	if isActive(arg_237_0) then
		GetOrAddComponent(arg_237_0, typeof(Canvas)).overrideSorting = arg_237_1
	else
		setActive(arg_237_0, true)

		GetOrAddComponent(arg_237_0, typeof(Canvas)).overrideSorting = arg_237_1

		setActive(arg_237_0, false)
	end

	arg_237_0:SetParent(var_237_0, false)
end

function SetTFLayerOrder(arg_238_0, arg_238_1)
	local var_238_0 = {}
	local var_238_1 = arg_238_0:GetComponentsInChildren(typeof(Renderer), true):ToTable()

	table.insertto(var_238_0, var_238_1)

	local var_238_2 = arg_238_0:GetComponentsInChildren(typeof(Canvas), true):ToTable()

	table.insertto(var_238_0, var_238_2)

	for iter_238_0, iter_238_1 in ipairs(var_238_0) do
		iter_238_1.sortingOrder = arg_238_1
	end
end

function createNewGameObject(arg_239_0, arg_239_1)
	local var_239_0 = GameObject.New()

	if arg_239_0 then
		var_239_0.name = "model"
	end

	var_239_0.layer = arg_239_1 or Layer.UI

	return GetOrAddComponent(var_239_0, "RectTransform")
end

function CreateShell(arg_240_0)
	if type(arg_240_0) ~= "table" and type(arg_240_0) ~= "userdata" then
		return arg_240_0
	end

	local var_240_0 = setmetatable({
		__index = arg_240_0
	}, arg_240_0)

	return setmetatable({}, var_240_0)
end

function CameraFittingSettin(arg_241_0)
	local var_241_0 = GetComponent(arg_241_0, typeof(Camera))
	local var_241_1 = 1.7777777777777777
	local var_241_2 = Screen.width / Screen.height

	if var_241_2 < var_241_1 then
		local var_241_3 = var_241_2 / var_241_1

		var_241_0.rect = var_0_0.Rect.New(0, (1 - var_241_3) / 2, 1, var_241_3)
	end
end

function SwitchSpecialChar(arg_242_0, arg_242_1)
	if PLATFORM_CODE ~= PLATFORM_US then
		arg_242_0 = arg_242_0:gsub(" ", " ")
		arg_242_0 = arg_242_0:gsub("\t", "    ")
	end

	if not arg_242_1 then
		arg_242_0 = arg_242_0:gsub("\n", " ")
	end

	return arg_242_0
end

function AfterCheck(arg_243_0, arg_243_1)
	local var_243_0 = {}

	for iter_243_0, iter_243_1 in ipairs(arg_243_0) do
		var_243_0[iter_243_0] = iter_243_1[1]()
	end

	arg_243_1()

	for iter_243_2, iter_243_3 in ipairs(arg_243_0) do
		if var_243_0[iter_243_2] ~= iter_243_3[1]() then
			iter_243_3[2]()
		end

		var_243_0[iter_243_2] = iter_243_3[1]()
	end
end

function CompareFuncs(arg_244_0, arg_244_1)
	local var_244_0 = {}

	local function var_244_1(arg_245_0, arg_245_1)
		var_244_0[arg_245_0] = var_244_0[arg_245_0] or {}
		var_244_0[arg_245_0][arg_245_1] = var_244_0[arg_245_0][arg_245_1] or arg_244_0[arg_245_0](arg_245_1)

		return var_244_0[arg_245_0][arg_245_1]
	end

	return function(arg_246_0, arg_246_1)
		local var_246_0 = 1

		while var_246_0 <= #arg_244_0 do
			local var_246_1 = var_244_1(var_246_0, arg_246_0)
			local var_246_2 = var_244_1(var_246_0, arg_246_1)

			if var_246_1 == var_246_2 then
				var_246_0 = var_246_0 + 1
			else
				return var_246_1 < var_246_2
			end
		end

		return tobool(arg_244_1)
	end
end

function DropResultIntegration(arg_247_0)
	local var_247_0 = {}
	local var_247_1 = 1

	while var_247_1 <= #arg_247_0 do
		local var_247_2 = arg_247_0[var_247_1].type
		local var_247_3 = arg_247_0[var_247_1].id

		var_247_0[var_247_2] = var_247_0[var_247_2] or {}

		if var_247_0[var_247_2][var_247_3] then
			local var_247_4 = arg_247_0[var_247_0[var_247_2][var_247_3]]
			local var_247_5 = table.remove(arg_247_0, var_247_1)

			var_247_4.count = var_247_4.count + var_247_5.count
		else
			var_247_0[var_247_2][var_247_3] = var_247_1
			var_247_1 = var_247_1 + 1
		end
	end

	local var_247_6 = {
		function(arg_248_0)
			local var_248_0 = arg_248_0.type
			local var_248_1 = arg_248_0.id

			if var_248_0 == DROP_TYPE_SHIP then
				return 1
			elseif var_248_0 == DROP_TYPE_RESOURCE then
				if var_248_1 == 1 then
					return 2
				else
					return 3
				end
			elseif var_248_0 == DROP_TYPE_ITEM then
				if var_248_1 == 59010 then
					return 4
				elseif var_248_1 == 59900 then
					return 5
				else
					local var_248_2 = Item.getConfigData(var_248_1)
					local var_248_3 = var_248_2 and var_248_2.type or 0

					if var_248_3 == 9 then
						return 6
					elseif var_248_3 == 5 then
						return 7
					elseif var_248_3 == 4 then
						return 8
					elseif var_248_3 == 7 then
						return 9
					end
				end
			elseif var_248_0 == DROP_TYPE_VITEM and var_248_1 == 59011 then
				return 4
			end

			return 100
		end,
		function(arg_249_0)
			local var_249_0

			if arg_249_0.type == DROP_TYPE_SHIP then
				var_249_0 = pg.ship_data_statistics[arg_249_0.id]
			elseif arg_249_0.type == DROP_TYPE_ITEM then
				var_249_0 = Item.getConfigData(arg_249_0.id)
			end

			return (var_249_0 and var_249_0.rarity or 0) * -1
		end,
		function(arg_250_0)
			return arg_250_0.id
		end
	}

	table.sort(arg_247_0, CompareFuncs(var_247_6))
end

local function var_0_29()
	local var_251_0 = {}
	local var_251_1 = pg.TimeMgr.GetInstance():GetServerTime()

	for iter_251_0, iter_251_1 in ipairs(pg.login.all) do
		if pg.login[iter_251_1].date ~= "stop" then
			local var_251_2, var_251_3 = parseTimeConfig(pg.login[iter_251_1].date)

			assert(not var_251_3)

			if pg.TimeMgr.GetInstance():inTime(var_251_2, var_251_1) then
				table.insert(var_251_0, iter_251_1)
			end
		end
	end

	local function var_251_4(arg_252_0)
		local var_252_0 = pg.login[arg_252_0].effective_channel

		if type(var_252_0) == "table" then
			return var_252_0
		end

		if not var_252_0 or var_252_0 <= 0 then
			return {}
		end

		return {
			var_252_0
		}
	end

	local var_251_5 = {}

	if PLATFORM_CODE == PLATFORM_CH then
		local var_251_6 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()

		for iter_251_2, iter_251_3 in ipairs(var_251_0) do
			local var_251_7 = var_251_4(iter_251_3)

			if _.any(var_251_7, function(arg_253_0)
				return arg_253_0 == var_251_6
			end) or #var_251_7 == 0 then
				table.insert(var_251_5, iter_251_3)
			end
		end
	else
		for iter_251_4, iter_251_5 in ipairs(var_251_0) do
			if #var_251_4(iter_251_5) == 0 then
				table.insert(var_251_5, iter_251_5)
			end
		end
	end

	if #var_251_5 <= 0 then
		return 1
	end

	if #var_251_5 == 1 then
		return var_251_5[1]
	end

	table.sort(var_251_5, function(arg_254_0, arg_254_1)
		local var_254_0 = var_251_4(arg_254_0)
		local var_254_1 = var_251_4(arg_254_1)

		if #var_254_0 == #var_254_1 then
			return arg_254_1 < arg_254_0
		else
			return #var_254_0 > #var_254_1
		end
	end)

	return var_251_5[1]
end

function getLoginConfig()
	if LOGIN_HX and PlayerProxy.GetDeviceMaxPlayerLevel() <= pg.gameset.LOGIN_HX_LV.key_value then
		return false, "login", "", false, ""
	end

	local var_255_0 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_255_1 = var_0_29()
	local var_255_2 = pg.login[var_255_1].login_static

	var_255_2 = var_255_2 ~= "" and var_255_2 or "login"

	local var_255_3 = pg.login[var_255_1].login_cri
	local var_255_4 = var_255_3 ~= "" and true or false
	local var_255_5 = pg.login[var_255_1].op_play == 1 and true or false
	local var_255_6 = noEmptyStr(pg.login[var_255_1].op_time)
	local var_255_7 = ""

	if not var_255_6 or var_255_6 == "stop" then
		var_255_5 = false
	else
		local var_255_8, var_255_9 = parseTimeConfig(pg.login[var_255_1].date)

		assert(not var_255_9)

		var_255_7 = table.concat(var_255_8[2][1])

		if not pg.TimeMgr.GetInstance():inTime(var_255_8, var_255_0) then
			var_255_5 = false
		end
	end

	return var_255_4, var_255_4 and var_255_3 or var_255_2, pg.login[var_255_1].bgm, var_255_5, var_255_7
end

function setIntimacyIcon(arg_256_0, arg_256_1, arg_256_2)
	local var_256_0 = {}
	local var_256_1

	seriesAsync({
		function(arg_257_0)
			if arg_256_0.childCount > 0 then
				var_256_1 = arg_256_0:GetChild(0)

				arg_257_0()
			else
				LoadAnyAsync("template/intimacytpl", "", typeof(GameObject), function(arg_258_0)
					if arg_256_0.childCount == 0 then
						var_256_1 = tf(arg_258_0)

						setParent(var_256_1, arg_256_0)
						arg_257_0()
					end
				end)
			end
		end,
		function(arg_259_0)
			setImageAlpha(var_256_1, arg_256_2 and 0 or 1)
			eachChild(var_256_1, function(arg_260_0)
				setActive(arg_260_0, false)
			end)

			if arg_256_2 then
				local var_259_0 = var_256_1:Find(arg_256_2 .. "(Clone)")

				if not var_259_0 then
					LoadAnyAsync("ui/" .. arg_256_2, "", typeof(GameObject), function(arg_261_0)
						setParent(arg_261_0, var_256_1)
						setActive(arg_261_0, true)
					end)
				else
					setActive(var_259_0, true)
				end
			elseif arg_256_1 then
				setImageSprite(var_256_1, LoadSprite("energy", arg_256_1), true)
			else
				assert(false, "param error")
			end
		end
	})
end

local var_0_30

function nowWorld()
	var_0_30 = var_0_30 or getProxy(WorldProxy)

	return var_0_30 and var_0_30.world
end

function removeWorld()
	var_0_30.world:Dispose()

	var_0_30.world = nil
	var_0_30 = nil
end

function switch(arg_264_0, arg_264_1, arg_264_2, ...)
	while type(arg_264_1[arg_264_0]) ~= "function" do
		if arg_264_1[arg_264_0] == nil then
			return existCall(arg_264_2, ...)
		else
			arg_264_0 = arg_264_1[arg_264_0]
		end
	end

	return arg_264_1[arg_264_0](...)
end

function parseTimeConfig(arg_265_0)
	if type(arg_265_0[1]) == "table" then
		return arg_265_0[2], arg_265_0[1]
	else
		return arg_265_0
	end
end

local var_0_31 = {
	__add = function(arg_266_0, arg_266_1)
		return NewPos(arg_266_0.x + arg_266_1.x, arg_266_0.y + arg_266_1.y)
	end,
	__sub = function(arg_267_0, arg_267_1)
		return NewPos(arg_267_0.x - arg_267_1.x, arg_267_0.y - arg_267_1.y)
	end,
	__mul = function(arg_268_0, arg_268_1)
		if type(arg_268_1) == "number" then
			return NewPos(arg_268_0.x * arg_268_1, arg_268_0.y * arg_268_1)
		else
			return NewPos(arg_268_0.x * arg_268_1.x, arg_268_0.y * arg_268_1.y)
		end
	end,
	__eq = function(arg_269_0, arg_269_1)
		return arg_269_0.x == arg_269_1.x and arg_269_0.y == arg_269_1.y
	end,
	__tostring = function(arg_270_0)
		return arg_270_0.x .. "_" .. arg_270_0.y
	end
}

function NewPos(arg_271_0, arg_271_1)
	assert(arg_271_0 and arg_271_1)

	local var_271_0 = setmetatable({
		x = arg_271_0,
		y = arg_271_1
	}, var_0_31)

	function var_271_0.SqrMagnitude(arg_272_0)
		return arg_272_0.x * arg_272_0.x + arg_272_0.y * arg_272_0.y
	end

	function var_271_0.Normalize(arg_273_0)
		local var_273_0 = arg_273_0:SqrMagnitude()

		if var_273_0 > 1e-05 then
			return arg_273_0 * (1 / math.sqrt(var_273_0))
		else
			return NewPos(0, 0)
		end
	end

	return var_271_0
end

local var_0_32

function Timekeeping()
	warning(Time.realtimeSinceStartup - (var_0_32 or Time.realtimeSinceStartup), Time.realtimeSinceStartup)

	var_0_32 = Time.realtimeSinceStartup
end

function GetRomanDigit(arg_275_0)
	return (string.char(226, 133, 160 + (arg_275_0 - 1)))
end

function GetRomanDigitPlus(arg_276_0)
	if arg_276_0 > 0 and arg_276_0 <= 10 then
		return GetRomanDigit(arg_276_0)
	else
		return switch(arg_276_0, {
			[11] = function()
				return "XI"
			end
		}, function()
			return arg_276_0
		end)
	end
end

function quickPlayAnimator(arg_279_0, arg_279_1)
	arg_279_0:GetComponent(typeof(Animator)):Play(arg_279_1, -1, 0)
end

function quickCheckAndPlayAnimator(arg_280_0, arg_280_1)
	local var_280_0 = arg_280_0:GetComponent(typeof(Animator))

	var_280_0.enabled = true

	local var_280_1 = Animator.StringToHash(arg_280_1)

	if var_280_0:HasState(0, var_280_1) then
		var_280_0:Play(arg_280_1, -1, 0)
	end
end

function quickPlayAnimation(arg_281_0, arg_281_1)
	local var_281_0 = arg_281_0:GetComponent(typeof(Animation))

	var_281_0:Stop()
	var_281_0:Play(arg_281_1)
end

function getSurveyUrl(arg_282_0)
	local var_282_0 = pg.survey_data_template[arg_282_0]
	local var_282_1

	if not IsUnityEditor then
		if PLATFORM_CODE == PLATFORM_CH then
			local var_282_2 = getProxy(UserProxy):GetCacheGatewayInServerLogined()

			if var_282_2 == PLATFORM_ANDROID then
				if LuaHelper.GetCHPackageType() == PACKAGE_TYPE_BILI then
					var_282_1 = var_282_0.main_url
				else
					var_282_1 = var_282_0.uo_url
				end
			elseif var_282_2 == PLATFORM_IPHONEPLAYER then
				var_282_1 = var_282_0.ios_url
			end
		elseif PLATFORM_CODE == PLATFORM_US or PLATFORM_CODE == PLATFORM_JP or PLATFORM_CODE == PLATFORM_KR then
			var_282_1 = var_282_0.main_url
		end
	else
		var_282_1 = var_282_0.main_url
	end

	local var_282_3 = getProxy(PlayerProxy):getRawData().id
	local var_282_4 = getProxy(UserProxy):getRawData().arg2 or ""
	local var_282_5
	local var_282_6 = PLATFORM == PLATFORM_ANDROID and 1 or PLATFORM == PLATFORM_IPHONEPLAYER and 2 or 3
	local var_282_7 = getProxy(UserProxy):getRawData()
	local var_282_8 = getProxy(ServerProxy):getRawData()[var_282_7 and var_282_7.server or 0]
	local var_282_9 = var_282_8 and var_282_8.id or ""
	local var_282_10 = getProxy(PlayerProxy):getRawData().level
	local var_282_11 = var_282_3 .. "_" .. arg_282_0
	local var_282_12 = var_282_1
	local var_282_13 = {
		var_282_3,
		var_282_4,
		var_282_6,
		var_282_9,
		var_282_10,
		var_282_11
	}

	if var_282_12 then
		for iter_282_0, iter_282_1 in ipairs(var_282_13) do
			var_282_12 = string.gsub(var_282_12, "$" .. iter_282_0, tostring(iter_282_1))
		end
	end

	originalPrint("survey url", tostring(var_282_12))

	return var_282_12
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

function FilterVarchar(arg_284_0)
	assert(type(arg_284_0) == "string" or type(arg_284_0) == "table")

	if arg_284_0 == "" then
		return nil
	end

	return arg_284_0
end

function getGameset(arg_285_0)
	local var_285_0 = pg.gameset[arg_285_0]

	assert(var_285_0)

	return {
		var_285_0.key_value,
		var_285_0.description
	}
end

function getDorm3dGameset(arg_286_0)
	local var_286_0 = pg.dorm3d_set[arg_286_0]

	assert(var_286_0)

	return {
		var_286_0.key_value_int,
		var_286_0.key_value_varchar
	}
end

function GetChargePrice(arg_287_0)
	if PLATFORM_CODE == PLATFORM_US then
		return math.floor(arg_287_0 / 100) .. "." .. arg_287_0 - math.floor(arg_287_0 / 100) * 100
	else
		return arg_287_0
	end
end

function GetItemsOverflowDic(arg_288_0)
	arg_288_0 = arg_288_0 or {}

	local var_288_0 = {
		[DROP_TYPE_ITEM] = {},
		[DROP_TYPE_RESOURCE] = {},
		[DROP_TYPE_EQUIP] = 0,
		[DROP_TYPE_SHIP] = 0,
		[DROP_TYPE_WORLD_ITEM] = 0
	}

	while #arg_288_0 > 0 do
		local var_288_1 = table.remove(arg_288_0)

		switch(var_288_1.type, {
			[DROP_TYPE_ITEM] = function()
				if var_288_1:getConfig("open_directly") == 1 then
					for iter_289_0, iter_289_1 in ipairs(var_288_1:getConfig("display_icon")) do
						local var_289_0 = Drop.Create(iter_289_1)

						var_289_0.count = var_289_0.count * var_288_1.count

						table.insert(arg_288_0, var_289_0)
					end
				elseif var_288_1:getSubClass():IsShipExpType() then
					var_288_0[var_288_1.type][var_288_1.id] = defaultValue(var_288_0[var_288_1.type][var_288_1.id], 0) + var_288_1.count
				end
			end,
			[DROP_TYPE_RESOURCE] = function()
				var_288_0[var_288_1.type][var_288_1.id] = defaultValue(var_288_0[var_288_1.type][var_288_1.id], 0) + var_288_1.count
			end,
			[DROP_TYPE_EQUIP] = function()
				var_288_0[var_288_1.type] = var_288_0[var_288_1.type] + var_288_1.count
			end,
			[DROP_TYPE_SHIP] = function()
				var_288_0[var_288_1.type] = var_288_0[var_288_1.type] + var_288_1.count
			end,
			[DROP_TYPE_WORLD_ITEM] = function()
				var_288_0[var_288_1.type] = var_288_0[var_288_1.type] + var_288_1.count
			end
		})
	end

	return var_288_0
end

function CheckOverflow(arg_294_0, arg_294_1)
	local var_294_0 = {}
	local var_294_1 = arg_294_0[DROP_TYPE_RESOURCE][PlayerConst.ResGold] or 0
	local var_294_2 = arg_294_0[DROP_TYPE_RESOURCE][PlayerConst.ResOil] or 0
	local var_294_3 = arg_294_0[DROP_TYPE_EQUIP]
	local var_294_4 = arg_294_0[DROP_TYPE_SHIP]
	local var_294_5 = getProxy(PlayerProxy):getRawData()
	local var_294_6 = false

	if arg_294_1 then
		local var_294_7 = var_294_5:OverStore(PlayerConst.ResStoreGold, var_294_1)
		local var_294_8 = var_294_5:OverStore(PlayerConst.ResStoreOil, var_294_2)

		if var_294_7 > 0 or var_294_8 > 0 then
			var_294_0.isStoreOverflow = {
				var_294_7,
				var_294_8
			}
		end
	else
		if var_294_1 > 0 and var_294_5:GoldMax(var_294_1) then
			return false, "gold"
		end

		if var_294_2 > 0 and var_294_5:OilMax(var_294_2) then
			return false, "oil"
		end
	end

	var_294_0.isExpBookOverflow = {}

	for iter_294_0, iter_294_1 in pairs(arg_294_0[DROP_TYPE_ITEM]) do
		local var_294_9 = Item.getConfigData(iter_294_0)

		if getProxy(BagProxy):getItemCountById(iter_294_0) + iter_294_1 > var_294_9.max_num then
			table.insert(var_294_0.isExpBookOverflow, iter_294_0)
		end
	end

	local var_294_10 = getProxy(EquipmentProxy):getCapacity()

	if var_294_3 > 0 and var_294_10 >= var_294_5:getMaxEquipmentBag() then
		return false, "equip"
	end

	local var_294_11 = getProxy(BayProxy):getShipCount()

	if var_294_4 > 0 and var_294_4 + var_294_11 > var_294_5:getMaxShipBag() then
		return false, "ship"
	end

	return true, var_294_0
end

function CheckEquipLimit(arg_295_0)
	local var_295_0 = {}

	for iter_295_0, iter_295_1 in pairs(arg_295_0) do
		if iter_295_1.type == DROP_TYPE_EQUIP then
			local var_295_1 = iter_295_1:getConfig("group")

			if pg.equip_data_limit[var_295_1] then
				var_295_0[var_295_1] = defaultValue(var_295_0[var_295_1], 0) + iter_295_1.count
			end
		end
	end

	local var_295_2 = {}

	for iter_295_2, iter_295_3 in pairs(var_295_0) do
		local var_295_3 = pg.equip_data_limit[iter_295_2]
		local var_295_4 = pg.equip_data_template.get_id_list_by_group[iter_295_2]
		local var_295_5 = underscore.reduce(var_295_4, 0, function(arg_296_0, arg_296_1)
			local var_296_0 = getProxy(EquipmentProxy):getEquipmentById(arg_296_1)

			return arg_296_0 + (var_296_0 and var_296_0.count or 0) + getProxy(BayProxy):GetEquipCountInShips(arg_296_1)
		end)

		if var_295_5 + iter_295_3 > var_295_3.max then
			table.insert(var_295_2, {
				iter_295_2,
				var_295_5 + iter_295_3 - var_295_3.max
			})
		end
	end

	if #var_295_2 == 0 then
		return false
	end

	return var_295_2
end

function CheckShipExpOverflow(arg_297_0)
	local var_297_0 = getProxy(BagProxy)

	for iter_297_0, iter_297_1 in pairs(arg_297_0[DROP_TYPE_ITEM]) do
		if var_297_0:getItemCountById(iter_297_0) + iter_297_1 > Item.getConfigData(iter_297_0).max_num then
			return false
		end
	end

	return true
end

local var_0_33 = {
	[17] = "item_type17_tip2",
	tech = "techpackage_item_use_confirm",
	[16] = "item_type16_tip2",
	[11] = "equip_skin_detail_tip",
	[13] = "item_type13_tip2"
}

function RegisterDetailButton(arg_298_0, arg_298_1, arg_298_2)
	Drop.Change(arg_298_2)
	switch(arg_298_2.type, {
		[DROP_TYPE_ITEM] = function()
			if Item.StaticIsExchangeSkinType(arg_298_2:getConfig("type"), arg_298_2:getConfig("virtual_type")) then
				local var_299_0 = Item.New({
					id = arg_298_2.id
				})
				local var_299_1 = var_299_0:getConfig("usage_arg")
				local var_299_2 = var_299_1[3]

				if var_299_0:IsVItemSkinCoupon() or Item.InTimeLimitSkinAssigned(arg_298_2.id) then
					var_299_2 = table.mergeArray(var_299_1[2], var_299_2, true)
				end

				local var_299_3 = {}

				for iter_299_0, iter_299_1 in ipairs(var_299_1[2]) do
					var_299_3[iter_299_1] = true
				end

				onButton(arg_298_0, arg_298_1, function()
					arg_298_0:closeView()
					pg.m02:sendNotification(GAME.LOAD_LAYERS, {
						parentContext = getProxy(ContextProxy):getCurrentContext(),
						context = Context.New({
							viewComponent = NewSelectSkinLayer,
							mediator = NewSkinAtlasMediator,
							data = {
								mode = SelectSkinLayer.MODE_VIEW,
								itemId = arg_298_2.id,
								selectableSkinList = underscore.map(var_299_2, function(arg_301_0)
									return SelectableSkin.New({
										id = arg_301_0,
										isTimeLimit = var_299_3[arg_301_0] or false
									})
								end)
							}
						})
					})
				end, SFX_PANEL)
				setActive(arg_298_1, true)
			elseif arg_298_2:getConfig("usage") ~= ItemUsage.EX_RE_MAP then
				local var_299_4 = getProxy(TechnologyProxy):getItemCanUnlockBluePrint(arg_298_2.id) and "tech" or arg_298_2:getConfig("type")

				if var_0_33[var_299_4] then
					local var_299_5 = {
						item2Row = true,
						content = i18n(var_0_33[var_299_4]),
						itemList = underscore.map(arg_298_2:getConfig("display_icon"), function(arg_302_0)
							return Drop.Create(arg_302_0)
						end)
					}

					if var_299_4 == 11 then
						onButton(arg_298_0, arg_298_1, function()
							arg_298_0:emit(BaseUI.ON_DROP_LIST_OWN, var_299_5)
						end, SFX_PANEL)
					else
						onButton(arg_298_0, arg_298_1, function()
							arg_298_0:emit(BaseUI.ON_DROP_LIST, var_299_5)
						end, SFX_PANEL)
					end
				end

				setActive(arg_298_1, tobool(var_0_33[var_299_4]))
			end
		end,
		[DROP_TYPE_EQUIP] = function()
			onButton(arg_298_0, arg_298_1, function()
				arg_298_0:emit(BaseUI.ON_DROP, arg_298_2)
			end, SFX_PANEL)
			setActive(arg_298_1, true)
		end,
		[DROP_TYPE_SPWEAPON] = function()
			onButton(arg_298_0, arg_298_1, function()
				arg_298_0:emit(BaseUI.ON_DROP, arg_298_2)
			end, SFX_PANEL)
			setActive(arg_298_1, true)
		end,
		[DROP_TYPE_GALLERY] = function()
			onButton(arg_298_0, arg_298_1, function()
				arg_298_0:emit(BaseUI.ON_NEW_STYLE_DROP, {
					useDeepShow = true,
					drop = arg_298_2
				})
			end, SFX_PANEL)
			setActive(arg_298_1, true)
		end
	}, function()
		setActive(arg_298_1, false)
	end)
end

function RegisterNewStyleDetailButton(arg_312_0, arg_312_1, arg_312_2)
	Drop.Change(arg_312_2)
	switch(arg_312_2.type, {
		[DROP_TYPE_ITEM] = function()
			local var_313_0 = getProxy(TechnologyProxy):getItemCanUnlockBluePrint(arg_312_2.id) and "tech" or arg_312_2:getConfig("type")

			if var_0_33[var_313_0] then
				local var_313_1 = {
					useDeepShow = true,
					showOwn = var_313_0 == 11,
					content = i18n(var_0_33[var_313_0]),
					itemList = underscore.map(arg_312_2:getConfig("display_icon"), function(arg_314_0)
						return Drop.Create(arg_314_0)
					end)
				}

				onButton(arg_312_0, arg_312_1, function()
					arg_312_0:emit(BaseUI.ON_NEW_STYLE_ITEMS, var_313_1)
				end, SFX_PANEL)
			end

			setActive(arg_312_1, tobool(var_0_33[var_313_0]))
		end
	}, function()
		setActive(arg_312_1, false)
	end)
end

function UpdateOwnDisplay(arg_317_0, arg_317_1)
	local var_317_0, var_317_1 = arg_317_1:getOwnedCount()

	setActive(arg_317_0, var_317_1 and var_317_0 > 0)

	if var_317_1 and var_317_0 > 0 then
		setText(arg_317_0:Find("label"), i18n("word_own1"))
		setText(arg_317_0:Find("Text"), var_317_0)
	end
end

function Damp(arg_318_0, arg_318_1, arg_318_2)
	arg_318_1 = Mathf.Max(1, arg_318_1)

	local var_318_0 = Mathf.Epsilon

	if arg_318_1 < var_318_0 or var_318_0 > Mathf.Abs(arg_318_0) then
		return arg_318_0
	end

	if arg_318_2 < var_318_0 then
		return 0
	end

	local var_318_1 = -4.605170186

	return arg_318_0 * (1 - Mathf.Exp(var_318_1 * arg_318_2 / arg_318_1))
end

function parseEquipCode(arg_319_0)
	local var_319_0 = {}

	if arg_319_0 and arg_319_0 ~= "" then
		local var_319_1 = base64.dec(arg_319_0)

		var_319_0 = string.split(var_319_1, "/")
		var_319_0[5], var_319_0[6] = unpack(string.split(var_319_0[5], "\\"))

		if #var_319_0 < 6 or arg_319_0 ~= base64.enc(table.concat({
			table.concat(underscore.first(var_319_0, 5), "/"),
			var_319_0[6]
		}, "\\")) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_illegal"))

			var_319_0 = {}
		end
	end

	for iter_319_0 = 1, 6 do
		var_319_0[iter_319_0] = var_319_0[iter_319_0] and tonumber(var_319_0[iter_319_0], 32) or 0
	end

	return var_319_0
end

function buildEquipCode(arg_320_0)
	local var_320_0 = underscore.map(arg_320_0:getAllEquipments(), function(arg_321_0)
		return ConversionBase(32, arg_321_0 and arg_321_0.id or 0)
	end)
	local var_320_1 = {
		table.concat(var_320_0, "/"),
		ConversionBase(32, checkExist(arg_320_0:GetSpWeapon(), {
			"id"
		}) or 0)
	}

	return base64.enc(table.concat(var_320_1, "\\"))
end

function buildEquipAndSpCode(arg_322_0, arg_322_1)
	local var_322_0 = underscore.map(arg_322_0, function(arg_323_0)
		return ConversionBase(32, arg_323_0 and arg_323_0.id or 0)
	end)
	local var_322_1 = {
		table.concat(var_322_0, "/"),
		ConversionBase(32, checkExist(arg_322_1, {
			"id"
		}) or 0)
	}

	return base64.enc(table.concat(var_322_1, "\\"))
end

function setDirectorSpeed(arg_324_0, arg_324_1)
	GetComponent(arg_324_0, typeof(TimelineSpeed)):SetTimelineSpeed(arg_324_1)
end

function setDefaultZeroMetatable(arg_325_0)
	return setmetatable(arg_325_0, {
		__index = function(arg_326_0, arg_326_1)
			if rawget(arg_326_0, arg_326_1) == nil then
				arg_326_0[arg_326_1] = 0
			end

			return arg_326_0[arg_326_1]
		end
	})
end

function checkABExist(arg_327_0)
	if EDITOR_TOOL then
		return AssetBundleHelper.BundleExist(arg_327_0)
	else
		return PathMgr.FileExists(PathMgr.getAssetBundle(arg_327_0))
	end
end

function compareNumber(arg_328_0, arg_328_1, arg_328_2)
	return switch(arg_328_1, {
		[">"] = function()
			return arg_328_0 > arg_328_2
		end,
		[">="] = function()
			return arg_328_0 >= arg_328_2
		end,
		["="] = function()
			return arg_328_0 == arg_328_2
		end,
		["<"] = function()
			return arg_328_0 < arg_328_2
		end,
		["<="] = function()
			return arg_328_0 <= arg_328_2
		end
	})
end

function ArabicToRoman(arg_334_0)
	local var_334_0 = {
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

	local function var_334_1(arg_335_0, arg_335_1)
		return select(2, arg_335_0:gsub(arg_335_1, ""))
	end

	local var_334_2 = ""

	while arg_334_0 > 0 do
		for iter_334_0, iter_334_1 in pairs(var_334_0) do
			local var_334_3 = iter_334_1[2]
			local var_334_4 = iter_334_1[1]

			while var_334_4 <= arg_334_0 do
				var_334_2 = var_334_2 .. var_334_3
				arg_334_0 = arg_334_0 - var_334_4
			end
		end
	end

	if arg_334_0 > 10000 then
		local var_334_5 = var_334_1(var_334_2, "M")

		var_334_2 = "M*" .. var_334_5 .. " " .. var_334_2
	end

	return var_334_2
end

function stringInset(arg_336_0, ...)
	for iter_336_0, iter_336_1 in ipairs({
		...
	}) do
		arg_336_0 = string.gsub(arg_336_0, "$" .. iter_336_0, iter_336_1)
	end

	return arg_336_0
end

function StringStartsWith(arg_337_0, arg_337_1)
	return string.sub(arg_337_0, 1, string.len(arg_337_1)) == arg_337_1
end

function GetActTimeDesc(arg_338_0, arg_338_1, arg_338_2, arg_338_3, arg_338_4, arg_338_5, arg_338_6, arg_338_7, arg_338_8)
	if arg_338_0 then
		arg_338_1 = false
	end

	if arg_338_1 then
		return i18n("act_remaster_time_desc", arg_338_2, arg_338_3, arg_338_4, arg_338_5)
	else
		local var_338_0 = arg_338_6
		local var_338_1 = arg_338_7
		local var_338_2 = arg_338_8
		local var_338_3 = var_338_0
		local var_338_4 = var_338_1
		local var_338_5 = var_338_2

		if var_338_0 == "23" and var_338_1 == "59" and var_338_2 == "59" then
			var_338_3 = "24"

			local var_338_6 = "0"
			local var_338_7 = "0"
		end

		if arg_338_0 then
			if var_338_0 == "00" and var_338_1 == "00" and var_338_2 == "00" then
				return i18n("act_remaster_time_desc_with_hours_without_ch", arg_338_2, arg_338_3, arg_338_4, arg_338_5 - 1, "23", "59", "59")
			else
				return i18n("act_remaster_time_desc_with_hours_without_ch", arg_338_2, arg_338_3, arg_338_4, arg_338_5, var_338_0, var_338_1, var_338_2)
			end
		else
			return i18n("act_remaster_time_desc_with_hours", arg_338_2, arg_338_3, arg_338_4, arg_338_5, var_338_3)
		end
	end
end

function addSubLayer(arg_339_0, arg_339_1, arg_339_2, arg_339_3, arg_339_4)
	if arg_339_2 then
		while arg_339_1.parent do
			arg_339_1 = arg_339_1.parent
		end
	end

	local var_339_0 = {
		parentContext = arg_339_1,
		context = arg_339_0,
		callback = arg_339_3
	}

	var_339_0 = arg_339_4 and table.merge(var_339_0, arg_339_4) or var_339_0

	pg.m02:sendNotification(GAME.LOAD_LAYERS, var_339_0)
end

function PackIntToString(arg_340_0, arg_340_1)
	return tostring(arg_340_0) .. "," .. tostring(arg_340_1)
end

function UnpackIntFromString(arg_341_0)
	local var_341_0, var_341_1 = string.match(arg_341_0, "(%-?%d+),(%-?%d+)")

	return tonumber(var_341_0), tonumber(var_341_1)
end

function getRandomIdxByWeights(arg_342_0)
	local var_342_0 = 0

	for iter_342_0, iter_342_1 in ipairs(arg_342_0) do
		var_342_0 = var_342_0 + iter_342_1
	end

	assert(var_342_0 ~= 0, "总权重为0")

	local var_342_1 = math.random(1, var_342_0)
	local var_342_2 = 0

	for iter_342_2, iter_342_3 in ipairs(arg_342_0) do
		var_342_2 = var_342_2 + iter_342_3

		if var_342_1 <= var_342_2 then
			return iter_342_2
		end
	end

	return #arg_342_0
end
