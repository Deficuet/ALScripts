local var_0_0 = class("NewSkinLayer", import("..base.BaseUI"))

var_0_0.PAINT_DURATION = 0.35
var_0_0.STAR_DURATION = 0.5

local var_0_1 = 19

function var_0_0.getUIName(arg_1_0)
	return "NewSkinUI"
end

function var_0_0.getResource(arg_2_0)
	local var_2_0 = arg_2_0.contextData.skinId
	local var_2_1 = {
		ShipSkin.GetBgPrint(var_2_0)
	}

	return table.insertto(var_2_1, var_0_0.super.getResource(arg_2_0))
end

function var_0_0.preload(arg_3_0, arg_3_1)
	local var_3_0 = ShipSkin.GetBgPrint(arg_3_0.contextData.skinId)

	LoadSpriteAsync(var_3_0, "", arg_3_1)
end

function var_0_0.init(arg_4_0)
	arg_4_0._shake = arg_4_0._tf:Find("shake_panel")
	arg_4_0._shade = arg_4_0._tf:Find("shade")
	arg_4_0._bg = arg_4_0._shake:Find("bg")
	arg_4_0._staticBg = arg_4_0._bg:Find("static_bg")
	arg_4_0._paintingTF = arg_4_0._shake:Find("paint")
	arg_4_0._dialogue = arg_4_0._shake:Find("dialogue")
	arg_4_0._skinName = arg_4_0._dialogue:Find("name"):GetComponent(typeof(Text))
	arg_4_0._left = arg_4_0._shake:Find("left_panel")
	arg_4_0._viewBtn = arg_4_0._left:Find("view_btn")
	arg_4_0._shareBtn = arg_4_0._left:Find("share_btn")
	arg_4_0.clickTF = arg_4_0._shake:Find("click")
	arg_4_0.newTF = arg_4_0._shake:Find("New")
	arg_4_0.timelimit = arg_4_0._shake:Find("timelimit")

	setActive(arg_4_0.newTF, false)

	arg_4_0.changeSkinBtn = arg_4_0._shake:Find("set_skin_btn")
	arg_4_0.selectPanel = arg_4_0._tf:Find("select_ship_panel")
	arg_4_0.isTimeLimit = arg_4_0.contextData.timeLimit

	setActive(arg_4_0.timelimit, arg_4_0.isTimeLimit)
	pg.UIMgr.GetInstance():OverlayPanel(arg_4_0._tf)

	arg_4_0.isLoadBg = false
	arg_4_0.selectShipPage = ChangeShipSkinPage.New(arg_4_0._parentTf, arg_4_0.event)
	arg_4_0.selectShipPage.isNew = true

	function arg_4_0.selectShipPage.hideCallback()
		arg_4_0:closeView()
	end
end

function var_0_0.voice(arg_6_0, arg_6_1)
	if not arg_6_1 then
		return
	end

	arg_6_0:stopVoice()

	arg_6_0._currentVoice = arg_6_1

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(arg_6_1)
end

function var_0_0.stopVoice(arg_7_0)
	if arg_7_0._currentVoice then
		pg.CriMgr.GetInstance():UnloadSoundEffect_V3(arg_7_0._currentVoice)
	end

	arg_7_0._currentVoice = nil
end

function var_0_0.setSkin(arg_8_0, arg_8_1)
	arg_8_0.cg = GetOrAddComponent(arg_8_0._tf, typeof(CanvasGroup))
	arg_8_0.cg.alpha = 0

	setActive(arg_8_0._shade, true)

	arg_8_0._shade:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 1)

	local var_8_0 = "star_level_unlock_anim_" .. arg_8_1

	if checkABExist("ui/skinunlockanim/" .. var_8_0) then
		arg_8_0:playOpening(function()
			arg_8_0:setSkinPri(arg_8_1)
		end, var_8_0)
	else
		arg_8_0:setSkinPri(arg_8_1)
	end
end

function var_0_0.setSkinPri(arg_10_0, arg_10_1)
	arg_10_0._loader:GetPrefab("ui/getrole", "", false, function(arg_11_0)
		arg_11_0.layer = LayerMask.NameToLayer("UI")
		arg_11_0.transform.localPosition = Vector3(0, 0, -10)

		setParent(arg_11_0, arg_10_0._tf, false)
		setActive(arg_11_0, false)
		onNextTick(function()
			setActive(arg_11_0, true)
		end)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_DOCKYARD_CHARGET)
	end)

	arg_10_0.cg.alpha = 1
	arg_10_0._shade:GetComponent(typeof(Image)).color = Color.New(0, 0, 0, 0)
	arg_10_0._skinConfig = pg.ship_skin_template[arg_10_1]

	local var_10_0 = pg.ship_skin_template[arg_10_1].ship_group
	local var_10_1 = pg.ship_data_statistics[arg_10_0._skinConfig.ship_group * 10 + 1]
	local var_10_2

	if arg_10_0._skinConfig.bg_sp and arg_10_0._skinConfig.bg_sp ~= "" then
		var_10_2 = arg_10_0._skinConfig.bg_sp
	else
		var_10_2 = arg_10_0._skinConfig.bg and #arg_10_0._skinConfig.bg > 0 and arg_10_0._skinConfig.bg or arg_10_0._skinConfig.rarity_bg and #arg_10_0._skinConfig.rarity_bg > 0 and arg_10_0._skinConfig.rarity_bg
	end

	if var_10_2 then
		pg.DynamicBgMgr.GetInstance():LoadBg(arg_10_0, var_10_2, arg_10_0._bg, arg_10_0._staticBg, function(arg_13_0)
			arg_10_0.isLoadBg = true
		end, function(arg_14_0)
			arg_10_0.isLoadBg = true
		end)
	else
		local var_10_3 = "newshipbg/bg_" .. shipRarity2bgPrint(var_10_1.rarity, ShipGroup.IsBluePrintGroup(var_10_0), ShipGroup.IsMetaGroup(var_10_0))

		LoadSpriteAsync(var_10_3, "", function(arg_15_0)
			setImageSprite(arg_10_0._staticBg, arg_15_0, true)

			arg_10_0.isLoadBg = true
		end)
	end

	arg_10_0._loader:GetPaintingPrefab({
		arg_10_0._paintingTF,
		arg_10_0._skinConfig.painting,
		"huode"
	}, true, nil)

	arg_10_0._skinName.text = i18n("ship_newSkin_name", arg_10_0._skinConfig.name)

	local var_10_4
	local var_10_5 = ""
	local var_10_6
	local var_10_7 = ShipWordHelper.RawGetWord(arg_10_1, ShipWordHelper.WORD_TYPE_UNLOCK)

	if var_10_7 == "" then
		local var_10_8

		var_10_8, var_10_6, var_10_7 = ShipWordHelper.GetWordAndCV(arg_10_1, ShipWordHelper.WORD_TYPE_DROP)
	else
		local var_10_9

		var_10_9, var_10_6, var_10_7 = ShipWordHelper.GetWordAndCV(arg_10_1, ShipWordHelper.WORD_TYPE_UNLOCK)
	end

	setWidgetText(arg_10_0._dialogue, SwitchSpecialChar(var_10_7, true), "desc/Text")

	arg_10_0._dialogue.transform.localScale = Vector3(0, 1, 1)

	SetActive(arg_10_0._dialogue, false)
	SetActive(arg_10_0._dialogue, true)
	LeanTween.scale(arg_10_0._dialogue, Vector3(1, 1, 1), 0.1):setOnComplete(System.Action(function()
		setActive(arg_10_0._shade, false)
		setActive(arg_10_0.clickTF, true)
		arg_10_0:voice(var_10_6)
	end))
end

function var_0_0.showExitTip(arg_17_0)
	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("give_up_cloth_change"),
		onYes = function()
			arg_17_0:emit(var_0_0.ON_CLOSE)
		end
	})
end

function var_0_0.didEnter(arg_19_0)
	local var_19_0 = ShipWordHelper.GetDefaultSkin(arg_19_0.contextData.skinId)

	arg_19_0.shipName = pg.ship_skin_template[var_19_0].name

	onButton(arg_19_0, arg_19_0._viewBtn, function()
		arg_19_0.isInView = true

		arg_19_0:paintView()
		setActive(arg_19_0.clickTF, false)
	end, SFX_PANEL)
	onButton(arg_19_0, arg_19_0._shareBtn, function()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeNewSkin)
	end, SFX_PANEL)
	onButton(arg_19_0, arg_19_0.clickTF, function()
		if arg_19_0.isInView or not arg_19_0.isLoadBg then
			return
		end

		arg_19_0:showExitTip()
	end, SFX_CANCEL)

	arg_19_0.sameShipVOs = arg_19_0:GetShips(arg_19_0.contextData.skinId)

	arg_19_0:onSwitch(arg_19_0.changeSkinBtn, #arg_19_0.sameShipVOs > 0)
	arg_19_0:DoNpcSkinTip(arg_19_0.contextData.skinId)
end

function var_0_0.DoNpcSkinTip(arg_23_0, arg_23_1)
	local var_23_0, var_23_1 = ShipSkin.New({
		id = arg_23_1
	}):AvailableForNpc()

	if var_23_0 then
		local var_23_2 = getProxy(ActivityProxy):RawGetActivityById(var_23_1.activityNpc)

		if not var_23_2 or var_23_2:isEnd() then
			return
		end

		local var_23_3 = var_23_2:GetLeftDay()

		MainNpcFlagShipExpirationReminder.New():ShowMsgBox(var_23_2.id, var_23_3, function()
			return
		end)
	end
end

function var_0_0.GetShips(arg_25_0, arg_25_1)
	local var_25_0 = getProxy(BayProxy):CanUseShareSkinPhantoms(arg_25_1)

	table.sort(var_25_0, CompareFuncs({
		function(arg_26_0)
			return arg_26_0:getSkinId() == arg_25_1 and 1 or 0
		end,
		function(arg_27_0)
			return -arg_27_0.level
		end,
		function(arg_28_0)
			return -arg_28_0:getStar()
		end,
		function(arg_29_0)
			return arg_29_0.inFleet and 0 or 1
		end,
		function(arg_30_0)
			return arg_30_0.createTime
		end
	}))

	return var_25_0
end

function var_0_0.onBackPressed(arg_31_0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if arg_31_0.isInView then
		arg_31_0:hidePaintView(true)

		return
	end

	if arg_31_0.selectShipPage:isShowing() then
		arg_31_0.selectShipPage:Hide()

		return
	end

	if isActive(arg_31_0.clickTF) then
		triggerButton(arg_31_0.clickTF)
	end
end

function var_0_0.onSwitch(arg_32_0, arg_32_1, arg_32_2)
	onButton(arg_32_0, arg_32_1, function()
		if arg_32_2 then
			arg_32_0:openSelectPanel()
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("err_cloth_change_noship", arg_32_0.shipName))
		end
	end)
end

function var_0_0.paintView(arg_34_0)
	local var_34_0 = {}
	local var_34_1 = arg_34_0._shake.childCount
	local var_34_2 = 0

	while var_34_2 < var_34_1 do
		local var_34_3 = arg_34_0._shake:GetChild(var_34_2)

		if var_34_3.gameObject.activeSelf and var_34_3 ~= arg_34_0._paintingTF and var_34_3 ~= arg_34_0._bg then
			var_34_0[#var_34_0 + 1] = var_34_3

			setActive(var_34_3, false)
		end

		var_34_2 = var_34_2 + 1
	end

	openPortrait()

	local var_34_4 = arg_34_0._paintingTF
	local var_34_5 = var_34_4.anchoredPosition.x
	local var_34_6 = var_34_4.anchoredPosition.y
	local var_34_7 = var_34_4.rect.width
	local var_34_8 = var_34_4.rect.height
	local var_34_9 = arg_34_0._tf.rect.width / UnityEngine.Screen.width
	local var_34_10 = arg_34_0._tf.rect.height / UnityEngine.Screen.height
	local var_34_11 = var_34_7 / 2
	local var_34_12 = var_34_8 / 2
	local var_34_13
	local var_34_14

	if not LeanTween.isTweening(go(var_34_4)) then
		LeanTween.moveX(rtf(var_34_4), 150, 0.5):setEase(LeanTweenType.easeInOutSine)
	end

	local var_34_15 = GetOrAddComponent(arg_34_0._bg, "MultiTouchZoom")

	var_34_15:SetZoomTarget(arg_34_0._paintingTF)

	local var_34_16 = GetOrAddComponent(arg_34_0._bg, "EventTriggerListener")
	local var_34_17 = true

	var_34_15.enabled = true
	var_34_16.enabled = true

	local var_34_18 = false

	var_34_16:AddPointDownFunc(function(arg_35_0)
		if Input.touchCount == 1 or IsUnityEditor then
			var_34_18 = true
			var_34_17 = true
		elseif Input.touchCount >= 2 then
			var_34_17 = false
			var_34_18 = false
		end
	end)
	var_34_16:AddPointUpFunc(function(arg_36_0)
		if Input.touchCount <= 2 then
			var_34_17 = true
		end
	end)
	var_34_16:AddBeginDragFunc(function(arg_37_0, arg_37_1)
		var_34_18 = false
		var_34_13 = arg_37_1.position.x * var_34_9 - var_34_11 - tf(arg_34_0._paintingTF).localPosition.x
		var_34_14 = arg_37_1.position.y * var_34_10 - var_34_12 - tf(arg_34_0._paintingTF).localPosition.y
	end)
	var_34_16:AddDragFunc(function(arg_38_0, arg_38_1)
		if var_34_17 then
			local var_38_0 = tf(arg_34_0._paintingTF).localPosition

			tf(arg_34_0._paintingTF).localPosition = Vector3(arg_38_1.position.x * var_34_9 - var_34_11 - var_34_13, arg_38_1.position.y * var_34_10 - var_34_12 - var_34_14, -22)
		end
	end)
	onButton(arg_34_0, arg_34_0._bg, function()
		arg_34_0:hidePaintView()
	end, SFX_CANCEL)

	function var_0_0.hidePaintView(arg_40_0, arg_40_1)
		if not arg_40_1 and not var_34_18 then
			return
		end

		var_34_16.enabled = false
		var_34_15.enabled = false

		RemoveComponent(arg_40_0._bg, "Button")

		for iter_40_0, iter_40_1 in ipairs(var_34_0) do
			setActive(iter_40_1, true)
		end

		closePortrait()
		LeanTween.cancel(go(arg_40_0._paintingTF))

		arg_40_0._paintingTF.localScale = Vector3(1, 1, 1)

		setAnchoredPosition(arg_40_0._paintingTF, {
			x = var_34_5,
			y = var_34_6
		})

		arg_40_0.isInView = false

		setActive(arg_40_0.clickTF, true)
	end
end

function var_0_0.openSelectPanel(arg_41_0)
	arg_41_0.selectShipPage:ExecuteAction("Show", ShipSkin.New({
		id = arg_41_0.contextData.skinId
	}))
end

function var_0_0.updateShipCards(arg_42_0)
	for iter_42_0, iter_42_1 in pairs(arg_42_0.shipCards or {}) do
		local var_42_0 = arg_42_0.sameShipVOs[iter_42_0]

		if var_42_0 then
			iter_42_1:update(var_42_0, arg_42_0.contextData.skinId)
		end
	end
end

function var_0_0.playOpening(arg_43_0, arg_43_1, arg_43_2)
	pg.CpkPlayMgr.GetInstance():PlayCpkMovie(function()
		return
	end, function()
		if arg_43_1 then
			arg_43_1()
		end
	end, "ui/skinunlockanim", arg_43_2, false, false)
end

function var_0_0.willExit(arg_46_0)
	pg.CpkPlayMgr.GetInstance():DisposeCpkMovie()

	local var_46_0 = arg_46_0._skinConfig.ship_group * 10 + 1
	local var_46_1 = pg.ship_data_statistics[var_46_0]

	pg.TipsMgr.GetInstance():ShowTips(i18n("ship_newSkinLayer_get", var_46_1.name, arg_46_0._skinConfig.name), COLOR_GREEN)
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_46_0._tf)
	arg_46_0:stopVoice()

	if arg_46_0.loadedCVBankName then
		pg.CriMgr.UnloadCVBank(arg_46_0.loadedCVBankName)

		arg_46_0.loadedCVBankName = nil
	end

	arg_46_0.selectShipPage:Destroy()
	cameraPaintViewAdjust(false)
end

return var_0_0
