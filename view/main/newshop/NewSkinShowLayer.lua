local var_0_0 = class("NewSkinShowLayer", import("...base.BaseUI"))
local var_0_1 = 1
local var_0_2 = 2
local var_0_3 = 3

function var_0_0.getUIName(arg_1_0)
	return "NewSkinShowUI"
end

function var_0_0.init(arg_2_0)
	arg_2_0.backBtn = arg_2_0._tf:Find("adapt/top/closeBtn")
	arg_2_0.homeBtn = arg_2_0._tf:Find("adapt/top/homeBtn")
	arg_2_0.bgs = arg_2_0._tf:Find("bgs")
	arg_2_0.resources = arg_2_0._tf:Find("adapt/top/resources")
	arg_2_0.limitTime = arg_2_0._tf:Find("adapt/top/skinTitle/limit_time")
	arg_2_0.skinName = arg_2_0._tf:Find("adapt/top/skinTitle/skin_name_mask/skin_name")
	arg_2_0.shipName = arg_2_0._tf:Find("adapt/top/skinTitle/name_mask/name")
	arg_2_0.changeSkin = arg_2_0._tf:Find("adapt/top/change_skin")
	arg_2_0.sdTg = arg_2_0._tf:Find("adapt/right/sdTg")
	arg_2_0.hideUITg = arg_2_0._tf:Find("adapt/right/hideUITg")
	arg_2_0.charContainer = arg_2_0._tf:Find("adapt/right/char_container")
	arg_2_0.backChara = arg_2_0.charContainer:Find("bg/back/chara")
	arg_2_0.charTf = arg_2_0.charContainer:Find("char")
	arg_2_0.furnitureContainer = arg_2_0.charContainer:Find("fur")
	arg_2_0.dynamicToggle = arg_2_0._tf:Find("adapt/right/functionsAndTags/dynamic")
	arg_2_0.showBgToggle = arg_2_0._tf:Find("adapt/right/functionsAndTags/showBg")
	arg_2_0.dynamicResToggle = arg_2_0._tf:Find("adapt/right/functionsAndTags/dynamic/l2d_res_state")
	arg_2_0.tagList = UIItemList.New(arg_2_0._tf:Find("adapt/right/functionsAndTags/tags"), arg_2_0._tf:Find("adapt/right/functionsAndTags/tags/tag"))
	arg_2_0.switchPreviewBtn = arg_2_0.charContainer:Find("switch")
	arg_2_0.painting = arg_2_0._tf:Find("painting")
	arg_2_0.paintingTF = arg_2_0._tf:Find("painting/paint")
	arg_2_0.defaultPaintingPosition = arg_2_0.paintingTF.anchoredPosition
	arg_2_0.defaultPaintingScale = arg_2_0.paintingTF.localScale
	arg_2_0.live2dContainer = arg_2_0._tf:Find("painting/paint/live2d")
	arg_2_0.spTF = arg_2_0._tf:Find("painting/paint/spinePainting")
	arg_2_0.spBg = arg_2_0._tf:Find("painting/paintBg/spinePainting")
	arg_2_0.equipBtn = arg_2_0._tf:Find("adapt/equipBtn")
	arg_2_0.noShipBtn = arg_2_0._tf:Find("adapt/noShipBtn")

	setText(arg_2_0._tf:Find("bgs/empty/Text"), i18n("shop_new_unfound"))
	setText(arg_2_0._tf:Find("adapt/top/title/Text"), i18n("shop_new_shop"))
	setText(arg_2_0.equipBtn:Find("Text"), i18n("shop_new_wear"))
	setText(arg_2_0.noShipBtn:Find("Text"), i18n("common_not_get_ship"))
	setActive(arg_2_0.switchPreviewBtn, false)
	setActive(arg_2_0.limitTime, false)

	arg_2_0.changeSkinToggle = ChangeSkinToggle.New(arg_2_0.changeSkin:Find("toggle_ui"))
	arg_2_0.downloads = {}
	arg_2_0.isToggleDynamic = false
	arg_2_0.isToggleShowBg = true
	arg_2_0.selectShipPage = ChangeShipSkinPage.New(arg_2_0._parentTf, arg_2_0.event)

	pg.UIMgr.GetInstance():OverlayPanel(arg_2_0._tf)
end

function var_0_0.didEnter(arg_3_0)
	arg_3_0.shipSkin = arg_3_0.contextData.skin
	arg_3_0.skinId = arg_3_0.shipSkin.id

	arg_3_0:SetResource()
	arg_3_0:UpdateMainView()
	onButton(arg_3_0, arg_3_0.backBtn, function()
		arg_3_0:closeView()
	end, SFX_CANCEL)
	onButton(arg_3_0, arg_3_0.homeBtn, function()
		arg_3_0:emit(var_0_0.ON_HOME)
	end, SFX_CANCEL)

	local var_3_0 = getProxy(PlayerProxy):getRawData().id

	onToggle(arg_3_0, arg_3_0.sdTg, function(arg_6_0)
		setActive(arg_3_0.charContainer, arg_6_0)
		PlayerPrefs.SetInt("LatestSkinShopLayerSdTg" .. var_3_0, arg_6_0 and 1 or 0)
		PlayerPrefs.Save()
	end, SFX_PANEL)

	local var_3_1 = PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. var_3_0, 0)

	triggerToggle(arg_3_0.sdTg, var_3_1 == 1)
	onToggle(arg_3_0, arg_3_0.sdTg, function(arg_7_0)
		setActive(arg_3_0.charContainer, arg_7_0)
	end, SFX_PANEL)
	onToggle(arg_3_0, arg_3_0.hideUITg, function(arg_8_0)
		setActive(arg_3_0._tf:Find("adapt/top"), not arg_8_0)
	end, SFX_PANEL)
	onButton(arg_3_0, arg_3_0.equipBtn, function()
		if arg_3_0.shipSkin:CantUse() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("without_ship_to_wear"))

			return
		end

		arg_3_0.selectShipPage:ExecuteAction("Show", arg_3_0.shipSkin)
	end, SFX_PANEL)
	onButton(arg_3_0, arg_3_0.noShipBtn, function()
		pg.TipsMgr.GetInstance():ShowTips(i18n("without_ship_to_wear"))
	end, SFX_PANEL)
	onButton(arg_3_0, arg_3_0.changeSkin, function()
		if ShipSkin.IsChangeSkin(arg_3_0.skinId) then
			arg_3_0.changeSkinId = ShipSkin.GetChangeSkinNextId(arg_3_0.skinId)

			arg_3_0:UpdateMainView()
		end
	end, SFX_PANEL)
end

function var_0_0.SetResource(arg_12_0)
	local var_12_0 = getProxy(PlayerProxy):getRawData()

	setText(arg_12_0.resources:Find("gem/Text"), var_12_0:getTotalGem())
	onButton(arg_12_0, arg_12_0.resources:Find("gem"), function()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
end

function var_0_0.UpdateMainView(arg_14_0)
	local var_14_0 = ShipSkin.IsChangeSkin(arg_14_0.skinId)

	setActive(arg_14_0.changeSkin, var_14_0)

	if var_14_0 then
		arg_14_0:FlushChangeSkin()
	end

	arg_14_0:FlushName()
	arg_14_0:FlushSkin()
	arg_14_0:FlushPaintingToggle()
	arg_14_0:FlushTag()
	arg_14_0:FlushBG()
	arg_14_0:FlushPainting()

	local var_14_1 = arg_14_0.shipSkin:CantUse()

	setActive(arg_14_0.equipBtn, not var_14_1)
	setActive(arg_14_0.noShipBtn, var_14_1)
end

function var_0_0.FlushChangeSkin(arg_15_0)
	local var_15_0 = ShipSkin.GetChangeSkinGroupId(arg_15_0.skinId)

	if not arg_15_0.changeSkinId then
		arg_15_0.changeSkinId = arg_15_0.skinId
	elseif ShipSkin.GetChangeSkinGroupId(arg_15_0.changeSkinId) == var_15_0 then
		arg_15_0.skinId = arg_15_0.changeSkinId
		arg_15_0.shipSkin = ShipSkin.New({
			id = arg_15_0.skinId
		})
	else
		arg_15_0.changeSkinId = arg_15_0.skinId
	end

	arg_15_0._toggleIndex = ShipSkin.GetChangeSkinIndex(arg_15_0.skinId)

	arg_15_0.changeSkinToggle:setSkinData(arg_15_0.skinId)
	setActive(arg_15_0.changeSkin, not arg_15_0.changeSkinToggle:IsAsmrSkin())
end

function var_0_0.FlushName(arg_16_0)
	local var_16_0 = pg.ship_skin_template[arg_16_0.skinId]

	setScrollText(arg_16_0.skinName, SwitchSpecialChar(var_16_0.name, true))

	if var_16_0.skin_type == ShipSkin.SKIN_TYPE_TB then
		setScrollText(arg_16_0.shipName, NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(arg_16_0.skinId)))
	else
		local var_16_1 = ShipGroup.getDefaultShipConfig(var_16_0.ship_group)

		setScrollText(arg_16_0.shipName, var_16_1.name)
	end
end

function var_0_0.FlushSkin(arg_17_0)
	if pg.ship_skin_template[arg_17_0.skinId].skin_type == ShipSkin.SKIN_TYPE_TB then
		setActive(arg_17_0.charContainer, false)

		return
	end

	setActive(arg_17_0.charContainer, true)

	local var_17_0 = pg.ship_skin_template[arg_17_0.skinId]

	arg_17_0:FlushChar(var_17_0.prefab, var_17_0.id)
	GetImageSpriteFromAtlasAsync("qicon/" .. var_17_0.painting, "", arg_17_0.backChara)
end

function var_0_0.FlushChar(arg_18_0, arg_18_1, arg_18_2)
	if arg_18_0.prefabName and arg_18_0.prefabName == arg_18_1 then
		return
	end

	arg_18_0:ReturnChar()

	arg_18_0.prefabName = arg_18_1
	arg_18_0.requestChar = arg_18_0._loader:GetSpineChar(arg_18_1, true, function(arg_19_0)
		arg_18_0.spineChar = tf(arg_19_0)

		local var_19_0 = pg.skinshop_spine_scale[arg_18_2]

		if var_19_0 then
			arg_18_0.spineChar.localScale = Vector3(var_19_0.skinshop_scale, var_19_0.skinshop_scale, 1)
		else
			arg_18_0.spineChar.localScale = Vector3(0.9, 0.9, 1)
		end

		arg_18_0.spineChar.localPosition = Vector3(0, 0, 0)

		pg.ViewUtils.SetLayer(arg_18_0.spineChar, Layer.UI)
		setParent(arg_18_0.spineChar, arg_18_0.charTf)
		arg_19_0:GetComponent("SpineAnimUI"):SetAction("normal", 0)
	end)
end

function var_0_0.FlushPaintingToggle(arg_20_0)
	removeOnToggle(arg_20_0.dynamicToggle)
	removeOnToggle(arg_20_0.showBgToggle)

	local var_20_0 = checkABExist("painting/" .. arg_20_0.shipSkin:getConfig("painting") .. "_n")

	if arg_20_0.isToggleShowBg and not var_20_0 then
		triggerToggle(arg_20_0.showBgToggle, false)

		arg_20_0.isToggleShowBg = false
	elseif var_20_0 then
		triggerToggle(arg_20_0.showBgToggle, true)

		arg_20_0.isToggleShowBg = true
	end

	local var_20_1 = arg_20_0.shipSkin:IsSpine() or arg_20_0.shipSkin:IsLive2d() or arg_20_0.shipSkin:IsSpinePlus() or arg_20_0.shipSkin:IsLive2dPlus()

	if var_20_1 and PlayerPrefs.GetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0) == 1 then
		arg_20_0.isToggleDynamic = true
	end

	if var_20_1 then
		local var_20_2 = 0

		if arg_20_0.shipSkin:IsSpine() then
			var_20_2 = 6
		elseif arg_20_0.shipSkin:IsLive2d() then
			var_20_2 = 1
		elseif arg_20_0.shipSkin:IsSpinePlus() then
			var_20_2 = 7
		elseif arg_20_0.shipSkin:IsLive2dPlus() then
			var_20_2 = 9
		end

		LoadImageSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_20_2) .. "_off", arg_20_0.dynamicToggle)
		LoadImageSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_20_2), arg_20_0.dynamicToggle:Find("select"))
	end

	if arg_20_0.isToggleDynamic and not var_20_1 then
		triggerToggle(arg_20_0.dynamicToggle, false)

		arg_20_0.isToggleDynamic = false
	elseif arg_20_0.isToggleDynamic and not arg_20_0.dynamicToggle:GetComponent(typeof(Toggle)).isOn then
		if (arg_20_0.shipSkin:IsLive2d() or arg_20_0.shipSkin:IsLive2dPlus()) and Live2dConst.GetLive2DArm32MatchAble() then
			arg_20_0.isToggleDynamic = false

			local var_20_3 = getProxy(PlayerProxy):getRawData().id

			PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_20_3, 0)
			PlayerPrefs.Save()
			triggerToggle(arg_20_0.dynamicToggle, false)
		else
			triggerToggle(arg_20_0.dynamicToggle, true)

			arg_20_0.isToggleDynamic = true
		end
	end

	if var_20_0 then
		onToggle(arg_20_0, arg_20_0.showBgToggle, function(arg_21_0)
			arg_20_0.isToggleShowBg = arg_21_0

			arg_20_0:FlushPainting()
			arg_20_0:FlushBG()
		end, SFX_PANEL)
	end

	if arg_20_0.shipSkin:IsSpine() or arg_20_0.shipSkin:IsLive2d() or arg_20_0.shipSkin:IsSpinePlus() or arg_20_0.shipSkin:IsLive2dPlus() then
		onToggle(arg_20_0, arg_20_0.dynamicToggle, function(arg_22_0)
			if arg_22_0 and Live2dConst.GetLive2DArm32MatchAble() and (arg_20_0.shipSkin:IsLive2d() or arg_20_0.shipSkin:IsLive2dPlus()) then
				Live2dConst.ShowLive2DArm32Tips()
				triggerToggle(arg_20_0.dynamicToggle, false)

				return
			end

			arg_20_0.isToggleDynamic = arg_22_0

			setActive(arg_20_0.showBgToggle, not arg_22_0 and var_20_0)
			arg_20_0:FlushPainting()
			arg_20_0:FlushDynamicPaintingResState()
			arg_20_0:RecordFlag(arg_22_0)
		end, SFX_PANEL)
	end

	if arg_20_0.isToggleDynamic then
		arg_20_0:FlushDynamicPaintingResState()
	end

	setActive(arg_20_0.dynamicToggle, var_20_1)
	setActive(arg_20_0.showBgToggle, not arg_20_0.isToggleDynamic and var_20_0)
end

function var_0_0.FlushPainting(arg_23_0)
	local var_23_0 = arg_23_0:GetPaintingState()
	local var_23_1 = pg.ship_skin_template[arg_23_0.skinId].painting
	local var_23_2 = ShipSkin.GetChangeSkinData(arg_23_0.skinId) and true or false

	if var_23_0 == var_0_2 and not arg_23_0:ExistL2dRes(var_23_1) or var_23_0 == var_0_3 and not arg_23_0:ExistSpineRes(var_23_1) then
		var_23_0 = var_0_1
	end

	if arg_23_0.paintingState and arg_23_0.paintingState.state == var_23_0 and arg_23_0.paintingState.id == arg_23_0.skinId and arg_23_0.paintingState.showBg == arg_23_0.isToggleShowBg and not var_23_2 then
		return
	end

	arg_23_0:ClearPainting()

	if var_23_0 == var_0_1 then
		arg_23_0:LoadMeshPainting(arg_23_0.isToggleShowBg)
	elseif var_23_0 == var_0_2 then
		arg_23_0:LoadL2dPainting()
	elseif var_23_0 == var_0_3 then
		arg_23_0:LoadSpinePainting()
	end

	arg_23_0.paintingState = {
		state = var_23_0,
		id = arg_23_0.skinId,
		showBg = arg_23_0.isToggleShowBg
	}

	arg_23_0:AdjustPainting(false)
end

function var_0_0.GetPaintingState(arg_24_0)
	if arg_24_0.isToggleDynamic and (arg_24_0.shipSkin:IsLive2d() or arg_24_0.shipSkin:IsLive2dPlus()) then
		return var_0_2
	elseif arg_24_0.isToggleDynamic and (arg_24_0.shipSkin:IsSpine() or arg_24_0.shipSkin:IsSpinePlus()) then
		if arg_24_0.shipSkin:getConfig("spine_use_live2d") == 1 then
			return var_0_2
		end

		return var_0_3
	else
		return var_0_1
	end
end

function var_0_0.ExistL2dRes(arg_25_0, arg_25_1)
	local var_25_0 = "live2d/" .. string.lower(arg_25_1)
	local var_25_1 = HXSet.autoHxShiftPath(var_25_0, nil, true)

	return checkABExist(var_25_1), var_25_1
end

function var_0_0.ExistSpineRes(arg_26_0, arg_26_1)
	local var_26_0 = "SpinePainting/" .. string.lower(arg_26_1)
	local var_26_1 = HXSet.autoHxShiftPath(var_26_0, nil, true)

	return checkABExist(var_26_1), var_26_1
end

function var_0_0.FlushBG(arg_27_0, arg_27_1)
	local var_27_0 = arg_27_0.skinId
	local var_27_1 = pg.ship_skin_template[var_27_0]
	local var_27_2

	if var_27_1.skin_type == ShipSkin.SKIN_TYPE_TB then
		var_27_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_27_0))
	else
		local var_27_3 = ShipGroup.getDefaultShipConfig(var_27_1.ship_group)

		var_27_2 = Ship.New({
			id = 999,
			configId = var_27_3.id,
			skin_id = var_27_0
		})
	end

	local var_27_4 = var_27_2:getShipBgPrint(true)
	local var_27_5 = pg.ship_skin_template[var_27_0].painting

	if (arg_27_0.isToggleShowBg or not checkABExist("painting/" .. var_27_5 .. "_n")) and var_27_1.bg_sp ~= "" then
		var_27_4 = var_27_1.bg_sp
	end

	local var_27_6 = var_27_4 ~= var_27_2:rarity2bgPrintForGet()

	if var_27_6 then
		pg.DynamicBgMgr.GetInstance():LoadBg(arg_27_0, var_27_4, arg_27_0.bgs:Find("diffBg"), arg_27_0.bgs:Find("diffBg/bg"), function(arg_28_0)
			if arg_27_1 then
				arg_27_1()
			end
		end, function(arg_29_0)
			if arg_27_1 then
				arg_27_1()
			end
		end)
	else
		pg.DynamicBgMgr.GetInstance():ClearBg(arg_27_0:getUIName())

		if arg_27_1 then
			arg_27_1()
		end
	end

	setActive(arg_27_0.bgs:Find("diffBg"), var_27_6)
	setActive(arg_27_0.bgs:Find("default"), not var_27_6)
end

function var_0_0.FlushDynamicPaintingResState(arg_30_0)
	if not arg_30_0.isToggleDynamic then
		return
	end

	local var_30_0 = arg_30_0:GetPaintingState()
	local var_30_1 = false
	local var_30_2 = ""
	local var_30_3 = pg.ship_skin_template[arg_30_0.skinId].painting

	if var_0_2 == var_30_0 then
		var_30_1, var_30_2 = arg_30_0:ExistL2dRes(var_30_3)
	elseif var_0_3 == var_30_0 then
		var_30_1, var_30_2 = arg_30_0:ExistSpineRes(var_30_3)
	end

	setActive(arg_30_0.dynamicResToggle, not var_30_1)
	removeOnButton(arg_30_0.dynamicResToggle)

	if not var_30_1 and var_30_2 ~= "" then
		onButton(arg_30_0, arg_30_0.dynamicResToggle, function()
			arg_30_0:DownloadDynamicPainting(var_30_2)
		end, SFX_PANEL)
	end
end

function var_0_0.DownloadDynamicPainting(arg_32_0, arg_32_1)
	local var_32_0 = arg_32_0.skinId

	if arg_32_0.downloads[var_32_0] then
		return
	end

	local var_32_1 = SkinShopDownloadRequest.New()

	arg_32_0.downloads[var_32_0] = var_32_1

	var_32_1:Start(arg_32_1, function(arg_33_0)
		if arg_33_0 and arg_32_0.paintingState and arg_32_0.paintingState.id == arg_32_0.skinId then
			arg_32_0:FlushPainting()
			arg_32_0:FlushDynamicPaintingResState()
		end

		var_32_1:Dispose()

		arg_32_0.downloads[var_32_0] = nil
	end)
end

function var_0_0.RecordFlag(arg_34_0, arg_34_1)
	local var_34_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_34_0, arg_34_1 and 1 or 0)
	PlayerPrefs.Save()
	arg_34_0:emit(LatestSkinShopMediator.ON_RECORD_ANIM_PREVIEW_BTN, arg_34_1)
end

function var_0_0.LoadMeshPainting(arg_35_0, arg_35_1)
	local var_35_0 = findTF(arg_35_0.paintingTF, "fitter")
	local var_35_1 = GetOrAddComponent(var_35_0, "PaintingScaler")

	var_35_1.FrameName = "chuanwu"
	var_35_1.Tween = 1

	local var_35_2 = pg.ship_skin_template[arg_35_0.skinId].painting
	local var_35_3 = var_35_2

	if not arg_35_1 and checkABExist("painting/" .. var_35_2 .. "_n") then
		var_35_2 = var_35_2 .. "_n"
	end

	if not checkABExist("painting/" .. var_35_2) then
		return
	end

	pg.UIMgr.GetInstance():LoadingOn()
	assert(not arg_35_0.requestPaint)

	arg_35_0.requestPaint = arg_35_0._loader:GetPainting(var_35_2, true, function(arg_36_0)
		pg.UIMgr.GetInstance():LoadingOff()
		setParent(arg_36_0, var_35_0, false)
		ShipExpressionHelper.SetExpression(var_35_0:GetChild(0), var_35_3)

		arg_35_0.paintingName = var_35_2

		if arg_35_0.paintingState and arg_35_0.paintingState.id ~= arg_35_0.skinId then
			arg_35_0:ClearMeshPainting()
		end
	end)
end

function var_0_0.ClearMeshPainting(arg_37_0)
	local var_37_0 = arg_37_0.paintingTF:Find("fitter")

	if arg_37_0.paintingName and var_37_0.childCount > 0 then
		local var_37_1 = var_37_0:GetChild(0).gameObject
	end

	arg_37_0.paintingName = nil

	if arg_37_0.requestPaint then
		arg_37_0._loader:CancelRequest(arg_37_0.requestPaint)

		arg_37_0.requestPaint = nil
	end
end

function var_0_0.LoadL2dPainting(arg_38_0)
	local var_38_0 = arg_38_0.skinId
	local var_38_1 = pg.ship_skin_template[var_38_0].skin_type
	local var_38_2

	if var_38_1 == ShipSkin.SKIN_TYPE_TB then
		var_38_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_38_0))
	else
		local var_38_3 = pg.ship_skin_template[var_38_0].ship_group
		local var_38_4 = ShipGroup.getDefaultShipConfig(var_38_3)

		var_38_2 = Ship.New({
			noChangeSkin = true,
			configId = var_38_4.id,
			skin_id = var_38_0
		})
	end

	local var_38_5 = Live2DPainting.GenerateData({
		ship = var_38_2,
		position = Vector3(0, 0, -1),
		parent = arg_38_0.live2dContainer,
		offset = var_38_2:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	arg_38_0.live2dChar = Live2DPainting.New(var_38_5, function(arg_39_0)
		arg_39_0:IgonreReactPos(true)

		if arg_38_0.paintingState and arg_38_0.paintingState.id ~= arg_38_0.skinId then
			arg_38_0:ClearL2dPainting()
		end

		arg_39_0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

function var_0_0.ClearL2dPainting(arg_40_0)
	if arg_40_0.live2dChar then
		arg_40_0.live2dChar:Dispose()

		arg_40_0.live2dChar = nil
	end
end

function var_0_0.LoadSpinePainting(arg_41_0)
	local var_41_0 = arg_41_0.skinId
	local var_41_1 = pg.ship_skin_template[var_41_0].skin_type
	local var_41_2

	if var_41_1 == ShipSkin.SKIN_TYPE_TB then
		var_41_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_41_0))
	else
		local var_41_3 = pg.ship_skin_template[var_41_0].ship_group
		local var_41_4 = ShipGroup.getDefaultShipConfig(var_41_3)

		var_41_2 = Ship.New({
			noChangeSkin = true,
			configId = var_41_4.id,
			skin_id = var_41_0
		})
	end

	local var_41_5 = SpinePainting.GenerateData({
		ship = var_41_2,
		position = Vector3(0, 0, 0),
		parent = arg_41_0.spTF,
		effectParent = arg_41_0.spBg,
		offset = var_41_2:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	arg_41_0.spinePainting = SpinePainting.New(var_41_5, function(arg_42_0)
		if arg_41_0.paintingState and arg_41_0.paintingState.id ~= arg_41_0.skinId then
			arg_41_0:ClearSpinePainting()
		end

		arg_41_0:InitSpecialTouch(var_41_2, arg_41_0.spTF)
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

function var_0_0.ClearSpinePainting(arg_43_0)
	if arg_43_0.spinePainting and arg_43_0.spinePainting._tf then
		local var_43_0 = arg_43_0.spinePainting._tf:Find("shop_hx")

		arg_43_0.spinePainting:Dispose()

		arg_43_0.spinePainting = nil

		if arg_43_0.dragEvent then
			ClearEventTrigger(arg_43_0.dragEvent)
		end
	end
end

function var_0_0.InitSpecialTouch(arg_44_0, arg_44_1, arg_44_2)
	local var_44_0 = arg_44_1:getPainting()
	local var_44_1 = findTF(arg_44_2:GetChild(0), "hitArea")

	if not var_44_1 then
		return
	end

	eachChild(var_44_1, function(arg_45_0)
		if arg_44_0:getDragTouchAble(arg_45_0.name, var_44_0, false) then
			arg_44_0.dragEvent = GetOrAddComponent(arg_45_0, typeof(EventTriggerListener))

			arg_44_0.dragEvent:AddPointDownFunc(function(arg_46_0, arg_46_1)
				arg_44_0.dragActive = true
				arg_44_0.dragStart = arg_46_1.position
			end)
			arg_44_0.dragEvent:AddPointUpFunc(function(arg_47_0, arg_47_1)
				if arg_44_0.dragActive then
					arg_44_0.dragActive = false
					arg_44_0.dragOffset = Vector2(arg_44_0.dragStart.x - arg_47_1.position.x, arg_44_0.dragStart.y - arg_47_1.position.y)

					if math.abs(arg_44_0.dragOffset.x) < 200 or math.abs(arg_44_0.dragOffset.y) < 200 then
						arg_44_0.dragUp = arg_47_1.position

						if arg_44_0.spinePainting:isInAction() then
							return
						end

						local var_47_0

						if arg_44_0:getDragTouchAble(arg_45_0.name, var_44_0, true) then
							local var_47_1 = arg_44_0.spinePainting:readyDragAction(arg_45_0.name)
						end
					end
				end
			end)
			arg_44_0.dragEvent:AddDragFunc(function(arg_48_0, arg_48_1)
				if arg_44_0.dragActive then
					arg_44_0.dragOffset = Vector2(arg_44_0.dragStart.x - arg_48_1.position.x, arg_44_0.dragStart.y - arg_48_1.position.y)

					if math.abs(arg_44_0.dragOffset.x) > 200 or math.abs(arg_44_0.dragOffset.y) > 200 then
						arg_44_0.dragActive = false

						arg_44_0.spinePainting:readyDragAction(arg_45_0.name)
					end
				end
			end)
		else
			onButton(arg_44_0, arg_45_0, function()
				if arg_44_0.spinePainting:isInAction() then
					return
				end

				local var_49_0 = pg.AssistantInfo.getPaintingTouchEvents(arg_45_0.name)

				if arg_44_0:getDragTouchAble(arg_45_0.name, var_44_0, true) then
					arg_44_0.spinePainting:readyDragAction(arg_45_0.name)
				end
			end)
		end
	end)
end

function var_0_0.getDragTouchAble(arg_50_0, arg_50_1, arg_50_2, arg_50_3)
	local var_50_0 = SpinePaintingConst.ship_drag_datas[arg_50_2]

	if not var_50_0 then
		return false
	end

	if var_50_0.drag_data and var_50_0.click_trigger ~= arg_50_3 then
		return false
	end

	if var_50_0.hit_area then
		return table.contains(var_50_0.hit_area, arg_50_1)
	end

	return false
end

function var_0_0.AdjustPainting(arg_51_0, arg_51_1)
	local var_51_0 = arg_51_0.paintingTF
	local var_51_1 = pg.ship_skin_newmainui_shift[arg_51_0.skinId]

	if var_51_1 then
		local var_51_2 = var_51_1.skin_shop_shift

		if arg_51_1 then
			var_51_0.anchoredPosition = Vector2(var_51_2[1] - 440, var_51_2[2] + arg_51_0.defaultPaintingPosition.y)
		else
			var_51_0.anchoredPosition = Vector2(var_51_2[1] + arg_51_0.defaultPaintingPosition.x, var_51_2[2] + arg_51_0.defaultPaintingPosition.y)
		end

		local var_51_3 = var_51_2[4]

		var_51_0.localScale = Vector3(var_51_3, var_51_3, 1)
	else
		var_51_0.anchoredPosition = Vector2(arg_51_0.defaultPaintingPosition.x, arg_51_0.defaultPaintingPosition.y)
		var_51_0.localScale = arg_51_0.defaultPaintingScale
	end
end

function var_0_0.ReturnChar(arg_52_0)
	if not IsNil(arg_52_0.spineChar) then
		arg_52_0.spineChar.gameObject:GetComponent("SpineAnimUI"):SetActionCallBack(nil)

		arg_52_0.spineChar = nil
		arg_52_0.prefabName = nil
	end

	if arg_52_0.requestChar then
		arg_52_0._loader:CancelRequest(arg_52_0.requestChar)

		arg_52_0.requestChar = nil
	end
end

function var_0_0.FlushTag(arg_53_0)
	local var_53_0 = arg_53_0.skinId
	local var_53_1 = pg.ship_skin_template[var_53_0]
	local var_53_2 = Clone(var_53_1.tag)
	local var_53_3 = false

	for iter_53_0 = #var_53_2, 1, -1 do
		local var_53_4 = var_53_2[iter_53_0]

		if var_53_4 == 1 or var_53_4 == 6 or var_53_4 == 7 or var_53_4 == 9 then
			local var_53_5 = true

			table.remove(var_53_2, iter_53_0)
		end
	end

	local var_53_6 = checkABExist("painting/" .. arg_53_0.shipSkin:getConfig("painting") .. "_n")

	arg_53_0.tagList:make(function(arg_54_0, arg_54_1, arg_54_2)
		if arg_54_0 == UIItemList.EventUpdate then
			local var_54_0 = var_53_2[arg_54_1 + 1]

			LoadSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_53_2[arg_54_1 + 1]), function(arg_55_0)
				if arg_53_0.exited then
					return
				end

				arg_54_2:GetComponent(typeof(Image)).sprite = arg_55_0
			end)
		end
	end)
	arg_53_0.tagList:align(#var_53_2)
end

function var_0_0.ClearPainting(arg_56_0)
	local var_56_0 = arg_56_0.paintingState

	if not var_56_0 then
		return
	end

	if var_56_0.state == var_0_1 then
		arg_56_0:ClearMeshPainting()
	elseif var_56_0.state == var_0_2 then
		arg_56_0:ClearL2dPainting()
	elseif var_56_0.state == var_0_3 then
		arg_56_0:ClearSpinePainting()
	end

	arg_56_0.paintingState = nil
end

function var_0_0.IsShowSelectShipView(arg_57_0)
	return arg_57_0.selectShipPage and arg_57_0.selectShipPage:GetLoaded() and arg_57_0.selectShipPage:isShowing()
end

function var_0_0.CloseSelectShipView(arg_58_0)
	arg_58_0.selectShipPage:Hide()
end

function var_0_0.willExit(arg_59_0)
	pg.DynamicBgMgr.GetInstance():ClearBg(arg_59_0:getUIName())

	if arg_59_0.live2dChar then
		arg_59_0.live2dChar:Dispose()

		arg_59_0.live2dChar = nil
	end

	for iter_59_0, iter_59_1 in pairs(arg_59_0.downloads) do
		iter_59_1:Dispose()
	end

	arg_59_0.downloads = {}

	arg_59_0:ClearPainting()
	arg_59_0:ReturnChar()
	arg_59_0.selectShipPage:Destroy()

	arg_59_0.selectShipPage = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(arg_59_0._tf)
end

function var_0_0.onBackPressed(arg_60_0)
	if arg_60_0:IsShowSelectShipView() then
		arg_60_0:CloseSelectShipView()

		return
	end

	var_0_0.super.onBackPressed(arg_60_0)
end

return var_0_0
