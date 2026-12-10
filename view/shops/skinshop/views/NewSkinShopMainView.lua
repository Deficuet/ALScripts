local var_0_0 = class("NewSkinShopMainView", import("view.base.BaseEventLogic"))

var_0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW = "NewSkinShopMainView:EVT_SHOW_OR_HIDE_PURCHASE_VIEW"
var_0_0.EVT_ON_PURCHASE = "NewSkinShopMainView:EVT_ON_PURCHASE"

local var_0_1 = 1
local var_0_2 = 2
local var_0_3 = 3
local var_0_4 = 1
local var_0_5 = 2
local var_0_6 = 3
local var_0_7 = 4
local var_0_8 = 5
local var_0_9 = 6
local var_0_10 = 7
local var_0_11 = 8

local function var_0_12(arg_1_0)
	if not var_0_0.obtainBtnSpriteNames then
		var_0_0.obtainBtnSpriteNames = {
			[var_0_4] = "yigoumai_butten",
			[var_0_5] = "goumai_butten",
			[var_0_6] = "qianwanghuoqu_butten",
			[var_0_7] = "item_buy",
			[var_0_8] = "furniture_shop",
			[var_0_9] = "tiyan_btn",
			[var_0_10] = "item_buy",
			[var_0_11] = "buy_with_gift"
		}
	end

	return var_0_0.obtainBtnSpriteNames[arg_1_0]
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	pg.DelegateInfo.New(arg_3_0)
	var_0_0.super.Ctor(arg_3_0, arg_3_2)

	arg_3_0.contextData = arg_3_3
	arg_3_0._go = arg_3_1.gameObject
	arg_3_0._tf = arg_3_1
	arg_3_0.overlay = arg_3_0._tf:Find("overlay")
	arg_3_0.titleTr = arg_3_0._tf:Find("overlay/title")
	arg_3_0.skinNameTxt = arg_3_0._tf:Find("overlay/title/skin_name"):GetComponent(typeof(Text))
	arg_3_0.shipNameTxt = arg_3_0._tf:Find("overlay/title/name"):GetComponent(typeof(Text))
	arg_3_0.timeLimitTr = arg_3_0._tf:Find("overlay/title/limit_time")
	arg_3_0.timeLimitTxt = arg_3_0.timeLimitTr:Find("Text"):GetComponent(typeof(Text))
	arg_3_0.changeSkinUI = arg_3_0._tf:Find("overlay/left/change_skin")
	arg_3_0.changeSkinToggle = ChangeSkinToggle.New(findTF(arg_3_0.changeSkinUI, "toggle_ui"))
	arg_3_0.rightTr = arg_3_0._tf:Find("overlay/right")
	arg_3_0.uiTagList = UIItemList.New(arg_3_0._tf:Find("overlay/right/container/tags_container/tags"), arg_3_0._tf:Find("overlay/right/container/tags_container/tags/tpl"))
	arg_3_0.charContainer = arg_3_0._tf:Find("overlay/right/container/char_container")
	arg_3_0.charTf = arg_3_0._tf:Find("overlay/right/container/char_container/char")
	arg_3_0.furnitureContainer = arg_3_0._tf:Find("overlay/right/fur")
	arg_3_0.charBg = arg_3_0._tf:Find("overlay/right/container/char_container/bg/char")
	arg_3_0.furnitureBg = arg_3_0._tf:Find("overlay/right/container/char_container/bg/furn")
	arg_3_0.switchPreviewBtn = arg_3_0._tf:Find("overlay/right/switch")
	arg_3_0.obtainBtn = arg_3_0._tf:Find("overlay/right/price/btn")
	arg_3_0.obtainBtnImg = arg_3_0.obtainBtn:GetComponent(typeof(Image))
	arg_3_0.giftTag = arg_3_0.obtainBtn:Find("tag")
	arg_3_0.giftItem = arg_3_0.obtainBtn:Find("item")
	arg_3_0.giftText = arg_3_0._tf:Find("overlay/right/price/btn/Text"):GetComponent(typeof(Text))
	arg_3_0.consumeTr = arg_3_0._tf:Find("overlay/right/price/consume")
	arg_3_0.consumeRealPriceTxt = arg_3_0.consumeTr:Find("Text"):GetComponent(typeof(Text))
	arg_3_0.consumePriceTxt = arg_3_0.consumeTr:Find("originalprice/Text"):GetComponent(typeof(Text))
	arg_3_0.experienceTr = arg_3_0._tf:Find("overlay/right/price/timelimt")
	arg_3_0.experienceTxt = arg_3_0.experienceTr:Find("consume/Text"):GetComponent(typeof(Text))

	setText(arg_3_0.consumeTr:Find("originalprice/label"), i18n("skin_original_price"))

	arg_3_0.dynamicToggle = arg_3_0._tf:Find("overlay/right/toggles/l2d_preview")
	arg_3_0.showBgToggle = arg_3_0._tf:Find("overlay/right/toggles/hideObjToggle")
	arg_3_0.dynamicResToggle = arg_3_0._tf:Find("overlay/right/toggles/l2d_res_state")
	arg_3_0.dynamicResDownaload = arg_3_0._tf:Find("overlay/right/toggles/l2d_res_state/downloaded")
	arg_3_0.dynamicResUnDownaload = arg_3_0._tf:Find("overlay/right/toggles/l2d_res_state/undownload")
	arg_3_0.paintingTF = arg_3_0._tf:Find("painting/paint")
	arg_3_0.defaultPaintingPosition = arg_3_0.paintingTF.anchoredPosition
	arg_3_0.defaultPaintingScale = arg_3_0.paintingTF.localScale
	arg_3_0.live2dContainer = arg_3_0._tf:Find("painting/paint/live2d")
	arg_3_0.spTF = arg_3_0._tf:Find("painting/paint/spinePainting")
	arg_3_0.spBg = arg_3_0._tf:Find("painting/paintBg/spinePainting")
	arg_3_0.bgsGo = arg_3_0._tf:Find("bgs").gameObject
	arg_3_0.diffBg = arg_3_0._tf:Find("bgs/diffBg/bg")
	arg_3_0.defaultBg = arg_3_0._tf:Find("bgs/default")
	arg_3_0.downloads = {}
	arg_3_0.obtainBtnSprites = {}
	arg_3_0.isToggleDynamic = false
	arg_3_0.isToggleShowBg = true
	arg_3_0.isPreviewFurniture = false
	arg_3_0.interactionPreview = BackYardInteractionPreview.New(arg_3_0.furnitureContainer, Vector3(0, 0, 0))
	arg_3_0.voucherMsgBox = SkinVoucherMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	arg_3_0.purchaseView = NewSkinShopPurchaseView.New(arg_3_0._tf, arg_3_2)

	arg_3_0:RegisterEvent()
end

function var_0_0.RegisterEvent(arg_4_0)
	arg_4_0:bind(var_0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW, function(arg_5_0, arg_5_1)
		arg_4_0:AdjustPainting(arg_5_1)
		setActive(arg_4_0.overlay, not arg_5_1)

		if arg_4_0.live2dChar then
			arg_4_0.live2dChar:setPurchaseOffset(arg_5_1)
		end

		if arg_4_0.spineChar then
			if arg_5_1 then
				local var_5_0 = pg.ship_skin_template[arg_4_0.skinId].purchase_offset

				if var_5_0 and #var_5_0 >= 3 then
					arg_4_0.spineChar:SetLocalPosition(Vector3(var_5_0[1], var_5_0[2], var_5_0[3]))
				end

				if var_5_0 and #var_5_0 >= 4 then
					arg_4_0.spineChar:SetLocalScale(Vector3(var_5_0[4], var_5_0[4], var_5_0[4]))
				end
			else
				arg_4_0.spineChar:SetLocalPosition(Vector3(0, 0, 0))
				arg_4_0.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
			end
		end
	end)
	arg_4_0:bind(var_0_0.EVT_ON_PURCHASE, function(arg_6_0, arg_6_1)
		local var_6_0 = arg_4_0:GetObtainBtnState(arg_6_1)

		arg_4_0:OnClickBtn(var_6_0, arg_6_1)
	end)
	onButton(arg_4_0, arg_4_0.changeSkinUI, function()
		if ShipSkin.IsChangeSkin(arg_4_0.skinId) then
			arg_4_0.changeSkinId = ShipSkin.GetChangeSkinNextId(arg_4_0.skinId)

			arg_4_0:Flush(arg_4_0.commodity)
		end
	end, SFX_PANEL)
end

function var_0_0.Flush(arg_8_0, arg_8_1)
	if not arg_8_1 then
		arg_8_0:FlushStyle(true)

		return
	end

	arg_8_0:FlushStyle(false)

	local var_8_0 = arg_8_0.commodity and arg_8_0.commodity.id == arg_8_1.id

	arg_8_0.skinId = arg_8_1:getSkinId()

	local var_8_1 = ShipSkin.IsChangeSkin(arg_8_0.skinId)

	arg_8_0:FlushChangeSkin(arg_8_1)

	if not var_8_0 then
		arg_8_0:FlushName(arg_8_1)
		arg_8_0:FlushPreviewBtn(arg_8_1)
		arg_8_0:FlushTimeline(arg_8_1)
		arg_8_0:FlushTag(arg_8_1)
		arg_8_0:SwitchPreview(arg_8_1, arg_8_0.isPreviewFurniture, false)
		arg_8_0:FlushPaintingToggle(arg_8_1)
		arg_8_0:FlushBG(arg_8_1)
		arg_8_0:FlushPainting(arg_8_1)
	elseif var_8_1 then
		arg_8_0:FlushBG(arg_8_1)
		arg_8_0:FlushPainting(arg_8_1)
		arg_8_0:FlushTag(arg_8_1)
		arg_8_0:SwitchPreview(arg_8_1, arg_8_0.isPreviewFurniture, false)
	else
		arg_8_0:FlushBG(arg_8_1)
		arg_8_0:FlushPainting(arg_8_1)
	end

	arg_8_0:FlushPrice(arg_8_1)
	arg_8_0:FlushObtainBtn(arg_8_1)

	arg_8_0.commodity = arg_8_1
end

function var_0_0.FlushChangeSkin(arg_9_0, arg_9_1)
	local var_9_0 = arg_9_0.skinId
	local var_9_1 = ShipSkin.IsChangeSkin(var_9_0)

	setActive(arg_9_0.changeSkinUI, var_9_1 and true or false)

	if var_9_1 then
		local var_9_2 = ShipSkin.GetChangeSkinGroupId(var_9_0)

		if not arg_9_0.changeSkinId then
			arg_9_0.changeSkinId = var_9_0
		elseif ShipSkin.GetChangeSkinGroupId(arg_9_0.changeSkinId) == var_9_2 then
			arg_9_0.skinId = arg_9_0.changeSkinId
		else
			arg_9_0.changeSkinId = arg_9_0.skinId
		end

		arg_9_0.changeSkinToggle:setSkinData(arg_9_0.skinId)
		setActive(arg_9_0.changeSkinUI, not arg_9_0.changeSkinToggle:IsAsmrSkin())
	end
end

function var_0_0.FlushStyle(arg_10_0, arg_10_1)
	setActive(arg_10_0.paintingTF.parent, not arg_10_1)
	setActive(arg_10_0.defaultBg, arg_10_1)
	setActive(arg_10_0.diffBg.parent, not arg_10_1)
	setActive(arg_10_0.titleTr, not arg_10_1)
	setActive(arg_10_0.rightTr, not arg_10_1)
end

function var_0_0.getUIName(arg_11_0)
	return "NewSkinShopMainView"
end

function var_0_0.FlushBgWithAnim(arg_12_0, arg_12_1)
	local var_12_0 = arg_12_0._tf:GetComponent(typeof(CanvasGroup))

	var_12_0.blocksRaycasts = false

	parallelAsync({
		function(arg_13_0)
			arg_12_0:DoSwitchBgAnim(1, 0.3, 0.8, LeanTweenType.linear, arg_13_0)
		end,
		function(arg_14_0)
			arg_12_0:FlushBG(arg_12_1, arg_14_0)
		end
	}, function()
		arg_12_0:DoSwitchBgAnim(1, 1, 0.01, LeanTweenType.linear, function()
			var_12_0.blocksRaycasts = true
		end)
	end)
end

function var_0_0.DoSwitchBgAnim(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4, arg_17_5)
	arg_17_0:ClearSwitchBgAnim()

	local var_17_0 = GetOrAddComponent(arg_17_0.bgsGo, typeof(CanvasGroup))

	var_17_0.alpha = arg_17_1

	LeanTween.value(arg_17_0.bgsGo, arg_17_1, arg_17_2, arg_17_3):setOnUpdate(System.Action_float(function(arg_18_0)
		var_17_0.alpha = arg_18_0
	end)):setEase(arg_17_4):setOnComplete(System.Action(arg_17_5))
end

function var_0_0.ClearSwitchBgAnim(arg_19_0)
	if LeanTween.isTweening(arg_19_0.bgsGo) then
		LeanTween.cancel(arg_19_0.bgsGo)
	end

	GetOrAddComponent(arg_19_0.bgsGo, typeof(CanvasGroup)).alpha = 1
end

function var_0_0.FlushBG(arg_20_0, arg_20_1, arg_20_2)
	local var_20_0 = arg_20_0.skinId
	local var_20_1 = pg.ship_skin_template[var_20_0]
	local var_20_2

	if var_20_1.skin_type == ShipSkin.SKIN_TYPE_TB then
		var_20_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_20_0))
	else
		local var_20_3 = ShipGroup.getDefaultShipConfig(var_20_1.ship_group)

		var_20_2 = Ship.New({
			id = 999,
			configId = var_20_3.id,
			skin_id = var_20_0
		})
	end

	local var_20_4 = var_20_2:getShipBgPrint(true)
	local var_20_5 = pg.ship_skin_template[var_20_0].painting

	if (arg_20_0.isToggleShowBg or not checkABExist("painting/" .. var_20_5 .. "_n")) and var_20_1.bg_sp ~= "" then
		var_20_4 = var_20_1.bg_sp
	end

	local var_20_6 = var_20_4 ~= var_20_2:rarity2bgPrintForGet()

	if var_20_6 then
		pg.DynamicBgMgr.GetInstance():LoadBg(arg_20_0, var_20_4, arg_20_0.diffBg.parent, arg_20_0.diffBg, function(arg_21_0)
			if arg_20_2 then
				arg_20_2()
			end
		end, function(arg_22_0)
			if arg_20_2 then
				arg_20_2()
			end
		end)
	else
		pg.DynamicBgMgr.GetInstance():ClearBg(arg_20_0:getUIName())

		if arg_20_2 then
			arg_20_2()
		end
	end

	setActive(arg_20_0.diffBg, var_20_6)
	setActive(arg_20_0.defaultBg, not var_20_6)
end

function var_0_0.FlushName(arg_23_0, arg_23_1)
	local var_23_0 = arg_23_0.skinId
	local var_23_1 = pg.ship_skin_template[var_23_0]

	arg_23_0.skinNameTxt.text = SwitchSpecialChar(var_23_1.name, true)

	if var_23_1.skin_type == ShipSkin.SKIN_TYPE_TB then
		arg_23_0.shipNameTxt.text = NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(var_23_0))
	else
		local var_23_2 = ShipGroup.getDefaultShipConfig(var_23_1.ship_group)

		arg_23_0.shipNameTxt.text = var_23_2.name
	end
end

function var_0_0.FlushPaintingToggle(arg_24_0, arg_24_1)
	removeOnToggle(arg_24_0.dynamicToggle)
	removeOnToggle(arg_24_0.showBgToggle)

	local var_24_0 = ShipSkin.New({
		id = arg_24_0.skinId
	})
	local var_24_1 = checkABExist("painting/" .. var_24_0:getConfig("painting") .. "_n")

	if arg_24_0.isToggleShowBg and not var_24_1 then
		triggerToggle(arg_24_0.showBgToggle, false)

		arg_24_0.isToggleShowBg = false
	elseif var_24_1 then
		triggerToggle(arg_24_0.showBgToggle, true)

		arg_24_0.isToggleShowBg = true
	end

	local var_24_2 = var_24_0:IsSpine() or var_24_0:IsLive2d()

	if var_24_2 and PlayerPrefs.GetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0) == 1 then
		arg_24_0.isToggleDynamic = true
	end

	if arg_24_0.isToggleDynamic and not var_24_2 then
		triggerToggle(arg_24_0.dynamicToggle, false)

		arg_24_0.isToggleDynamic = false
	elseif arg_24_0.isToggleDynamic and not arg_24_0.dynamicToggle:GetComponent(typeof(Toggle)).isOn then
		if var_24_0:IsLive2d() and Live2dConst.GetLive2DArm32MatchAble() then
			arg_24_0.isToggleDynamic = false

			local var_24_3 = getProxy(PlayerProxy):getRawData().id

			PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_24_3, 0)
			PlayerPrefs.Save()
			triggerToggle(arg_24_0.dynamicToggle, false)
		else
			triggerToggle(arg_24_0.dynamicToggle, true)

			arg_24_0.isToggleDynamic = true
		end
	end

	if var_24_1 then
		onToggle(arg_24_0, arg_24_0.showBgToggle, function(arg_25_0)
			arg_24_0.isToggleShowBg = arg_25_0

			arg_24_0:FlushPainting(arg_24_1)
			arg_24_0:FlushBG(arg_24_1)
		end, SFX_PANEL)
	end

	if var_24_0:IsSpine() or var_24_0:IsLive2d() then
		onToggle(arg_24_0, arg_24_0.dynamicToggle, function(arg_26_0)
			if arg_26_0 and Live2dConst.GetLive2DArm32MatchAble() and var_24_0:IsLive2d() then
				Live2dConst.ShowLive2DArm32Tips()
				triggerToggle(arg_24_0.dynamicToggle, false)

				return
			end

			arg_24_0.isToggleDynamic = arg_26_0

			setActive(arg_24_0.dynamicResToggle, arg_26_0)
			setActive(arg_24_0.showBgToggle, not arg_26_0 and var_24_1)
			arg_24_0:FlushPainting(arg_24_1)
			arg_24_0:FlushDynamicPaintingResState(arg_24_1)
			arg_24_0:RecordFlag(arg_26_0)
		end, SFX_PANEL)
	end

	if arg_24_0.isToggleDynamic then
		arg_24_0:FlushDynamicPaintingResState(arg_24_1)
	end

	setActive(arg_24_0.dynamicToggle, var_24_2)
	setActive(arg_24_0.dynamicResToggle, arg_24_0.isToggleDynamic)
	setActive(arg_24_0.showBgToggle, not arg_24_0.isToggleDynamic and var_24_1)
end

function var_0_0.RecordFlag(arg_27_0, arg_27_1)
	local var_27_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_27_0, arg_27_1 and 1 or 0)
	PlayerPrefs.Save()
	arg_27_0:emit(NewSkinShopMediator.ON_RECORD_ANIM_PREVIEW_BTN, arg_27_1)
end

function var_0_0.ExistL2dRes(arg_28_0, arg_28_1)
	local var_28_0 = "live2d/" .. string.lower(arg_28_1)
	local var_28_1 = HXSet.autoHxShiftPath(var_28_0, nil, true)

	return checkABExist(var_28_1), var_28_1
end

function var_0_0.ExistSpineRes(arg_29_0, arg_29_1)
	local var_29_0 = "SpinePainting/" .. string.lower(arg_29_1)
	local var_29_1 = HXSet.autoHxShiftPath(var_29_0, nil, true)

	return checkABExist(var_29_1), var_29_1
end

function var_0_0.FlushDynamicPaintingResState(arg_30_0, arg_30_1)
	if not arg_30_0.isToggleDynamic then
		return
	end

	local var_30_0 = arg_30_0:GetPaintingState(arg_30_1)
	local var_30_1 = false
	local var_30_2 = ""
	local var_30_3 = pg.ship_skin_template[arg_30_0.skinId].painting

	if var_0_2 == var_30_0 then
		var_30_1, var_30_2 = arg_30_0:ExistL2dRes(var_30_3)
	elseif var_0_3 == var_30_0 then
		var_30_1, var_30_2 = arg_30_0:ExistSpineRes(var_30_3)
	end

	setActive(arg_30_0.dynamicResDownaload, var_30_1)
	setActive(arg_30_0.dynamicResUnDownaload, not var_30_1)
	removeOnButton(arg_30_0.dynamicResUnDownaload)

	if not var_30_1 and var_30_2 ~= "" then
		onButton(arg_30_0, arg_30_0.dynamicResUnDownaload, function()
			arg_30_0:DownloadDynamicPainting(var_30_2, arg_30_1)
		end, SFX_PANEL)
	end
end

function var_0_0.DownloadDynamicPainting(arg_32_0, arg_32_1, arg_32_2)
	local var_32_0 = arg_32_0.skinId

	if arg_32_0.downloads[var_32_0] then
		return
	end

	local var_32_1 = SkinShopDownloadRequest.New()

	arg_32_0.downloads[var_32_0] = var_32_1

	var_32_1:Start(arg_32_1, function(arg_33_0)
		if arg_33_0 and arg_32_0.paintingState and arg_32_0.paintingState.id == arg_32_2.id then
			arg_32_0:FlushPainting(arg_32_2)
			arg_32_0:FlushDynamicPaintingResState(arg_32_2)
		end

		var_32_1:Dispose()

		arg_32_0.downloads[var_32_0] = nil
	end)
end

function var_0_0.GetPaintingState(arg_34_0, arg_34_1)
	local var_34_0 = ShipSkin.New({
		id = arg_34_0.skinId
	})

	if arg_34_0.isToggleDynamic and var_34_0:IsLive2d() then
		return var_0_2
	elseif arg_34_0.isToggleDynamic and var_34_0:IsSpine() then
		if var_34_0:getConfig("spine_use_live2d") == 1 then
			return var_0_2
		end

		return var_0_3
	else
		return var_0_1
	end
end

function var_0_0.FlushPainting(arg_35_0, arg_35_1)
	local var_35_0 = arg_35_0:GetPaintingState(arg_35_1)
	local var_35_1 = pg.ship_skin_template[arg_35_0.skinId].painting
	local var_35_2 = ShipSkin.GetChangeSkinData(arg_35_0.skinId) and true or false

	if var_35_0 == var_0_2 and not arg_35_0:ExistL2dRes(var_35_1) or var_35_0 == var_0_3 and not arg_35_0:ExistSpineRes(var_35_1) then
		var_35_0 = var_0_1
	end

	if arg_35_0.paintingState and arg_35_0.paintingState.state == var_35_0 and arg_35_0.paintingState.id == arg_35_1.id and arg_35_0.paintingState.showBg == arg_35_0.isToggleShowBg and arg_35_0.paintingState.purchaseFlag == arg_35_1.buyCount and not var_35_2 then
		return
	end

	arg_35_0:ClearPainting()

	if var_35_0 == var_0_1 then
		arg_35_0:LoadMeshPainting(arg_35_1, arg_35_0.isToggleShowBg)
	elseif var_35_0 == var_0_2 then
		arg_35_0:LoadL2dPainting(arg_35_1)
	elseif var_35_0 == var_0_3 then
		arg_35_0:LoadSpinePainting(arg_35_1)
	end

	arg_35_0.paintingState = {
		state = var_35_0,
		id = arg_35_1.id,
		showBg = arg_35_0.isToggleShowBg,
		purchaseFlag = arg_35_1.buyCount
	}

	arg_35_0:AdjustPainting(false)
end

function var_0_0.ClearPainting(arg_36_0)
	local var_36_0 = arg_36_0.paintingState

	if not var_36_0 then
		return
	end

	if var_36_0.state == var_0_1 then
		arg_36_0:ClearMeshPainting()
	elseif var_36_0.state == var_0_2 then
		arg_36_0:ClearL2dPainting()
	elseif var_36_0.state == var_0_3 then
		arg_36_0:ClearSpinePainting()
	end

	arg_36_0.paintingState = nil
end

function var_0_0.LoadMeshPainting(arg_37_0, arg_37_1, arg_37_2)
	local var_37_0 = findTF(arg_37_0.paintingTF, "fitter")
	local var_37_1 = GetOrAddComponent(var_37_0, "PaintingScaler")

	var_37_1.FrameName = "chuanwu"
	var_37_1.Tween = 1

	local var_37_2 = pg.ship_skin_template[arg_37_0.skinId].painting
	local var_37_3 = var_37_2

	if not arg_37_2 and checkABExist("painting/" .. var_37_2 .. "_n") then
		var_37_2 = var_37_2 .. "_n"
	end

	if not checkABExist("painting/" .. var_37_2) then
		return
	end

	pg.UIMgr.GetInstance():LoadingOn()
	assert(not arg_37_0.requestPaint)

	arg_37_0.requestPaint = arg_37_0:GetLoader():GetPainting(var_37_2, true, function(arg_38_0)
		pg.UIMgr.GetInstance():LoadingOff()
		setParent(arg_38_0, var_37_0, false)
		ShipExpressionHelper.SetExpression(var_37_0:GetChild(0), var_37_3)

		arg_37_0.paintingName = var_37_2

		if arg_37_0.paintingState and arg_37_0.paintingState.id ~= arg_37_1.id then
			arg_37_0:ClearMeshPainting()
		end

		local var_38_0 = arg_38_0.transform:Find("shop_hx")

		arg_37_0:CheckShowShopHx(var_38_0, arg_37_1)
	end)
end

function var_0_0.ClearMeshPainting(arg_39_0)
	local var_39_0 = arg_39_0.paintingTF:Find("fitter")

	if arg_39_0.paintingName and var_39_0.childCount > 0 then
		local var_39_1 = var_39_0:GetChild(0).gameObject.transform:Find("shop_hx")

		arg_39_0:RevertShopHx(var_39_1)
	end

	arg_39_0.paintingName = nil

	if arg_39_0.requestPaint then
		arg_39_0:GetLoader():Cancel(arg_39_0.requestPaint)

		arg_39_0.requestPaint = nil
	end
end

function var_0_0.LoadL2dPainting(arg_40_0, arg_40_1)
	local var_40_0 = arg_40_0.skinId
	local var_40_1 = pg.ship_skin_template[var_40_0].skin_type
	local var_40_2

	if var_40_1 == ShipSkin.SKIN_TYPE_TB then
		var_40_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_40_0))
	else
		local var_40_3 = pg.ship_skin_template[var_40_0].ship_group
		local var_40_4 = ShipGroup.getDefaultShipConfig(var_40_3)

		var_40_2 = Ship.New({
			noChangeSkin = true,
			configId = var_40_4.id,
			skin_id = var_40_0
		})
	end

	local var_40_5 = Live2DPainting.GenerateData({
		ship = var_40_2,
		position = Vector3(0, 0, -1),
		parent = arg_40_0.live2dContainer,
		offset = var_40_2:GetSkinConfig().shop_offset
	})

	var_40_5.shopPreView = true

	pg.UIMgr.GetInstance():LoadingOn()

	arg_40_0.live2dChar = Live2DPainting.New(var_40_5, function(arg_41_0)
		arg_41_0:IgonreReactPos(true)
		arg_40_0:CheckShowShopHxForL2d(arg_41_0, arg_40_1)

		if arg_40_0.paintingState and arg_40_0.paintingState.id ~= arg_40_1.id then
			arg_40_0:ClearL2dPainting()
		end

		arg_41_0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

function var_0_0.ClearL2dPainting(arg_42_0)
	if arg_42_0.live2dChar then
		arg_42_0:RevertShopHxForL2d(arg_42_0.live2dChar)
		arg_42_0.live2dChar:Dispose()

		arg_42_0.live2dChar = nil
	end
end

function var_0_0.LoadSpinePainting(arg_43_0, arg_43_1)
	local var_43_0 = arg_43_0.skinId
	local var_43_1 = pg.ship_skin_template[var_43_0].skin_type
	local var_43_2

	if var_43_1 == ShipSkin.SKIN_TYPE_TB then
		var_43_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_43_0))
	else
		local var_43_3 = pg.ship_skin_template[var_43_0].ship_group
		local var_43_4 = ShipGroup.getDefaultShipConfig(var_43_3)

		var_43_2 = Ship.New({
			noChangeSkin = true,
			configId = var_43_4.id,
			skin_id = var_43_0
		})
	end

	local var_43_5 = SpinePainting.GenerateData({
		ship = var_43_2,
		position = Vector3(0, 0, 0),
		parent = arg_43_0.spTF,
		effectParent = arg_43_0.spBg,
		offset = var_43_2:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	arg_43_0.spinePainting = SpinePainting.New(var_43_5, function(arg_44_0)
		if arg_43_0.paintingState and arg_43_0.paintingState.id ~= arg_43_1.id then
			arg_43_0:ClearSpinePainting()
		end

		local var_44_0 = arg_44_0._tf:Find("shop_hx")

		arg_43_0:CheckShowShopHx(var_44_0, arg_43_1)
		pg.UIMgr.GetInstance():LoadingOff()
		arg_44_0:SetShopHx()
	end)
end

function var_0_0.ClearSpinePainting(arg_45_0)
	if arg_45_0.spinePainting and arg_45_0.spinePainting._tf then
		local var_45_0 = arg_45_0.spinePainting._tf:Find("shop_hx")

		arg_45_0:RevertShopHx(arg_45_0.shopHx)
		arg_45_0.spinePainting:Dispose()

		arg_45_0.spinePainting = nil
	end
end

function var_0_0.CheckShowShopHxForL2d(arg_46_0, arg_46_1, arg_46_2)
	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	local var_46_0 = arg_46_2.buyCount <= 0 and 1 or 0

	arg_46_1:changeParamaterValue("shophx", var_46_0)
end

function var_0_0.RevertShopHxForL2d(arg_47_0, arg_47_1)
	arg_47_1:changeParamaterValue("shophx", 0)
end

function var_0_0.CheckShowShopHx(arg_48_0, arg_48_1, arg_48_2)
	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	if not IsNil(arg_48_1) and arg_48_2.buyCount <= 0 then
		setActive(arg_48_1, true)
	end
end

function var_0_0.RevertShopHx(arg_49_0, arg_49_1)
	if not IsNil(arg_49_1) then
		setActive(arg_49_1, false)
	end
end

function var_0_0.FlushPreviewBtn(arg_50_0, arg_50_1)
	local var_50_0 = Goods.ExistFurniture(arg_50_1.id)

	removeOnButton(arg_50_0.switchPreviewBtn)

	if not var_50_0 and arg_50_0.isPreviewFurniture then
		arg_50_0.isPreviewFurniture = false
	end

	setActive(arg_50_0.switchPreviewBtn, var_50_0)

	if var_50_0 then
		onButton(arg_50_0, arg_50_0.switchPreviewBtn, function()
			if arg_50_0:IsSwitchTweening() then
				return
			end

			arg_50_0.isPreviewFurniture = not arg_50_0.isPreviewFurniture

			arg_50_0:SwitchPreview(arg_50_1, arg_50_0.isPreviewFurniture, true)
			arg_50_0:FlushPrice(arg_50_1)
			arg_50_0:FlushObtainBtn(arg_50_1)
		end, SFX_PANEL)
	end
end

function var_0_0.IsSwitchTweening(arg_52_0)
	return LeanTween.isTweening(go(arg_52_0.furnitureBg)) or LeanTween.isTweening(go(arg_52_0.charBg))
end

function var_0_0.ClearSwitchTween(arg_53_0)
	if arg_53_0:IsSwitchTweening() then
		LeanTween.cancel(go(arg_53_0.furnitureBg))
		LeanTween.cancel(go(arg_53_0.charBg))
	end
end

function var_0_0.StartSwitchAnim(arg_54_0, arg_54_1, arg_54_2, arg_54_3, arg_54_4)
	arg_54_0:ClearSwitchTween()

	local var_54_0 = arg_54_1:GetComponent(typeof(CanvasGroup))
	local var_54_1 = arg_54_2:GetComponent(typeof(CanvasGroup))
	local var_54_2 = var_54_0.alpha
	local var_54_3 = var_54_1.alpha
	local var_54_4 = arg_54_1.anchoredPosition3D
	local var_54_5 = arg_54_2.anchoredPosition3D

	LeanTween.moveLocal(go(arg_54_1), var_54_5, arg_54_3):setOnComplete(System.Action(function()
		var_54_0.alpha = var_54_3
	end))
	LeanTween.moveLocal(go(arg_54_2), var_54_4, arg_54_3):setOnComplete(System.Action(function()
		var_54_1.alpha = var_54_2

		arg_54_4()
	end))
end

function var_0_0.SwitchPreview(arg_57_0, arg_57_1, arg_57_2, arg_57_3)
	local var_57_0 = arg_57_0.skinId

	if pg.ship_skin_template[var_57_0].skin_type == ShipSkin.SKIN_TYPE_TB then
		setActive(arg_57_0.charContainer, false)

		return
	end

	setActive(arg_57_0.charContainer, true)

	local var_57_1 = arg_57_0.furnitureBg
	local var_57_2 = arg_57_0.charBg

	arg_57_0:StartSwitchAnim(var_57_1, var_57_2, arg_57_3 and 0.3 or 0, function()
		setActive(arg_57_0.charTf, not arg_57_2)
		setActive(arg_57_0.furnitureContainer, arg_57_2)
	end)

	if not arg_57_2 then
		var_57_1:SetAsFirstSibling()
		var_57_2:SetSiblingIndex(2)

		local var_57_3 = pg.ship_skin_template[var_57_0]

		arg_57_0:FlushChar(var_57_3.prefab, var_57_3.id)
	else
		var_57_2:SetAsFirstSibling()
		var_57_1:SetSiblingIndex(2)

		local var_57_4 = Goods.Id2FurnitureId(arg_57_1.id)
		local var_57_5 = Goods.GetFurnitureConfig(arg_57_1.id)

		arg_57_0.interactionPreview:Flush(var_57_0, var_57_4, var_57_5.scale[2] or 1, var_57_5.position[2])
	end
end

function var_0_0.GetObtainBtnState(arg_59_0, arg_59_1)
	if arg_59_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		return var_0_9
	elseif arg_59_0.isPreviewFurniture then
		if getProxy(DormProxy):getRawData():HasFurniture(Goods.Id2FurnitureId(arg_59_1.id)) then
			return var_0_4
		else
			return var_0_8
		end
	elseif arg_59_1.type == Goods.TYPE_ACTIVITY or arg_59_1.type == Goods.TYPE_ACTIVITY_EXTRA then
		return var_0_6
	elseif arg_59_1.buyCount > 0 then
		return var_0_4
	elseif arg_59_1:isDisCount() and arg_59_1:IsItemDiscountType() then
		return var_0_7
	elseif arg_59_1:CanUseVoucherType() or arg_59_1:ExistExclusiveDiscountItem() then
		return var_0_10
	elseif #arg_59_1:GetGiftList() > 0 then
		return var_0_11
	else
		return var_0_5
	end
end

function var_0_0.GetMode(arg_60_0)
	return arg_60_0.contextData.mode or NewSkinShopScene.MODE_OVERVIEW
end

function var_0_0.FlushPrice(arg_61_0, arg_61_1)
	local var_61_0 = arg_61_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit
	local var_61_1 = arg_61_1.type == Goods.TYPE_ACTIVITY or arg_61_1.type == Goods.TYPE_ACTIVITY_EXTRA

	if var_61_0 then
		if arg_61_0:GetMode() == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			arg_61_0:UpdateExperiencePrice4Item(arg_61_1)
		else
			arg_61_0:UpdateExperiencePrice(arg_61_1)
		end
	elseif arg_61_0.isPreviewFurniture then
		arg_61_0:UpdateFurniturePrice(arg_61_1)
	elseif var_61_1 then
		-- block empty
	else
		arg_61_0:UpdateCommodityPrice(arg_61_1)
	end

	local var_61_2 = arg_61_1.type == Goods.TYPE_SKIN

	setActive(arg_61_0.experienceTr, var_61_0 and not var_61_1)
	setActive(arg_61_0.consumeTr, var_61_2 and not var_61_0 and not var_61_1)
end

function var_0_0.UpdateExperiencePrice4Item(arg_62_0, arg_62_1)
	local var_62_0 = arg_62_1:getConfig("resource_num")
	local var_62_1 = getProxy(BagProxy):GetSkinExperienceItems()
	local var_62_2 = _.detect(var_62_1, function(arg_63_0)
		return arg_63_0:CanUseForShop(arg_62_1.id)
	end)
	local var_62_3 = var_62_2 and var_62_2.count or 0
	local var_62_4 = (var_62_3 < var_62_0 and "<color=" .. COLOR_RED .. ">" or "") .. var_62_3 .. (var_62_3 < var_62_0 and "</color>" or "")

	arg_62_0.experienceTxt.text = var_62_4 .. "/" .. var_62_0
end

function var_0_0.UpdateExperiencePrice(arg_64_0, arg_64_1)
	local var_64_0 = arg_64_1:getConfig("resource_num")
	local var_64_1 = getProxy(PlayerProxy):getRawData():getSkinTicket()
	local var_64_2 = (var_64_1 < var_64_0 and "<color=" .. COLOR_RED .. ">" or "") .. var_64_1 .. (var_64_1 < var_64_0 and "</color>" or "")

	arg_64_0.experienceTxt.text = var_64_2 .. "/" .. var_64_0
end

function var_0_0.UpdateCommodityPrice(arg_65_0, arg_65_1)
	local var_65_0 = arg_65_1:GetPrice()
	local var_65_1 = arg_65_1:getConfig("resource_num")

	arg_65_0.consumeRealPriceTxt.text = var_65_0
	arg_65_0.consumePriceTxt.text = var_65_1

	setActive(tf(go(arg_65_0.consumePriceTxt)).parent, var_65_0 ~= var_65_1)
end

function var_0_0.UpdateFurniturePrice(arg_66_0, arg_66_1)
	local var_66_0 = Goods.Id2FurnitureId(arg_66_1.id)
	local var_66_1 = Furniture.New({
		id = var_66_0
	})
	local var_66_2 = var_66_1:getConfig("gem_price")

	arg_66_0.consumePriceTxt.text = var_66_2

	local var_66_3 = var_66_1:getPrice(PlayerConst.ResDiamond)

	arg_66_0.consumeRealPriceTxt.text = var_66_3

	setActive(tf(go(arg_66_0.consumePriceTxt)).parent, var_66_2 ~= var_66_3)
end

function var_0_0.FlushObtainBtn(arg_67_0, arg_67_1)
	local var_67_0 = arg_67_0:GetObtainBtnState(arg_67_1)
	local var_67_1 = arg_67_0.obtainBtnSprites[var_67_0]

	if not var_67_1 then
		var_67_1 = LoadSprite("ui/skinshopui_atlas", var_0_12(var_67_0))
		arg_67_0.obtainBtnSprites[var_67_0] = var_67_1
	end

	arg_67_0.obtainBtnImg.sprite = var_67_1

	arg_67_0.obtainBtnImg:SetNativeSize()
	setActive(arg_67_0.giftTag, var_67_0 == var_0_11)
	setActive(arg_67_0.giftItem, var_67_0 == var_0_11)

	if var_67_0 == var_0_11 then
		arg_67_0:FlushGift(arg_67_1)
	else
		arg_67_0.giftText.text = ""
	end

	onButton(arg_67_0, arg_67_0.obtainBtn, function()
		local var_68_0 = {}
		local var_68_1 = SkinCouponActivity.StaticEncoreActTip(arg_67_1.id)

		if tobool(var_68_1) then
			table.insert(var_68_0, function(arg_69_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("SkinDiscount_Hint"),
					onYes = function()
						if var_68_1 and not var_68_1:isEnd() then
							arg_67_0:emit(NewSkinShopMediator.OPEN_ACTIVITY, var_68_1.id)
						end
					end,
					onNo = function()
						arg_69_0()
					end
				})
			end)
		end

		seriesAsync(var_68_0, function()
			if var_67_0 == var_0_5 or var_67_0 == var_0_7 or var_67_0 == var_0_11 then
				arg_67_0.purchaseView:ExecuteAction("Show", arg_67_1)
			else
				arg_67_0:OnClickBtn(var_67_0, arg_67_1)
			end
		end)
	end, SFX_PANEL)
end

function var_0_0.OnClickBtn(arg_73_0, arg_73_1, arg_73_2)
	if arg_73_1 == var_0_5 or arg_73_1 == var_0_7 or arg_73_1 == var_0_11 then
		arg_73_0:OnPurchase(arg_73_2)
	elseif arg_73_1 == var_0_10 then
		arg_73_0:OnItemPurchase(arg_73_2)
	elseif arg_73_1 == var_0_6 then
		arg_73_0:OnActivity(arg_73_2)
	elseif arg_73_1 == var_0_8 then
		arg_73_0:OnBackyard(arg_73_2)
	elseif arg_73_1 == var_0_9 then
		if arg_73_0:GetMode() == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			arg_73_0:OnExperience4Item(arg_73_2)
		else
			arg_73_0:OnExperience(arg_73_2)
		end
	end
end

function var_0_0.FlushGift(arg_74_0, arg_74_1)
	local var_74_0 = arg_74_1:GetGiftList()
	local var_74_1 = var_74_0[1]

	updateDrop(arg_74_0.giftItem, {
		type = var_74_1.type,
		id = var_74_1.id,
		count = var_74_1.count
	})

	local var_74_2 = #var_74_0 > 1 and "+" .. #var_74_0 - 1 .. "..." or ""

	arg_74_0.giftText.text = var_74_2
end

function var_0_0.OnItemPurchase(arg_75_0, arg_75_1)
	if arg_75_1.type ~= Goods.TYPE_SKIN then
		return
	end

	local var_75_0 = arg_75_1:GetVoucherIdList()
	local var_75_1 = getProxy(BagProxy):GetExclusiveDiscountItem4Shop(arg_75_1.id)

	if #var_75_0 <= 0 and #var_75_1 <= 0 then
		return
	end

	local var_75_2 = {}

	for iter_75_0, iter_75_1 in ipairs(var_75_0) do
		table.insert(var_75_2, iter_75_1)
	end

	for iter_75_2, iter_75_3 in ipairs(var_75_1) do
		table.insert(var_75_2, iter_75_3.id)
	end

	local var_75_3 = arg_75_0.skinId
	local var_75_4 = pg.ship_skin_template[var_75_3]
	local var_75_5 = SwitchSpecialChar(var_75_4.name, true)

	arg_75_0.voucherMsgBox:ExecuteAction("Show", {
		itemList = var_75_2,
		meshImageItemList = {},
		skinId = var_75_3,
		skinName = var_75_5,
		price = arg_75_1:GetPrice(),
		onYes = function(arg_76_0)
			if arg_76_0 then
				arg_75_0:emit(NewSkinShopMediator.ON_ITEM_PURCHASE, arg_76_0, arg_75_1.id)
			else
				arg_75_0:emit(NewSkinShopMediator.ON_SHOPPING, arg_75_1.id, 1)
			end
		end
	})
end

function var_0_0.OnPurchase(arg_77_0, arg_77_1)
	if arg_77_1.type ~= Goods.TYPE_SKIN then
		return
	end

	if arg_77_1:isDisCount() and arg_77_1:IsItemDiscountType() then
		arg_77_0:emit(NewSkinShopMediator.ON_SHOPPING_BY_ACT, arg_77_1.id, 1)
	else
		arg_77_0:emit(NewSkinShopMediator.ON_SHOPPING, arg_77_1.id, 1)
	end
end

function var_0_0.OnActivity(arg_78_0, arg_78_1)
	local var_78_0 = arg_78_1:getConfig("time")
	local var_78_1 = arg_78_1:getConfig("activity")
	local var_78_2 = getProxy(ActivityProxy):getActivityById(var_78_1)

	if var_78_1 == 0 and pg.TimeMgr.GetInstance():inTime(var_78_0) or var_78_2 and not var_78_2:isEnd() then
		if arg_78_1.type == Goods.TYPE_ACTIVITY then
			arg_78_0:emit(NewSkinShopMediator.GO_SHOPS_LAYER, arg_78_1:getConfig("activity"))
		elseif arg_78_1.type == Goods.TYPE_ACTIVITY_EXTRA then
			local var_78_3 = arg_78_1:getConfig("scene")

			if var_78_3 and #var_78_3 > 0 then
				arg_78_0:emit(NewSkinShopMediator.OPEN_SCENE, var_78_3)
			else
				arg_78_0:emit(NewSkinShopMediator.OPEN_ACTIVITY, var_78_1)
			end
		end
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))
	end
end

function var_0_0.OnBackyard(arg_79_0, arg_79_1)
	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "BackYardMediator") then
		local var_79_0 = pg.open_systems_limited[1]

		pg.TipsMgr.GetInstance():ShowTips(i18n("no_open_system_tip", var_79_0.name, var_79_0.level))

		return
	end

	arg_79_0:emit(NewSkinShopMediator.ON_BACKYARD_SHOP)
end

function var_0_0.OnExperience(arg_80_0, arg_80_1)
	local var_80_0 = arg_80_0.skinId
	local var_80_1 = getProxy(ShipSkinProxy):getSkinById(var_80_0)

	if var_80_1 and not var_80_1:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	local var_80_2 = arg_80_1:getConfig("resource_num")
	local var_80_3 = arg_80_1:getConfig("time_second") * var_80_2
	local var_80_4, var_80_5, var_80_6, var_80_7 = pg.TimeMgr.GetInstance():parseTimeFrom(var_80_3)
	local var_80_8 = pg.ship_skin_template[arg_80_0.skinId].name

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", var_80_2, var_80_8, var_80_4, var_80_5),
		onYes = function()
			if getProxy(PlayerProxy):getRawData():getSkinTicket() < var_80_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			arg_80_0:emit(NewSkinShopMediator.ON_SHOPPING, arg_80_1.id, 1)
		end
	})
end

function var_0_0.OnExperience4Item(arg_82_0, arg_82_1)
	local var_82_0 = arg_82_0.skinId
	local var_82_1 = getProxy(ShipSkinProxy):getSkinById(var_82_0)

	if var_82_1 and not var_82_1:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	local var_82_2 = arg_82_1:getConfig("resource_num")
	local var_82_3 = arg_82_1:getConfig("time_second") * var_82_2
	local var_82_4, var_82_5, var_82_6, var_82_7 = pg.TimeMgr.GetInstance():parseTimeFrom(var_82_3)
	local var_82_8 = pg.ship_skin_template[arg_82_0.skinId].name
	local var_82_9 = getProxy(BagProxy):GetSkinExperienceItems()
	local var_82_10 = _.detect(var_82_9, function(arg_83_0)
		return arg_83_0:CanUseForShop(arg_82_1.id)
	end)

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", var_82_2, var_82_8, var_82_4, var_82_5),
		onYes = function()
			if not var_82_10 or var_82_10.count < var_82_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			arg_82_0:emit(NewSkinShopMediator.ON_ITEM_EXPERIENCE, var_82_10.id, arg_82_1.id, 1)
		end
	})
end

function var_0_0.FlushTag(arg_85_0, arg_85_1)
	local var_85_0 = arg_85_0.skinId
	local var_85_1 = pg.ship_skin_template[var_85_0].tag

	arg_85_0.uiTagList:make(function(arg_86_0, arg_86_1, arg_86_2)
		if arg_86_0 == UIItemList.EventUpdate then
			LoadSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_85_1[arg_86_1 + 1]), function(arg_87_0)
				if arg_85_0.exited then
					return
				end

				local var_87_0 = arg_86_2:Find("icon"):GetComponent(typeof(Image))

				var_87_0.sprite = arg_87_0

				var_87_0:SetNativeSize()
			end)
		end
	end)
	arg_85_0.uiTagList:align(#var_85_1)
end

function var_0_0.FlushChar(arg_88_0, arg_88_1, arg_88_2)
	if arg_88_0.prefabName and arg_88_0.prefabName == arg_88_1 then
		return
	end

	arg_88_0:ReturnChar()

	arg_88_0.spineChar = SpineAnimChar.New()

	arg_88_0.spineChar:SetPaint(arg_88_1)
	arg_88_0.spineChar:Load(true, function(arg_89_0)
		arg_88_0.prefabName = arg_88_1

		local var_89_0 = pg.skinshop_spine_scale[arg_88_2]

		if var_89_0 then
			arg_88_0.spineChar:SetLocalScale(Vector3(var_89_0.skinshop_scale, var_89_0.skinshop_scale, 1))
		else
			arg_88_0.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
		end

		arg_88_0.spineChar:SetLocalPosition(Vector3(0, 0, 0))
		arg_88_0.spineChar:SetLayer(Layer.UI)
		arg_88_0.spineChar:SetParent(arg_88_0.charTf)
		arg_88_0.spineChar:SetAction("normal", 0)
	end)
end

function var_0_0.FlushTimeline(arg_90_0, arg_90_1)
	local var_90_0 = arg_90_0.skinId
	local var_90_1 = false
	local var_90_2

	if arg_90_1:IsActivityExtra() and arg_90_1:ShowMaintenanceTime() then
		local var_90_3, var_90_4 = arg_90_1:GetMaintenanceMonthAndDay()

		function var_90_2()
			return i18n("limit_skin_time_before_maintenance", var_90_3, var_90_4)
		end

		var_90_1 = true
	elseif arg_90_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		local var_90_5 = getProxy(ShipSkinProxy):getSkinById(var_90_0)

		var_90_1 = var_90_5 and var_90_5:isExpireType() and not var_90_5:isExpired()

		if var_90_1 then
			function var_90_2()
				return skinTimeStamp(var_90_5:getRemainTime())
			end
		end
	else
		local var_90_6, var_90_7 = pg.TimeMgr.GetInstance():inTime(arg_90_1:getConfig("time"))

		var_90_1 = var_90_7

		if var_90_1 then
			local var_90_8 = pg.TimeMgr.GetInstance():Table2ServerTime(var_90_7)

			function var_90_2()
				return skinCommdityTimeStamp(var_90_8)
			end
		end
	end

	setActive(arg_90_0.timeLimitTr, var_90_1)
	arg_90_0:ClearTimer()

	if var_90_1 then
		arg_90_0:AddTimer(var_90_2)
	end
end

function var_0_0.AddTimer(arg_94_0, arg_94_1)
	arg_94_0.timer = Timer.New(function()
		arg_94_0.timeLimitTxt.text = arg_94_1()
	end, 1, -1)

	arg_94_0.timer.func()
	arg_94_0.timer:Start()
end

function var_0_0.ClearTimer(arg_96_0)
	if arg_96_0.timer then
		arg_96_0.timer:Stop()

		arg_96_0.timer = nil
	end
end

function var_0_0.ReturnChar(arg_97_0)
	if arg_97_0.spineChar then
		arg_97_0.spineChar:Dispose()

		arg_97_0.spineChar = nil
		arg_97_0.prefabName = nil
	end
end

function var_0_0.ClosePurchaseView(arg_98_0)
	if arg_98_0.purchaseView and arg_98_0.purchaseView:GetLoaded() then
		arg_98_0.purchaseView:Hide()
	end
end

function var_0_0.AdjustPainting(arg_99_0, arg_99_1)
	local var_99_0 = arg_99_0.paintingTF
	local var_99_1 = pg.ship_skin_newmainui_shift[arg_99_0.skinId]

	if var_99_1 then
		local var_99_2 = var_99_1.skin_shop_shift

		if arg_99_1 then
			var_99_0.anchoredPosition = Vector2(var_99_2[1] - 440, var_99_2[2] + arg_99_0.defaultPaintingPosition.y)
		else
			var_99_0.anchoredPosition = Vector2(var_99_2[1] + arg_99_0.defaultPaintingPosition.x, var_99_2[2] + arg_99_0.defaultPaintingPosition.y)
		end

		local var_99_3 = var_99_2[4]

		var_99_0.localScale = Vector3(var_99_3, var_99_3, 1)
	else
		var_99_0.anchoredPosition = Vector2(arg_99_0.defaultPaintingPosition.x, arg_99_0.defaultPaintingPosition.y)
		var_99_0.localScale = arg_99_0.defaultPaintingScale
	end
end

function var_0_0.Dispose(arg_100_0)
	arg_100_0.exited = true

	pg.DelegateInfo.Dispose(arg_100_0)
	arg_100_0:ClearSwitchBgAnim()
	pg.DynamicBgMgr.GetInstance():ClearBg(arg_100_0:getUIName())

	if arg_100_0.live2dChar then
		arg_100_0.live2dChar:Dispose()

		arg_100_0.live2dChar = nil
	end

	if arg_100_0.voucherMsgBox then
		arg_100_0.voucherMsgBox:Destroy()

		arg_100_0.voucherMsgBox = nil
	end

	if arg_100_0.purchaseView then
		arg_100_0.purchaseView:Destroy()

		arg_100_0.purchaseView = nil
	end

	for iter_100_0, iter_100_1 in pairs(arg_100_0.downloads) do
		iter_100_1:Dispose()
	end

	arg_100_0.downloads = {}

	arg_100_0:ClearPainting()

	for iter_100_2, iter_100_3 in pairs(arg_100_0.obtainBtnSprites) do
		arg_100_0.obtainBtnSprites[iter_100_3] = nil
	end

	arg_100_0.obtainBtnSprites = nil

	if arg_100_0.interactionPreview then
		arg_100_0.interactionPreview:Dispose()

		arg_100_0.interactionPreview = nil
	end

	arg_100_0:ClearSwitchTween()
	arg_100_0:disposeEvent()
	arg_100_0:ClearTimer()
	arg_100_0:ReturnChar()
end

return var_0_0
