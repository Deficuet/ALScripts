local var_0_0 = class("LatestSkinShopLayer", import("...base.BaseUI"))

var_0_0.MODE_OVERVIEW = 1
var_0_0.MODE_EXPERIENCE = 2
var_0_0.MODE_EXPERIENCE_FOR_ITEM = 3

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
local var_0_12 = -1
local var_0_13 = -2
local var_0_14 = -3
local var_0_15 = -4
local var_0_16 = 9999
local var_0_17 = 9997
local var_0_18 = 9998

var_0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW = "NewSkinShopMainView:EVT_SHOW_OR_HIDE_PURCHASE_VIEW"
var_0_0.EVT_ON_PURCHASE = "NewSkinShopMainView:EVT_ON_PURCHASE"

function var_0_0.Ctor(arg_1_0)
	var_0_0.super.Ctor(arg_1_0)
end

function var_0_0.OnOpenSkinCouponMultiMsgBox(arg_2_0, arg_2_1)
	arg_2_0.skinCouponMultiMsgBox = arg_2_0.skinCouponMultiMsgBox or SkinCouponMultiMsgBox.New(pg.UIMgr.GetInstance().OverlayMain, arg_2_0)
	arg_2_1 = arg_2_1 or {}
	arg_2_1.commodityID = arg_2_0.selectedId

	arg_2_0.skinCouponMultiMsgBox:ExecuteAction("Show", arg_2_1)
end

local function var_0_19(arg_3_0)
	if not var_0_0.obtainBtnSpriteNames then
		var_0_0.obtainBtnSpriteNames = {
			[var_0_4] = "yigoumai_button",
			[var_0_5] = "goumai_button",
			[var_0_6] = "qianwanghuoqu_button",
			[var_0_7] = "item_buy",
			[var_0_8] = "furniture_shop",
			[var_0_9] = "tiyan_btn",
			[var_0_10] = "item_buy",
			[var_0_11] = "buy_with_gift"
		}
	end

	return var_0_0.obtainBtnSpriteNames[arg_3_0]
end

function var_0_0.getUIName(arg_4_0)
	return "LatestSkinShopUI"
end

function var_0_0.getGroupName(arg_5_0)
	return "NewShopMainScene"
end

function var_0_0.getResource(arg_6_0)
	local var_6_0 = arg_6_0.contextData
	local var_6_1 = {
		"ui/LatestSkinShopUI",
		"ui/SkinShopUI_atlas",
		"skinicon"
	}
	local var_6_2 = pg.ship_skin_template

	local function var_6_3(arg_7_0)
		local var_7_0 = Goods.Create({
			shop_id = arg_7_0
		}, Goods.TYPE_CHARGE)
		local var_7_1 = getProxy(ShopsProxy):getChargedList() or {}
		local var_7_2 = ChargeConst.getBuyCount(var_7_1, var_7_0.id)

		var_7_0:updateBuyCount(var_7_2)

		return var_7_0
	end

	local function var_6_4()
		if var_6_0.skinCommodities then
			return var_6_0.skinCommodities
		end

		if var_6_0.commodityId or var_6_0.giftPackCommodity then
			local var_8_0 = (var_6_0.giftPackCommodity or var_6_3(var_6_0.commodityId)):GetSkinProbability()

			return getProxy(ShipSkinProxy):GetProbabilitySkins(var_8_0)
		end

		local var_8_1 = var_6_0.type or var_0_0.TYPE_PERMANANT_SKIN
		local var_8_2 = var_6_0.mode or var_0_0.MODE_OVERVIEW
		local var_8_3 = {}

		if var_8_1 == var_0_0.TYPE_NEW_SKIN then
			var_8_3 = getProxy(ShipSkinProxy):GetInTimeSkins()
		elseif var_8_1 == var_0_0.TYPE_PERMANANT_SKIN then
			var_8_3 = getProxy(ShipSkinProxy):GetPermanentSkins()
		end

		if LOCK_SKIN_US then
			local var_8_4 = pg.gameset.levellimit_skintype.key_value
			local var_8_5 = pg.gameset.levellimit_skintype.description

			if var_8_4 >= getProxy(PlayerProxy):getData().level then
				var_8_3 = _.filter(var_8_3, function(arg_9_0)
					local var_9_0 = arg_9_0:getSkinId()
					local var_9_1 = var_6_2[var_9_0].shop_type_id

					return table.contains(var_8_5, var_9_1)
				end)
			end
		end

		if var_8_2 == var_0_0.MODE_OVERVIEW then
			for iter_8_0 = #var_8_3, 1, -1 do
				if var_8_3[iter_8_0]:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
					table.remove(var_8_3, iter_8_0)
				end
			end
		end

		return var_8_3
	end

	local var_6_5 = (function(arg_10_0)
		local var_10_0 = {}

		for iter_10_0, iter_10_1 in ipairs(arg_10_0) do
			local var_10_1 = iter_10_1:getSkinId()
			local var_10_2 = var_6_2[var_10_1]

			table.insertto(var_10_0, ResPathSupport.GetPaintingShipYardIconListByPaintingName(var_10_2.prefab))
			table.insertto(var_10_0, ResPathSupport.GetSpineQIconListByPrefabName(var_10_2.painting))
			table.insertto(var_10_0, ResPathSupport.GetSpineCharListByPrefabName(var_10_2.prefab))
			table.insertto(var_10_0, ResPathSupport.GetShopPaintingListByPaintingName(var_10_2.painting))
			PaintingGroupConst.AddPaintingNameBySkinID(var_10_0, var_10_1)
			table.insertto(var_10_0, ResPathSupport.GetShipSkinLive2DList(var_10_1))
			table.insertto(var_10_0, ResPathSupport.GetShipSkinSpinePaintingList(var_10_1))
			table.insertto(var_10_0, ResPathSupport.GetShipSkinBgList(var_10_1))

			if iter_10_1.type == Goods.TYPE_SKIN then
				local var_10_3 = iter_10_1:getConfig("resource_type")
				local var_10_4 = Item.getConfigData(id2ItemId(var_10_3))

				table.insert(var_10_0, var_10_4.icon)
			end
		end

		return var_10_0
	end)(var_6_4())

	return ResPathSupport.UniqueLuaArr(ResPathSupport.MergeLuaArr(var_0_0.super.getResource(arg_6_0, var_6_0), var_6_1, var_6_5))
end

function var_0_0.init(arg_11_0)
	arg_11_0.bgs = arg_11_0._tf:Find("bgs")
	arg_11_0.adapt = arg_11_0._tf:Find("adapt")
	arg_11_0.top = arg_11_0.adapt:Find("top")
	arg_11_0.bottom = arg_11_0.adapt:Find("bottom")
	arg_11_0.right = arg_11_0.adapt:Find("right")
	arg_11_0.subPage = arg_11_0.adapt:Find("subPage")
	arg_11_0.resources = arg_11_0.adapt:Find("top/resources")
	arg_11_0.limitTime = arg_11_0.adapt:Find("top/title/limit_time/Text")
	arg_11_0.skinName = arg_11_0.adapt:Find("top/title/skin_name_mask/skin_name")
	arg_11_0.shipName = arg_11_0.adapt:Find("top/title/name_mask/name")
	arg_11_0.changeSkin = arg_11_0.adapt:Find("top/change_skin")
	arg_11_0.changeSkinToggle = ChangeSkinToggle.New(findTF(arg_11_0.changeSkin, "toggle_ui"))
	arg_11_0.showOwnBtn = arg_11_0.adapt:Find("bottom/showOwnBtn")
	arg_11_0.filterBtn = arg_11_0.adapt:Find("bottom/filterBtn")
	arg_11_0.search = arg_11_0.adapt:Find("bottom/search")
	arg_11_0.scrollrect = arg_11_0.adapt:Find("bottom/scroll/content"):GetComponent("LScrollRect")
	arg_11_0.sdTg = arg_11_0.adapt:Find("right/sdTg")
	arg_11_0.hideUITg = arg_11_0.adapt:Find("right/hideUITg")
	arg_11_0.charContainer = arg_11_0.adapt:Find("right/char_container")
	arg_11_0.backChara = arg_11_0.charContainer:Find("bg/back/chara")
	arg_11_0.charTf = arg_11_0.charContainer:Find("char")
	arg_11_0.furnitureContainer = arg_11_0.charContainer:Find("fur")
	arg_11_0.switchPreviewBtn = arg_11_0.charContainer:Find("switch")
	arg_11_0.dynamicToggle = arg_11_0.adapt:Find("right/functionsAndTags/dynamic")
	arg_11_0.dynamicIcon = arg_11_0.adapt:Find("right/functionsAndTags/dynamic/icon")
	arg_11_0.showBgToggle = arg_11_0.adapt:Find("right/functionsAndTags/showBg")
	arg_11_0.dynamicResToggle = arg_11_0.adapt:Find("right/functionsAndTags/dynamic/l2d_res_state")
	arg_11_0.npcFlag = arg_11_0.adapt:Find("top/title/npc")
	arg_11_0.tagList = UIItemList.New(arg_11_0.adapt:Find("right/functionsAndTags/tags"), arg_11_0.adapt:Find("right/functionsAndTags/tags/tag"))
	arg_11_0.giftPackBtn = arg_11_0.adapt:Find("right/giftPackBtn")
	arg_11_0.price = arg_11_0.adapt:Find("right/price")
	arg_11_0.btnsList = {
		arg_11_0.price:Find("normal/btns"),
		arg_11_0.price:Find("charge/btns")
	}
	arg_11_0.filterUI = arg_11_0.adapt:Find("subPage/filterUI")
	arg_11_0.filterContent = arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content")
	arg_11_0.painting = arg_11_0._tf:Find("painting")
	arg_11_0.paintingTF = arg_11_0._tf:Find("painting/paint")
	arg_11_0.defaultPaintingPosition = arg_11_0.paintingTF.anchoredPosition
	arg_11_0.defaultPaintingScale = arg_11_0.paintingTF.localScale
	arg_11_0.live2dContainer = arg_11_0._tf:Find("painting/paint/live2d")
	arg_11_0.spTF = arg_11_0._tf:Find("painting/paint/spinePainting")
	arg_11_0.spBg = arg_11_0._tf:Find("painting/paintBg/spinePainting")

	setActive(arg_11_0.charContainer, false)
	setActive(arg_11_0.filterUI, false)

	arg_11_0.mainTitle = arg_11_0.adapt:Find("top/mainTitle")
	arg_11_0.backBtn = arg_11_0.adapt:Find("top/closeBtn")
	arg_11_0.homeBtn = arg_11_0.adapt:Find("top/homeBtn")
	arg_11_0.giftPack = arg_11_0.adapt:Find("giftPack")

	setActive(arg_11_0.mainTitle, false)
	setActive(arg_11_0.backBtn, false)
	setActive(arg_11_0.homeBtn, false)
	setActive(arg_11_0.giftPack, false)

	arg_11_0.downloads = {}
	arg_11_0.isToggleDynamic = false
	arg_11_0.isToggleShowBg = true
	arg_11_0.isPreviewFurniture = false
	arg_11_0.interactionPreview = BackYardInteractionPreview.New(arg_11_0.furnitureContainer, Vector3(0, 0, 0))
	arg_11_0.voucherMsgBox = SkinVoucherMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	arg_11_0.voucherMulOpMsgBox = SkinVoucherMulOpMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)
	arg_11_0.purchaseView = NewSkinShopPurchaseView.New(arg_11_0._tf, arg_11_0.event)

	arg_11_0:RegisterEvent()
	setText(arg_11_0._tf:Find("bgs/empty/Text"), i18n("shop_new_unfound"))
	setText(arg_11_0.adapt:Find("top/mainTitle/Text"), i18n("shop_new_shop"))
	setText(arg_11_0.filterBtn:Find("Text"), i18n("shop_new_sort"))
	setText(arg_11_0.search:Find("holder"), i18n("shop_new_search"))

	for iter_11_0, iter_11_1 in ipairs(arg_11_0.btnsList) do
		setText(iter_11_1:Find("yigoumai_button/Text"), i18n("shop_new_purchased"))
		setText(iter_11_1:Find("goumai_button/Text"), i18n("shop_new_purchase"))
		setText(iter_11_1:Find("qianwanghuoqu_button/Text"), i18n("shop_new_claim"))
		setText(iter_11_1:Find("furniture_shop/Text"), i18n("shop_new_furniture"))
		setText(iter_11_1:Find("item_buy/Text"), i18n("shop_new_discount"))
		setText(iter_11_1:Find("tiyan_btn/Text"), i18n("shop_new_try"))
		setText(iter_11_1:Find("buy_with_gift/Text"), i18n("shop_new_purchase"))
	end

	setText(arg_11_0.btnsList[2]:Find("buy_charge/Text"), i18n("shop_new_purchase"))
	setText(arg_11_0.price:Find("btn/tag/Text"), i18n("shop_new_gift"))
	setText(arg_11_0.giftPack:Find("panel/desc"), i18n("shop_new_gem_transform"))
	setText(arg_11_0.giftPack:Find("price/btns/yigoumai_button/Text"), i18n("shop_new_purchased"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/title"), i18n("shop_new_sort"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/subTitleFrame/subTitle"), i18n("shop_new_review"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/0/Text"), i18n("shop_new_all"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/1/Text"), i18n("shop_new_owned"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/2/Text"), i18n("shop_new_havent_own"))
	setScrollText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/own/options/3/mask/Text"), i18n("shop_new_unused"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/subTitleFrame/subTitle"), i18n("shop_new_type"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/0/Text"), i18n("shop_new_all"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/2/Text"), i18n("shop_new_static"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/3/Text"), i18n("shop_new_dynamic"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/4/Text"), i18n("shop_new_static_bg"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/5/Text"), i18n("shop_new_dynamic_bg"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/type/options/6/Text"), i18n("shop_new_bgm"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/subTitleFrame/subTitle"), i18n("shop_new_index"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/0/Text"), i18n("shop_new_all"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/1/Text"), i18n("shop_new_ship_owned"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipHave/options/2/Text"), i18n("shop_new_ship_havent_owned"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/camp/subTitleFrame/subTitle"), i18n("shop_new_nation"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/rarity/subTitleFrame/subTitle"), i18n("shop_new_rarity"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/shipType/subTitleFrame/subTitle"), i18n("shop_new_category"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/themeType/subTitleFrame/subTitle"), i18n("shop_new_skin_theme"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/subTitleFrame/subTitle"), i18n("skin_shop_tag"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/0/Text"), i18n("skin_shop_tag_0"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/1/Text"), i18n("skin_shop_tag_1"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/2/Text"), i18n("skin_shop_tag_2"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/3/Text"), i18n("skin_shop_tag_3"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/4/Text"), i18n("skin_shop_tag_4"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/5/Text"), i18n("skin_shop_tag_5"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/filterScroll/Viewport/Content/tag/options/6/Text"), i18n("skin_shop_tag_6"))
	setText(arg_11_0.filterUI:Find("panelMask/panel/bottom/ok/Text"), i18n("shop_new_confirm"))

	arg_11_0.uiOwnOptions = arg_11_0.filterContent:Find("own/options")
	arg_11_0.uiTypeOptions = arg_11_0.filterContent:Find("type/options")
	arg_11_0.uiShipHaveOptions = arg_11_0.filterContent:Find("shipHave/options")
	arg_11_0.uiCampOptions = arg_11_0.filterContent:Find("camp/options")
	arg_11_0.uiRrarityOptions = arg_11_0.filterContent:Find("rarity/options")
	arg_11_0.uiShipTypeOptions = arg_11_0.filterContent:Find("shipType/options")
	arg_11_0.uiThemeTypeOptions = arg_11_0.filterContent:Find("themeType/options")
	arg_11_0.uiTagTypeOptions = arg_11_0.filterContent:Find("tag/options")
	arg_11_0._paintingManager = PaintingFadeManager.New()

	arg_11_0._paintingManager:SetRawPaintingContainer(arg_11_0.paintingTF)
	arg_11_0:Overlay()
end

function var_0_0.Overlay(arg_12_0)
	arg_12_0:OverlayPanel(arg_12_0.adapt, {
		pbList = {
			arg_12_0.top:Find("title"),
			arg_12_0.top:Find("title/limit_time"),
			arg_12_0.top:Find("title/charaNameBg"),
			arg_12_0.showOwnBtn,
			arg_12_0.filterBtn,
			arg_12_0.search,
			arg_12_0.charContainer:Find("bg"),
			arg_12_0.price:Find("normal/consume"),
			arg_12_0.filterUI:Find("panelMask/panel")
		}
	})
end

function var_0_0.UnOverlay(arg_13_0)
	arg_13_0:UnOverlayPanel(arg_13_0.adapt, arg_13_0._tf)
end

function var_0_0.didEnter(arg_14_0)
	arg_14_0:InitData()
	arg_14_0:SetFilterPanel()
	arg_14_0:SetResource()

	if arg_14_0.mode == var_0_0.MODE_EXPERIENCE or arg_14_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI_2, false)
		setActive(arg_14_0.showOwnBtn, false)
		setActive(arg_14_0.filterBtn, false)
		setActive(arg_14_0.search, false)

		arg_14_0.top:Find("title").anchoredPosition = Vector2(184.2, -208.3)
		arg_14_0.top:Find("change_skin").anchoredPosition = Vector2(70.7, -337.8)
		arg_14_0.right:Find("giftPackBtn").anchoredPosition = Vector2(-483, -446.4)
		arg_14_0.right:Find("price").anchoredPosition = Vector2(-238.3, -140.7)
		arg_14_0.bottom:Find("scroll").offsetMin = Vector2(17.7, 0)
		arg_14_0.bottom:Find("scroll").offsetMax = Vector2(-718.7, 227.9)
	end

	arg_14_0:SetGiftPackLayer()
	onDelayTick(function()
		if arg_14_0.exited then
			return
		end

		local var_15_0 = {}

		table.insert(var_15_0, function(arg_16_0)
			arg_14_0:CheckDownloadSkinList(arg_16_0)
		end)
		seriesAsync(var_15_0, function()
			arg_14_0:SetSkinScroll()
			arg_14_0:Refresh(true)
		end)
	end, 0.001)
	onButton(arg_14_0, arg_14_0.backBtn, function()
		arg_14_0:closeView()
	end, SFX_CANCEL)
	onButton(arg_14_0, arg_14_0.homeBtn, function()
		arg_14_0:emit(var_0_0.ON_HOME)
	end, SFX_CANCEL)
	onButton(arg_14_0, arg_14_0.filterBtn, function()
		arg_14_0:OpenFilterPanel()
	end, SFX_PANEL)

	if arg_14_0.mode == var_0_0.MODE_EXPERIENCE or arg_14_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
		getProxy(SettingsProxy):SetNextTipTimeLimitSkinShop()
	end

	local var_14_0 = getProxy(PlayerProxy):getRawData().id

	onToggle(arg_14_0, arg_14_0.sdTg, function(arg_21_0)
		setActive(arg_14_0.charContainer, arg_21_0)
		PlayerPrefs.SetInt("LatestSkinShopLayerSdTg" .. var_14_0, arg_21_0 and 1 or 0)
		PlayerPrefs.Save()
	end, SFX_PANEL)

	local var_14_1 = PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. var_14_0, 0)

	triggerToggle(arg_14_0.sdTg, var_14_1 == 1)
	onToggle(arg_14_0, arg_14_0.hideUITg, function(arg_22_0)
		setActive(arg_14_0.top, not arg_22_0)
		setActive(arg_14_0.bottom, not arg_22_0)
		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI, not arg_22_0)
	end, SFX_PANEL)
	onInputChanged(arg_14_0, arg_14_0.search, function()
		arg_14_0:Refresh(true)

		local var_23_0 = getInputText(arg_14_0.search)

		setActive(arg_14_0.search:Find("holder"), var_23_0 == "")
	end)
	onButton(arg_14_0, arg_14_0.showOwnBtn, function()
		arg_14_0:emit(LatestSkinShopMediator.OPEN_OWN_SKIN_LAYER)
	end, SFX_PANEL)
	getProxy(CommanderManualProxy):TaskProgressAdd(2021, 1)
end

function var_0_0.SetResource(arg_25_0)
	local var_25_0 = getProxy(PlayerProxy):getRawData()

	setText(arg_25_0.resources:Find("gem/Text"), var_25_0:getTotalGem())
	onButton(arg_25_0, arg_25_0.resources:Find("gem"), function()
		pg.playerResUI:ClickGem()
	end, SFX_PANEL)
end

function var_0_0.InitData(arg_27_0)
	arg_27_0.type = arg_27_0.contextData.type or ShopConst.PERMANANT_SKIN_SHOP_ID
	arg_27_0.mode = arg_27_0.contextData.mode or var_0_0.MODE_OVERVIEW

	arg_27_0:GetAllCommodities()
	arg_27_0:GetGiftPackCommodities()

	arg_27_0.returnSkins = getProxy(ShipSkinProxy):GetEncoreSkins()

	arg_27_0:GetSkinClassify()

	local var_27_0 = (arg_27_0.mode == var_0_0.MODE_EXPERIENCE or arg_27_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM) and 1 or 0

	arg_27_0.filterValues = {
		ownType = 0,
		shipHaveType = 0,
		typeType = {
			0
		},
		campType = {
			0
		},
		rarityType = {
			0
		},
		shipType = {
			0
		},
		themeType = {
			var_27_0
		},
		tagType = {
			0
		}
	}
	arg_27_0.filterValuesTemp = Clone(arg_27_0.filterValues)
end

function var_0_0.GetAllCommodities(arg_28_0)
	if arg_28_0.type == ShopConst.NEW_SKIN_SHOP_ID then
		arg_28_0.commodities = getProxy(ShipSkinProxy):GetInTimeSkins()
	elseif arg_28_0.type == ShopConst.PERMANANT_SKIN_SHOP_ID then
		arg_28_0.commodities = getProxy(ShipSkinProxy):GetPermanentSkins()
	else
		arg_28_0.commodities = {}

		local var_28_0 = getProxy(ShipSkinProxy):GetAllSkins()

		for iter_28_0, iter_28_1 in ipairs(var_28_0) do
			if table.keyof(pg.shop_skin_subsheet[arg_28_0.type].param, iter_28_1.id) then
				table.insert(arg_28_0.commodities, iter_28_1)
			end
		end
	end

	if LOCK_SKIN_US then
		local var_28_1 = pg.gameset.levellimit_skintype.key_value
		local var_28_2 = pg.gameset.levellimit_skintype.description

		if var_28_1 >= getProxy(PlayerProxy):getData().level then
			arg_28_0.commodities = _.filter(arg_28_0.commodities, function(arg_29_0)
				local var_29_0 = pg.ship_skin_template[arg_29_0:getSkinId()].shop_type_id

				return table.contains(var_28_2, var_29_0)
			end)
		end
	end

	if arg_28_0.mode == var_0_0.MODE_OVERVIEW then
		for iter_28_2 = #arg_28_0.commodities, 1, -1 do
			if arg_28_0.commodities[iter_28_2]:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
				table.remove(arg_28_0.commodities, iter_28_2)
			end
		end
	end
end

function var_0_0.GetGiftPackCommodities(arg_30_0)
	arg_30_0.giftPackCommodities = {}
	arg_30_0.giftSkinCommodities = {}
	arg_30_0.giftSkinProbabilitys = {}

	for iter_30_0, iter_30_1 in ipairs(pg.pay_data_display.all) do
		local var_30_0 = pg.pay_data_display[iter_30_1]

		if var_30_0.skin_inquire_relation ~= 0 and pg.TimeMgr.GetInstance():inTime(var_30_0.time) then
			local var_30_1 = getProxy(ShopsProxy):GetGiftCommodity(iter_30_1, Goods.TYPE_CHARGE)

			arg_30_0.giftPackCommodities[iter_30_1] = var_30_1

			local var_30_2 = var_30_1:GetSkinProbability()

			arg_30_0.giftSkinCommodities[iter_30_1] = getProxy(ShipSkinProxy):GetProbabilitySkins(var_30_2)
			arg_30_0.giftSkinProbabilitys[iter_30_1] = getProxy(ShipSkinProxy):GetSkinProbabilitys(var_30_2)
		end
	end
end

function var_0_0.SetSkinScroll(arg_31_0)
	if not arg_31_0.scrollrect then
		return
	end

	arg_31_0.scrollrect.isNewLoadingMethod = true

	function arg_31_0.scrollrect.onInitItem(arg_32_0)
		arg_31_0:OnInitItem(arg_32_0)
	end

	function arg_31_0.scrollrect.onUpdateItem(arg_33_0, arg_33_1)
		arg_31_0:OnUpdateItem(arg_33_0, arg_33_1)
	end

	arg_31_0.scrollrect.enabled = true
end

function var_0_0.Refresh(arg_34_0, arg_34_1)
	if not arg_34_0.commodities or #arg_34_0.commodities == 0 then
		return
	end

	arg_34_0:ClearCards()

	arg_34_0.cards = {}
	arg_34_0.displays = {}

	local var_34_0 = getInputText(arg_34_0.search)

	for iter_34_0, iter_34_1 in ipairs(arg_34_0.commodities) do
		if arg_34_0:filterOk(iter_34_1) and arg_34_0:IsSearchType(var_34_0, iter_34_1) then
			table.insert(arg_34_0.displays, iter_34_1)
		end
	end

	local var_34_1 = {}

	for iter_34_2, iter_34_3 in ipairs(arg_34_0.displays) do
		local var_34_2 = iter_34_3.type == Goods.TYPE_ACTIVITY or iter_34_3.type == Goods.TYPE_ACTIVITY_EXTRA
		local var_34_3 = 0

		if not var_34_2 then
			var_34_3 = iter_34_3:GetPrice()
		end

		var_34_1[iter_34_3.id] = var_34_3
	end

	table.sort(arg_34_0.displays, function(arg_35_0, arg_35_1)
		return arg_34_0:Sort(arg_35_0, arg_35_1, var_34_1)
	end)

	local var_34_4 = #arg_34_0.displays == 0

	setActive(arg_34_0.bgs:Find("default"), var_34_4)
	setActive(arg_34_0.bgs:Find("diffBg"), not var_34_4)
	setActive(arg_34_0.bgs:Find("empty"), var_34_4)
	setActive(arg_34_0._tf:Find("leftMask"), not var_34_4)
	setActive(arg_34_0._tf:Find("bottomMask"), not var_34_4)
	setActive(arg_34_0.painting, not var_34_4)
	setActive(arg_34_0.top:Find("title"), not var_34_4)
	setActive(arg_34_0.changeSkin, not var_34_4)
	setActive(arg_34_0.right, not var_34_4)
	setActive(arg_34_0.right, not var_34_4)
	setActive(arg_34_0.bottom:Find("scroll"), not var_34_4)

	if not var_34_4 then
		if arg_34_1 then
			arg_34_0.triggerFirstCard = true

			arg_34_0.scrollrect:SetTotalCount(#arg_34_0.displays, 0)
		else
			arg_34_0.scrollrect:SetTotalCount(#arg_34_0.displays)
		end
	end
end

function var_0_0.IsSearchType(arg_36_0, arg_36_1, arg_36_2)
	if not arg_36_1 or arg_36_1 == "" then
		return true
	end

	local var_36_0 = arg_36_2:getSkinId()

	return ShipSkin.New({
		id = var_36_0
	}):IsMatchKey(arg_36_1)
end

local function var_0_20(arg_37_0, arg_37_1, arg_37_2)
	local var_37_0 = arg_37_2[arg_37_0.id]
	local var_37_1 = arg_37_2[arg_37_1.id]

	if var_37_0 == var_37_1 then
		return arg_37_0.id < arg_37_1.id
	else
		return var_37_1 < var_37_0
	end
end

function var_0_0.Sort(arg_38_0, arg_38_1, arg_38_2, arg_38_3)
	local var_38_0 = arg_38_1.buyCount == 0 and 1 or 0
	local var_38_1 = arg_38_2.buyCount == 0 and 1 or 0

	if var_38_0 == var_38_1 then
		local var_38_2 = arg_38_1:getConfig("order")
		local var_38_3 = arg_38_2:getConfig("order")

		if var_38_2 == var_38_3 then
			return var_0_20(arg_38_1, arg_38_2, arg_38_3)
		else
			return var_38_2 < var_38_3
		end
	else
		return var_38_1 < var_38_0
	end
end

function var_0_0.filterOk(arg_39_0, arg_39_1)
	local var_39_0 = arg_39_0.filterValues.ownType
	local var_39_1 = arg_39_0.filterValues.typeType
	local var_39_2 = arg_39_0.filterValues.shipHaveType
	local var_39_3 = arg_39_0.filterValues.campType
	local var_39_4 = arg_39_0.filterValues.rarityType
	local var_39_5 = arg_39_0.filterValues.shipType
	local var_39_6 = arg_39_0.filterValues.themeType
	local var_39_7 = arg_39_0.filterValues.tagType
	local var_39_8 = arg_39_1:getSkinId()
	local var_39_9 = ShipSkin.New({
		id = var_39_8
	})
	local var_39_10 = var_39_9:GetDefaultShipConfig()
	local var_39_11 = arg_39_0:ToVShip(var_39_10)

	if var_39_0 ~= 0 then
		local var_39_12 = false
		local var_39_13 = getProxy(ShipSkinProxy):hasSkin(var_39_8)
		local var_39_14 = var_39_9:NoUse()

		if var_39_0 == 1 and var_39_13 then
			var_39_12 = true
		end

		if var_39_0 == 2 and not var_39_13 then
			var_39_12 = true
		end

		if var_39_0 == 3 and var_39_13 and var_39_14 then
			var_39_12 = true
		end

		if not var_39_12 then
			return false
		end
	end

	if var_39_1[1] ~= 0 then
		local var_39_15 = false

		for iter_39_0, iter_39_1 in ipairs(var_39_1) do
			if iter_39_1 == 1 and (var_39_9:IsLive2d() or var_39_9:IsLive2dPlus()) then
				var_39_15 = true
			end

			if iter_39_1 == 2 and not var_39_9:IsLive2d() and not var_39_9:IsLive2dPlus() and not var_39_9:IsSpine() and not var_39_9:IsSpinePlus() then
				var_39_15 = true
			end

			if iter_39_1 == 3 and (var_39_9:IsSpine() or var_39_9:IsSpinePlus()) then
				var_39_15 = true
			end

			if iter_39_1 == 4 and var_39_9:IsBG() then
				var_39_15 = true
			end

			if iter_39_1 == 5 and var_39_9:IsDbg() then
				var_39_15 = true
			end

			if iter_39_1 == 6 and var_39_9:isBgm() then
				var_39_15 = true
			end

			if var_39_15 then
				break
			end
		end

		if not var_39_15 then
			return false
		end
	end

	if var_39_2 ~= 0 then
		local var_39_16 = false
		local var_39_17 = var_39_9:CantUse()

		if var_39_2 == 1 and not var_39_17 then
			var_39_16 = true
		end

		if var_39_2 == 2 and var_39_17 then
			var_39_16 = true
		end

		if not var_39_16 then
			return false
		end
	end

	if var_39_3[1] ~= 0 then
		if not var_39_10 then
			return false
		end

		local var_39_18 = false

		for iter_39_2, iter_39_3 in ipairs(var_39_3) do
			local var_39_19 = ShipIndexCfg.camp

			for iter_39_4, iter_39_5 in ipairs(var_39_19[iter_39_3 + 1].types) do
				if iter_39_5 == Nation.LINK then
					if var_39_11:getNation() >= Nation.LINK then
						var_39_18 = true
					end
				elseif iter_39_5 == var_39_11:getNation() then
					var_39_18 = true
				end
			end

			if var_39_18 then
				break
			end
		end

		if not var_39_18 then
			return false
		end
	end

	if var_39_4[1] ~= 0 then
		if not var_39_10 then
			return false
		end

		local var_39_20 = false

		for iter_39_6, iter_39_7 in ipairs(var_39_4) do
			local var_39_21 = ShipIndexCfg.rarity

			if table.contains(var_39_21[iter_39_7 + 1].types, var_39_11:getRarity()) then
				var_39_20 = true
			end

			if var_39_20 then
				break
			end
		end

		if not var_39_20 then
			return false
		end
	end

	if var_39_5[1] ~= 0 then
		if not var_39_10 then
			return false
		end

		local var_39_22 = false

		for iter_39_8, iter_39_9 in ipairs(var_39_5) do
			local var_39_23 = ShipIndexCfg.type
			local var_39_24 = var_39_23[iter_39_9 + 1].types

			if iter_39_9 + 1 < 4 then
				local var_39_25 = var_39_23[iter_39_9].shipTypes

				if table.contains(var_39_24, var_39_11:getShipType()) then
					var_39_22 = true
				end

				if table.contains(var_39_24, var_39_11:getTeamType()) then
					var_39_22 = true
				end
			elseif table.contains(var_39_24, var_39_11:getShipType()) then
				var_39_22 = true
			end

			if var_39_22 then
				break
			end
		end

		if not var_39_22 then
			return false
		end
	end

	if var_39_6[1] ~= 0 then
		local var_39_26 = false

		for iter_39_10, iter_39_11 in ipairs(var_39_6) do
			local var_39_27 = arg_39_0.classifyIds[iter_39_11 + 1]

			if arg_39_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
				if arg_39_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
					var_39_26 = var_39_27 == var_0_15 and arg_39_0:ExitSkinExperienceItem(arg_39_1.id)
				else
					var_39_26 = var_39_27 == var_0_13
				end
			elseif var_39_27 == var_0_12 then
				var_39_26 = true
			elseif var_39_27 == var_0_14 and table.contains(arg_39_0.returnSkins, arg_39_1.id) then
				var_39_26 = true
			else
				local var_39_28 = arg_39_0:GetShopTypeIdBySkinId(var_39_8)

				var_39_26 = (var_39_28 == 0 and var_0_16 or var_39_28) == var_39_27
			end

			if var_39_26 then
				break
			end
		end

		if not var_39_26 then
			return false
		end
	end

	if var_39_7[1] ~= 0 then
		local var_39_29 = false
		local var_39_30 = table.contains(arg_39_0.returnSkins, arg_39_1.id)
		local var_39_31 = NewShopSkinCard.GetTagId(arg_39_1, var_39_30)

		if table.keyof(var_39_7, var_39_31) then
			return true
		else
			return false
		end
	end

	return true
end

function var_0_0.ToVShip(arg_40_0, arg_40_1)
	if not arg_40_0.vship then
		arg_40_0.vship = {}

		function arg_40_0.vship.getNation()
			return arg_40_0.vship.config.nationality
		end

		function arg_40_0.vship.getShipType()
			return arg_40_0.vship.config.type
		end

		function arg_40_0.vship.getTeamType()
			return ShipType.GetTeamFromShipType(arg_40_0.vship.config.type)
		end

		function arg_40_0.vship.getRarity()
			return arg_40_0.vship.config.rarity
		end
	end

	arg_40_0.vship.config = arg_40_1

	return arg_40_0.vship
end

function var_0_0.ExitSkinExperienceItem(arg_45_0, arg_45_1)
	if not arg_45_0.cacheSkinExperienceItems then
		arg_45_0.cacheSkinExperienceItems = getProxy(BagProxy):GetSkinExperienceItems()
	end

	return _.any(arg_45_0.cacheSkinExperienceItems, function(arg_46_0)
		return arg_46_0:CanUseForShop(arg_45_1)
	end)
end

function var_0_0.RegisterEvent(arg_47_0)
	arg_47_0:bind(var_0_0.EVT_SHOW_OR_HIDE_PURCHASE_VIEW, function(arg_48_0, arg_48_1)
		arg_47_0:AdjustPainting(arg_48_1)
		setActive(arg_47_0.top, not arg_48_1)
		setActive(arg_47_0.bottom, not arg_48_1)
		setActive(arg_47_0.right, not arg_48_1)

		if arg_47_0.live2dChar then
			arg_47_0.live2dChar:setPurchaseOffset(arg_48_1)
		end

		if arg_47_0.spineChar then
			if arg_48_1 then
				local var_48_0 = pg.ship_skin_template[arg_47_0.skinId].purchase_offset

				if var_48_0 and #var_48_0 >= 3 then
					arg_47_0.spineChar:SetLocalPosition(Vector3(var_48_0[1], var_48_0[2], var_48_0[3]))
				end

				if var_48_0 and #var_48_0 >= 4 then
					arg_47_0.spineChar:SetLocalScale(Vector3(var_48_0[4], var_48_0[4], var_48_0[4]))
				end
			else
				arg_47_0.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
				arg_47_0.spineChar:SetLocalPosition(Vector3(0, 0, 0))
			end
		end

		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI, not arg_48_1)
	end)
	arg_47_0:bind(var_0_0.EVT_ON_PURCHASE, function(arg_49_0, arg_49_1)
		local var_49_0 = arg_47_0:GetObtainBtnState(arg_49_1)

		arg_47_0:OnClickBtn(var_49_0, arg_49_1)
	end)
	onButton(arg_47_0, arg_47_0.changeSkin, function()
		if ShipSkin.IsChangeSkin(arg_47_0.skinId) then
			arg_47_0.changeSkinId = ShipSkin.GetChangeSkinNextId(arg_47_0.skinId)

			arg_47_0:UpdateMainView(arg_47_0.showingCommodity)
		end
	end, SFX_PANEL)
end

function var_0_0.OnInitItem(arg_51_0, arg_51_1)
	local var_51_0 = NewShopSkinCard.New(arg_51_1)

	onButton(arg_51_0, var_51_0._go, function()
		if not var_51_0.commodity then
			return
		end

		for iter_52_0, iter_52_1 in pairs(arg_51_0.cards) do
			iter_52_1:UpdateSelected(false)
		end

		arg_51_0.selectedId = var_51_0.commodity.id

		var_51_0:UpdateSelected(true)
		arg_51_0:UpdateMainView(var_51_0.commodity)
	end, SFX_PANEL)

	arg_51_0.cards[arg_51_1] = var_51_0
end

function var_0_0.OnUpdateItem(arg_53_0, arg_53_1, arg_53_2)
	local var_53_0 = arg_53_0.cards[arg_53_2]

	if not var_53_0 then
		arg_53_0:OnInitItem(arg_53_2)

		var_53_0 = arg_53_0.cards[arg_53_2]
	end

	local var_53_1 = arg_53_0.displays[arg_53_1 + 1]

	if not var_53_1 then
		return
	end

	local var_53_2 = arg_53_0.selectedId == var_53_1.id
	local var_53_3 = table.contains(arg_53_0.returnSkins, var_53_1.id)

	var_53_0:Update(var_53_1, var_53_2, var_53_3)

	if arg_53_0.pendingSelectId and arg_53_0.pendingSelectId == var_53_1.id then
		arg_53_0.pendingSelectId = nil

		triggerButton(var_53_0._go)
	end

	if arg_53_0.triggerFirstCard and arg_53_1 == 0 then
		arg_53_0.triggerFirstCard = false

		triggerButton(var_53_0._go)
	end
end

function var_0_0.UpdateMainView(arg_54_0, arg_54_1)
	arg_54_0.skinId = arg_54_1:getSkinId()

	local var_54_0 = ShipSkin.IsChangeSkin(arg_54_0.skinId)

	setActive(arg_54_0.changeSkin, var_54_0)

	if var_54_0 then
		arg_54_0:FlushChangeSkin(arg_54_1)
	end

	arg_54_0.shipSkin = ShipSkin.New({
		id = arg_54_0.skinId
	})

	arg_54_0:FlushName()
	arg_54_0:FlushPreviewBtn(arg_54_1)
	arg_54_0:FlushTimeLimit(arg_54_1)
	arg_54_0:SwitchPreview(arg_54_1, arg_54_0.isPreviewFurniture)
	arg_54_0:FlushPaintingToggle(arg_54_1)
	arg_54_0:FlushTag()
	arg_54_0:FlushBG(arg_54_1)
	arg_54_0:FlushPainting(arg_54_1)
	arg_54_0:FlushPrice(arg_54_1)
	arg_54_0:FlushObtainBtn(arg_54_1)
	arg_54_0:FlushGifgPackBtn(arg_54_1)
	setActive(arg_54_0.npcFlag, arg_54_0.shipSkin:AvailableForNpc())

	arg_54_0.showingCommodity = arg_54_1
end

function var_0_0.FlushChangeSkin(arg_55_0, arg_55_1)
	local var_55_0 = ShipSkin.GetChangeSkinGroupId(arg_55_0.skinId)
	local var_55_1 = ShipSkin.GetChangeSkinCustomDataId(arg_55_0.skinId, "hide_shop")
	local var_55_2 = pg.gameset.changeskin_switch_block
	local var_55_3 = false
	local var_55_4 = false
	local var_55_5 = arg_55_0.changeSkinToggle:IsAsmrSkin() and true or false

	if var_55_2 and var_55_2.description then
		local var_55_6 = var_55_2.description

		if table.contains(var_55_6, var_55_0) and HXSet.isHx() then
			var_55_4 = true
		end
	end

	if var_55_1 and var_55_1 == 1 then
		var_55_3 = true
	end

	if not arg_55_0.changeSkinId then
		arg_55_0.changeSkinId = arg_55_0.skinId
	elseif ShipSkin.GetChangeSkinGroupId(arg_55_0.changeSkinId) == var_55_0 then
		arg_55_0.skinId = arg_55_0.changeSkinId
	else
		arg_55_0.changeSkinId = arg_55_0.skinId
	end

	arg_55_0.changeSkinToggle:setSkinData(arg_55_0.skinId)

	if var_55_3 or var_55_4 or var_55_5 then
		setActive(arg_55_0.changeSkin, false)
	else
		setActive(arg_55_0.changeSkin, true)
	end
end

function var_0_0.FlushName(arg_56_0)
	local var_56_0 = pg.ship_skin_template[arg_56_0.skinId]

	setScrollText(arg_56_0.skinName, SwitchSpecialChar(var_56_0.name, true))

	if var_56_0.skin_type == ShipSkin.SKIN_TYPE_TB then
		setScrollText(arg_56_0.shipName, NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(arg_56_0.skinId)))
	else
		local var_56_1 = ShipGroup.getDefaultShipConfig(var_56_0.ship_group)

		setScrollText(arg_56_0.shipName, var_56_1.name)
	end
end

function var_0_0.FlushPreviewBtn(arg_57_0, arg_57_1)
	local var_57_0 = Goods.ExistFurniture(arg_57_1.id)

	removeOnButton(arg_57_0.switchPreviewBtn)

	if not var_57_0 and arg_57_0.isPreviewFurniture then
		arg_57_0.isPreviewFurniture = false
	end

	setActive(arg_57_0.switchPreviewBtn, var_57_0)

	if var_57_0 then
		onButton(arg_57_0, arg_57_0.switchPreviewBtn, function()
			arg_57_0.isPreviewFurniture = not arg_57_0.isPreviewFurniture

			arg_57_0:SwitchPreview(arg_57_1, arg_57_0.isPreviewFurniture)
			arg_57_0:FlushPrice(arg_57_1)
			arg_57_0:FlushObtainBtn(arg_57_1)
		end, SFX_PANEL)
	end
end

function var_0_0.SwitchPreview(arg_59_0, arg_59_1, arg_59_2)
	local var_59_0 = arg_59_0.skinId

	if pg.ship_skin_template[var_59_0].skin_type == ShipSkin.SKIN_TYPE_TB then
		setActive(arg_59_0.charContainer, false)

		return
	end

	local var_59_1 = getProxy(PlayerProxy):getRawData().id

	setActive(arg_59_0.charContainer, PlayerPrefs.GetInt("LatestSkinShopLayerSdTg" .. var_59_1, 0) == 1)
	setActive(arg_59_0.charTf, not arg_59_2)
	setActive(arg_59_0.furnitureContainer, arg_59_2)

	if not arg_59_2 then
		local var_59_2 = pg.ship_skin_template[var_59_0]

		arg_59_0:FlushChar(var_59_2.prefab, var_59_2.id)
		GetImageSpriteFromAtlasAsync("qicon/" .. var_59_2.painting, "", arg_59_0.backChara)
	else
		local var_59_3 = Goods.Id2FurnitureId(arg_59_1.id)
		local var_59_4 = Goods.GetFurnitureConfig(arg_59_1.id)

		arg_59_0.interactionPreview:Flush(var_59_0, var_59_3, var_59_4.scale[2] or 1, var_59_4.position[2])
	end
end

function var_0_0.FlushChar(arg_60_0, arg_60_1, arg_60_2)
	if arg_60_0.prefabName and arg_60_0.prefabName == arg_60_1 then
		return
	end

	arg_60_0:ReturnChar()

	arg_60_0.prefabName = arg_60_1

	local var_60_0 = SpineAnimChar.New()

	var_60_0:SetPaint(arg_60_1)
	var_60_0:Load(true, function(arg_61_0)
		if arg_60_0.prefabName ~= arg_60_1 then
			arg_61_0:Dispose()

			return
		end

		arg_60_0.spineChar = arg_61_0

		local var_61_0 = pg.skinshop_spine_scale[arg_60_2]

		if var_61_0 then
			arg_60_0.spineChar:SetLocalScale(Vector3(var_61_0.skinshop_scale, var_61_0.skinshop_scale, 1))
		else
			arg_60_0.spineChar:SetLocalScale(Vector3(0.9, 0.9, 1))
		end

		arg_60_0.spineChar:SetLocalPosition(Vector3(0, 0, 0))
		arg_60_0.spineChar:SetLayer(Layer.UI)
		arg_60_0.spineChar:SetParent(arg_60_0.charTf)
		arg_60_0.spineChar:SetAction("normal", 0)
	end)
end

function var_0_0.ReturnChar(arg_62_0)
	if arg_62_0.spineChar then
		arg_62_0.spineChar:Dispose()

		arg_62_0.spineChar = nil
		arg_62_0.prefabName = nil
	end
end

function var_0_0.ClearCards(arg_63_0)
	if not arg_63_0.cards then
		return
	end

	for iter_63_0, iter_63_1 in pairs(arg_63_0.cards) do
		iter_63_1:Dispose()
	end

	arg_63_0.cards = nil
end

function var_0_0.FlushTimeLimit(arg_64_0, arg_64_1)
	local var_64_0 = arg_64_0.skinId
	local var_64_1 = false
	local var_64_2

	if arg_64_1:IsActivityExtra() and arg_64_1:ShowMaintenanceTime() then
		local var_64_3, var_64_4 = arg_64_1:GetMaintenanceMonthAndDay()

		function var_64_2()
			return i18n("limit_skin_time_before_maintenance", var_64_3, var_64_4)
		end

		var_64_1 = true
	elseif arg_64_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		local var_64_5 = getProxy(ShipSkinProxy):getSkinById(var_64_0)

		var_64_1 = var_64_5 and var_64_5:isExpireType() and not var_64_5:isExpired()

		if var_64_1 then
			function var_64_2()
				return skinTimeStamp(var_64_5:getRemainTime())
			end
		end
	else
		local var_64_6, var_64_7 = pg.TimeMgr.GetInstance():inTime(arg_64_1:getConfig("time"))

		var_64_1 = var_64_7

		if var_64_1 then
			local var_64_8 = pg.TimeMgr.GetInstance():Table2ServerTime(var_64_7)

			function var_64_2()
				return skinCommdityTimeStamp(var_64_8)
			end
		end
	end

	setActive(arg_64_0.top:Find("title/limit_time"), var_64_1)
	arg_64_0:ClearTimer()

	if var_64_1 then
		arg_64_0:AddTimer(var_64_2)
	end
end

function var_0_0.AddTimer(arg_68_0, arg_68_1)
	arg_68_0.timer = Timer.New(function()
		setText(arg_68_0.limitTime, arg_68_1())
	end, 1, -1)

	arg_68_0.timer.func()
	arg_68_0.timer:Start()
end

function var_0_0.ClearTimer(arg_70_0)
	if arg_70_0.timer then
		arg_70_0.timer:Stop()

		arg_70_0.timer = nil
	end
end

function var_0_0.FlushPaintingToggle(arg_71_0, arg_71_1)
	removeOnToggle(arg_71_0.dynamicToggle)
	removeOnToggle(arg_71_0.showBgToggle)

	local var_71_0 = checkABExist("painting/" .. arg_71_0.shipSkin:getConfig("painting") .. "_n")

	if arg_71_0.isToggleShowBg and not var_71_0 then
		triggerToggle(arg_71_0.showBgToggle, false)

		arg_71_0.isToggleShowBg = false
	elseif var_71_0 then
		triggerToggle(arg_71_0.showBgToggle, true)

		arg_71_0.isToggleShowBg = true
	end

	local var_71_1 = arg_71_0.shipSkin:IsSpine() or arg_71_0.shipSkin:IsLive2d() or arg_71_0.shipSkin:IsSpinePlus() or arg_71_0.shipSkin:IsLive2dPlus()
	local var_71_2 = arg_71_0.shipSkin:IsHxDynamicPreview()

	if var_71_1 and not var_71_2 and PlayerPrefs.GetInt("skinShop#l2dPreViewToggle" .. getProxy(PlayerProxy):getRawData().id, 0) == 1 then
		arg_71_0.isToggleDynamic = true
	end

	if var_71_1 then
		local var_71_3 = 0

		if arg_71_0.shipSkin:IsSpine() then
			var_71_3 = 6
		elseif arg_71_0.shipSkin:IsLive2d() then
			var_71_3 = 1
		elseif arg_71_0.shipSkin:IsSpinePlus() then
			var_71_3 = 7
		elseif arg_71_0.shipSkin:IsLive2dPlus() then
			var_71_3 = 9
		end

		LoadImageSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_71_3) .. "_off", arg_71_0.dynamicToggle)
		LoadImageSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_71_3), arg_71_0.dynamicToggle:Find("select"))
	end

	if var_71_2 and arg_71_0.isToggleDynamic then
		triggerToggle(arg_71_0.dynamicToggle, false)

		arg_71_0.isToggleDynamic = false
	end

	if arg_71_0.isToggleDynamic and not var_71_1 then
		triggerToggle(arg_71_0.dynamicToggle, false)

		arg_71_0.isToggleDynamic = false
	elseif arg_71_0.isToggleDynamic and not arg_71_0.dynamicToggle:GetComponent(typeof(Toggle)).isOn then
		if (arg_71_0.shipSkin:IsLive2d() or arg_71_0.shipSkin:IsLive2dPlus()) and Live2dConst.GetLive2DArm32MatchAble() then
			arg_71_0.isToggleDynamic = false

			local var_71_4 = getProxy(PlayerProxy):getRawData().id

			PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_71_4, 0)
			PlayerPrefs.Save()
			triggerToggle(arg_71_0.dynamicToggle, false)
		else
			triggerToggle(arg_71_0.dynamicToggle, true)

			arg_71_0.isToggleDynamic = true
		end
	end

	if var_71_0 then
		onToggle(arg_71_0, arg_71_0.showBgToggle, function(arg_72_0)
			arg_71_0.isToggleShowBg = arg_72_0

			arg_71_0:FlushPainting(arg_71_1)
			arg_71_0:FlushBG(arg_71_1)
		end, SFX_PANEL)
	end

	if arg_71_0.shipSkin:IsSpine() or arg_71_0.shipSkin:IsLive2d() or arg_71_0.shipSkin:IsSpinePlus() or arg_71_0.shipSkin:IsLive2dPlus() then
		onToggle(arg_71_0, arg_71_0.dynamicToggle, function(arg_73_0)
			local var_73_0 = arg_71_0.shipSkin:IsHxDynamicPreview()

			if arg_73_0 and var_73_0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("shop_tag_control_tip"))
				triggerToggle(arg_71_0.dynamicToggle, false)
				setActive(arg_71_0.dynamicResToggle, false)

				return
			end

			if arg_73_0 and Live2dConst.GetLive2DArm32MatchAble() and (arg_71_0.shipSkin:IsLive2d() or arg_71_0.shipSkin:IsLive2dPlus()) then
				Live2dConst.ShowLive2DArm32Tips()
				triggerToggle(arg_71_0.dynamicToggle, false)

				return
			end

			arg_71_0.isToggleDynamic = arg_73_0

			setActive(arg_71_0.showBgToggle, not arg_73_0 and var_71_0)
			arg_71_0:FlushPainting(arg_71_1)
			arg_71_0:FlushDynamicPaintingResState(arg_71_1)
			arg_71_0:RecordFlag(arg_73_0)
		end, SFX_PANEL)
	end

	setActive(arg_71_0.dynamicIcon, true)

	if arg_71_0.isToggleDynamic then
		arg_71_0:FlushDynamicPaintingResState(arg_71_1)
	elseif var_71_2 then
		setActive(arg_71_0.dynamicResToggle, false)
		setActive(arg_71_0.dynamicIcon, false)
	end

	setActive(arg_71_0.dynamicToggle, var_71_1)
	setActive(arg_71_0.showBgToggle, not arg_71_0.isToggleDynamic and var_71_0)
end

function var_0_0.FlushTag(arg_74_0)
	local var_74_0 = arg_74_0.skinId
	local var_74_1 = pg.ship_skin_template[var_74_0]
	local var_74_2 = Clone(var_74_1.tag)
	local var_74_3 = false

	for iter_74_0 = #var_74_2, 1, -1 do
		local var_74_4 = var_74_2[iter_74_0]

		if var_74_4 == 1 or var_74_4 == 6 or var_74_4 == 7 or var_74_4 == 9 then
			local var_74_5 = true

			table.remove(var_74_2, iter_74_0)
		end
	end

	local var_74_6 = checkABExist("painting/" .. arg_74_0.shipSkin:getConfig("painting") .. "_n")

	arg_74_0.tagList:make(function(arg_75_0, arg_75_1, arg_75_2)
		if arg_75_0 == UIItemList.EventUpdate then
			local var_75_0 = var_74_2[arg_75_1 + 1]

			LoadSpriteAsync("SkinIcon", "type_" .. ShipSkin.Tag2Name(var_74_2[arg_75_1 + 1]), function(arg_76_0)
				if arg_74_0.exited then
					return
				end

				arg_75_2:GetComponent(typeof(Image)).sprite = arg_76_0
			end)
		end
	end)
	setActive(arg_74_0.adapt:Find("right/functionsAndTags/tags"), #var_74_2 > 0)
	arg_74_0.tagList:align(#var_74_2)
end

function var_0_0.FlushPainting(arg_77_0, arg_77_1)
	local var_77_0 = arg_77_0:GetPaintingState(arg_77_1)
	local var_77_1 = pg.ship_skin_template[arg_77_0.skinId].painting
	local var_77_2 = ShipSkin.GetChangeSkinData(arg_77_0.skinId) and true or false

	if var_77_0 == var_0_2 and not arg_77_0:ExistL2dRes(var_77_1) or var_77_0 == var_0_3 and not arg_77_0:ExistSpineRes(var_77_1) then
		var_77_0 = var_0_1
	end

	if arg_77_0.paintingState and arg_77_0.paintingState.state == var_77_0 and arg_77_0.paintingState.id == arg_77_1.id and arg_77_0.paintingState.showBg == arg_77_0.isToggleShowBg and arg_77_0.paintingState.purchaseFlag == arg_77_1.buyCount and not var_77_2 then
		return
	end

	arg_77_0:ClearPainting()

	if var_77_0 == var_0_1 then
		arg_77_0:LoadMeshPainting(arg_77_1, arg_77_0.isToggleShowBg)
	elseif var_77_0 == var_0_2 then
		arg_77_0:LoadL2dPainting(arg_77_1)
	elseif var_77_0 == var_0_3 then
		arg_77_0:LoadSpinePainting(arg_77_1)
	end

	arg_77_0.paintingState = {
		state = var_77_0,
		id = arg_77_1.id,
		showBg = arg_77_0.isToggleShowBg,
		purchaseFlag = arg_77_1.buyCount
	}

	arg_77_0:AdjustPainting(false)
end

function var_0_0.ClearPainting(arg_78_0, arg_78_1)
	local var_78_0 = arg_78_0.paintingState

	if not var_78_0 then
		return
	end

	if var_78_0.state == var_0_1 then
		arg_78_0:ClearMeshPainting(arg_78_1)
	elseif var_78_0.state == var_0_2 then
		arg_78_0:ClearL2dPainting(arg_78_1)
	elseif var_78_0.state == var_0_3 then
		arg_78_0:ClearSpinePainting(arg_78_1)
	end

	arg_78_0.paintingState = nil
end

function var_0_0.LoadMeshPainting(arg_79_0, arg_79_1, arg_79_2)
	local var_79_0 = findTF(arg_79_0.paintingTF, "fitter")
	local var_79_1 = GetOrAddComponent(var_79_0, "PaintingScaler")

	var_79_1.FrameName = "chuanwu"
	var_79_1.Tween = 1

	if arg_79_0._paintingManager then
		arg_79_0._paintingManager:SetMeshPaintingFillter("chuanwu")
	end

	local var_79_2 = pg.ship_skin_template[arg_79_0.skinId].painting
	local var_79_3 = var_79_2

	if not arg_79_2 and checkABExist("painting/" .. var_79_2 .. "_n") then
		var_79_2 = var_79_2 .. "_n"
	end

	if not checkABExist("painting/" .. var_79_2) then
		return
	end

	if PLATFORM_CODE == PLATFORM_CH and checkABExist("painting/" .. var_79_2 .. "_shop") then
		var_79_2 = var_79_2 .. "_shop"
	end

	pg.UIMgr.GetInstance():LoadingOn()
	assert(not arg_79_0.requestPaint)

	arg_79_0.requestPaint = arg_79_0._loader:GetPainting(var_79_2, true, function(arg_80_0)
		pg.UIMgr.GetInstance():LoadingOff()
		setParent(arg_80_0, var_79_0, false)
		ShipExpressionHelper.SetExpression(arg_80_0, var_79_3)

		arg_79_0.paintingName = var_79_2

		if arg_79_0.paintingState and arg_79_0.paintingState.id ~= arg_79_1.id then
			arg_79_0:ClearMeshPainting()
		end

		local var_80_0 = arg_80_0.transform:Find("shop_hx")

		arg_79_0:CheckShowShopHx(var_80_0)

		local var_80_1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		local var_80_2 = arg_80_0.transform:Find("shop_hx_ch" .. var_80_1)

		arg_79_0:CheckShowShopHx(var_80_2)

		if arg_79_0._paintingManager then
			arg_79_0._paintingManager:SetOpacityPainting(arg_80_0, var_79_0, PaintingFadeManager.PAINTING_TYPE.MESH)
			arg_79_0._paintingManager:RevertPaintingContainer()
			arg_79_0._paintingManager:SetPaintingAlpha(1)
		end
	end)
end

function var_0_0.ClearMeshPainting(arg_81_0, arg_81_1)
	local function var_81_0()
		local var_82_0 = arg_81_0.paintingTF:Find("fitter")

		if arg_81_0.paintingName and var_82_0.childCount > 0 then
			local var_82_1 = var_82_0:GetChild(0).gameObject.transform:Find("shop_hx")

			arg_81_0:RevertShopHx(var_82_1)
		end

		arg_81_0.paintingName = nil

		if arg_81_0.requestPaint then
			arg_81_0._loader:CancelRequest(arg_81_0.requestPaint)

			arg_81_0.requestPaint = nil
		end
	end

	if arg_81_1 then
		arg_81_0._paintingManager:SetPaintingFadeOut(function()
			var_81_0()
		end)
	else
		arg_81_0._paintingManager:SetPaintingAlpha(0)
		var_81_0()
	end
end

function var_0_0.LoadL2dPainting(arg_84_0, arg_84_1)
	local var_84_0 = arg_84_0.skinId
	local var_84_1 = pg.ship_skin_template[var_84_0].skin_type
	local var_84_2

	if var_84_1 == ShipSkin.SKIN_TYPE_TB then
		var_84_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_84_0))
	else
		local var_84_3 = pg.ship_skin_template[var_84_0].ship_group
		local var_84_4 = ShipGroup.getDefaultShipConfig(var_84_3)

		var_84_2 = Ship.New({
			noChangeSkin = true,
			configId = var_84_4.id,
			skin_id = var_84_0
		})
	end

	local var_84_5 = Live2DPainting.GenerateData({
		ship = var_84_2,
		position = Vector3(0, 0, -1),
		parent = arg_84_0.live2dContainer,
		offset = var_84_2:GetSkinConfig().shop_offset
	})

	var_84_5.shopPreView = true

	pg.UIMgr.GetInstance():LoadingOn()

	arg_84_0.live2dChar = Live2DPainting.New(var_84_5, function(arg_85_0)
		arg_85_0:IgonreReactPos(true)
		arg_84_0:CheckShowShopHxForL2d(arg_85_0, arg_84_1)

		if arg_84_0.paintingState and arg_84_0.paintingState.id ~= arg_84_1.id then
			arg_84_0:ClearL2dPainting()
		end

		arg_85_0:setSortingLayer(LayerWeightConst.L2D_DEFAULT_LAYER)
		pg.UIMgr.GetInstance():LoadingOff()

		if arg_84_0._paintingManager then
			arg_84_0._paintingManager:SetOpacityPainting(arg_85_0:GetLive2dTransform(), arg_84_0.live2dContainer, PaintingFadeManager.PAINTING_TYPE.LIVE2D)
			arg_84_0._paintingManager:SetPaintingFadeIn()
		end
	end)
end

function var_0_0.ClearL2dPainting(arg_86_0, arg_86_1)
	local function var_86_0()
		if arg_86_0.live2dChar then
			arg_86_0:RevertShopHxForL2d(arg_86_0.live2dChar)
			arg_86_0.live2dChar:Dispose()

			arg_86_0.live2dChar = nil
		end
	end

	if arg_86_1 and arg_86_0._paintingManager then
		arg_86_0._paintingManager:SetPaintingFadeOut(var_86_0)
	else
		var_86_0()
	end
end

function var_0_0.LoadSpinePainting(arg_88_0, arg_88_1)
	local var_88_0 = arg_88_0.skinId
	local var_88_1 = pg.ship_skin_template[var_88_0].skin_type
	local var_88_2

	if var_88_1 == ShipSkin.SKIN_TYPE_TB then
		var_88_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_88_0))
	else
		local var_88_3 = pg.ship_skin_template[var_88_0].ship_group
		local var_88_4 = ShipGroup.getDefaultShipConfig(var_88_3)

		var_88_2 = Ship.New({
			noChangeSkin = true,
			configId = var_88_4.id,
			skin_id = var_88_0
		})
	end

	local var_88_5 = SpinePainting.GenerateData({
		ship = var_88_2,
		position = Vector3(0, 0, 0),
		parent = arg_88_0.spTF,
		effectParent = arg_88_0.spBg,
		offset = var_88_2:GetSkinConfig().shop_offset
	})

	pg.UIMgr.GetInstance():LoadingOn()

	arg_88_0.spinePainting = SpinePainting.New(var_88_5, function(arg_89_0)
		arg_89_0:SetShopHx(true)

		if arg_88_0.paintingState and arg_88_0.paintingState.id ~= arg_88_1.id then
			arg_88_0:ClearSpinePainting()
		end

		local var_89_0 = arg_89_0._tf:Find("shop_hx")

		arg_88_0:CheckShowShopHx(var_89_0)

		local var_89_1 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
		local var_89_2 = arg_89_0._tf:Find("shop_hx_ch" .. var_89_1)

		arg_88_0:CheckShowShopHx(var_89_2)
		pg.UIMgr.GetInstance():LoadingOff()

		if arg_88_0._paintingManager then
			arg_88_0._paintingManager:SetOpacityPainting(arg_89_0:GetSpineTransform(), arg_88_0.spTF, PaintingFadeManager.PAINTING_TYPE.SPINE)
			arg_88_0._paintingManager:SetPaintingFadeIn(function()
				arg_89_0:UpdateGraphic()
			end)
		end
	end)
end

function var_0_0.ClearSpinePainting(arg_91_0, arg_91_1)
	local function var_91_0()
		if arg_91_0.spinePainting and arg_91_0.spinePainting._tf then
			local var_92_0 = arg_91_0.spinePainting._tf:Find("shop_hx")

			arg_91_0:RevertShopHx(arg_91_0.shopHx)
			arg_91_0.spinePainting:Dispose()

			arg_91_0.spinePainting = nil
		end
	end

	if arg_91_1 and arg_91_0._paintingManager then
		arg_91_0._paintingManager:SetPaintingFadeOut(var_91_0)
	else
		var_91_0()
	end
end

function var_0_0.CheckShowShopHx(arg_93_0, arg_93_1)
	if IsNil(arg_93_1) then
		return
	end

	setActive(arg_93_1, false)

	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	setActive(arg_93_1, true)
end

function var_0_0.RevertShopHx(arg_94_0, arg_94_1)
	if not IsNil(arg_94_1) then
		setActive(arg_94_1, false)
	end
end

function var_0_0.CheckShowShopHxForL2d(arg_95_0, arg_95_1, arg_95_2)
	if PLATFORM_CODE ~= PLATFORM_CH then
		return
	end

	if not HXSet.isHx() then
		return
	end

	local var_95_0 = 1

	arg_95_1:changeParamaterValue("shop_hx", var_95_0)
end

function var_0_0.RevertShopHxForL2d(arg_96_0, arg_96_1)
	arg_96_1:changeParamaterValue("shop_hx", 0)
end

function var_0_0.AdjustPainting(arg_97_0, arg_97_1)
	local var_97_0 = arg_97_0.paintingTF
	local var_97_1 = pg.ship_skin_newmainui_shift[arg_97_0.skinId]

	if var_97_1 then
		local var_97_2 = var_97_1.skin_shop_shift

		if arg_97_1 then
			var_97_0.anchoredPosition = Vector2(var_97_2[1] - 440, var_97_2[2] + arg_97_0.defaultPaintingPosition.y)
		else
			var_97_0.anchoredPosition = Vector2(var_97_2[1] + arg_97_0.defaultPaintingPosition.x, var_97_2[2] + arg_97_0.defaultPaintingPosition.y)
		end

		local var_97_3 = var_97_2[4]

		var_97_0.localScale = Vector3(var_97_3, var_97_3, 1)
	else
		var_97_0.anchoredPosition = Vector2(arg_97_0.defaultPaintingPosition.x, arg_97_0.defaultPaintingPosition.y)
		var_97_0.localScale = arg_97_0.defaultPaintingScale
	end
end

function var_0_0.FlushBG(arg_98_0, arg_98_1, arg_98_2)
	local var_98_0 = arg_98_0.skinId
	local var_98_1 = pg.ship_skin_template[var_98_0]
	local var_98_2

	if var_98_1.skin_type == ShipSkin.SKIN_TYPE_TB then
		var_98_2 = VirtualEducateCharShip.New(NewEducateHelper.GetSecIdBySkinId(var_98_0))
	else
		local var_98_3 = ShipGroup.getDefaultShipConfig(var_98_1.ship_group)

		var_98_2 = Ship.New({
			id = 999,
			configId = var_98_3.id,
			skin_id = var_98_0
		})
	end

	local var_98_4 = var_98_2:getShipBgPrint(true)
	local var_98_5 = pg.ship_skin_template[var_98_0].painting

	if (arg_98_0.isToggleShowBg or not checkABExist("painting/" .. var_98_5 .. "_n")) and var_98_1.bg_sp ~= "" then
		var_98_4 = var_98_1.bg_sp
	end

	local var_98_6 = var_98_4 ~= var_98_2:rarity2bgPrintForGet()

	if var_98_6 then
		pg.DynamicBgMgr.GetInstance():LoadBg(arg_98_0, var_98_4, arg_98_0.bgs:Find("diffBg"), arg_98_0.bgs:Find("diffBg/bg"), function(arg_99_0)
			if arg_98_2 then
				arg_98_2()
			end
		end, function(arg_100_0)
			if arg_98_2 then
				arg_98_2()
			end
		end)
	else
		pg.DynamicBgMgr.GetInstance():ClearBg(arg_98_0:getUIName())

		if arg_98_2 then
			arg_98_2()
		end
	end

	setActive(arg_98_0.bgs:Find("diffBg"), var_98_6)
	setActive(arg_98_0.bgs:Find("default"), not var_98_6)
end

function var_0_0.FlushDynamicPaintingResState(arg_101_0, arg_101_1)
	if not arg_101_0.isToggleDynamic then
		return
	end

	local var_101_0 = arg_101_0:GetPaintingState(arg_101_1)
	local var_101_1 = false
	local var_101_2 = ""
	local var_101_3 = pg.ship_skin_template[arg_101_0.skinId].painting

	if var_0_2 == var_101_0 then
		var_101_1, var_101_2 = arg_101_0:ExistL2dRes(var_101_3)
	elseif var_0_3 == var_101_0 then
		var_101_1, var_101_2 = arg_101_0:ExistSpineRes(var_101_3)
	end

	setActive(arg_101_0.dynamicResToggle, not var_101_1)
	removeOnButton(arg_101_0.dynamicResToggle)

	if not var_101_1 and var_101_2 ~= "" then
		onButton(arg_101_0, arg_101_0.dynamicResToggle, function()
			arg_101_0:DownloadDynamicPainting(var_101_2, arg_101_1)
		end, SFX_PANEL)
	end
end

function var_0_0.DownloadDynamicPainting(arg_103_0, arg_103_1, arg_103_2)
	local var_103_0 = arg_103_0.skinId

	if arg_103_0.downloads[var_103_0] then
		return
	end

	local var_103_1 = SkinShopDownloadRequest.New()

	arg_103_0.downloads[var_103_0] = var_103_1

	var_103_1:Start(arg_103_1, function(arg_104_0)
		if arg_104_0 and arg_103_0.paintingState and arg_103_0.paintingState.id == arg_103_2.id then
			arg_103_0:FlushPainting(arg_103_2)
			arg_103_0:FlushDynamicPaintingResState(arg_103_2)
		end

		var_103_1:Dispose()

		arg_103_0.downloads[var_103_0] = nil
	end)
end

function var_0_0.GetPaintingState(arg_105_0, arg_105_1)
	if arg_105_0.isToggleDynamic and (arg_105_0.shipSkin:IsLive2d() or arg_105_0.shipSkin:IsLive2dPlus()) then
		return var_0_2
	elseif arg_105_0.isToggleDynamic and (arg_105_0.shipSkin:IsSpine() or arg_105_0.shipSkin:IsSpinePlus()) then
		if arg_105_0.shipSkin:getConfig("spine_use_live2d") == 1 then
			return var_0_2
		end

		return var_0_3
	else
		return var_0_1
	end
end

function var_0_0.ExistL2dRes(arg_106_0, arg_106_1)
	local var_106_0 = "live2d/" .. string.lower(arg_106_1)
	local var_106_1 = HXSet.autoHxShiftPath(var_106_0, nil, true)

	return checkABExist(var_106_1), var_106_1
end

function var_0_0.ExistSpineRes(arg_107_0, arg_107_1)
	local var_107_0 = "SpinePainting/" .. string.lower(arg_107_1)
	local var_107_1 = HXSet.autoHxShiftPath(var_107_0, nil, true)

	return checkABExist(var_107_1), var_107_1
end

function var_0_0.RecordFlag(arg_108_0, arg_108_1)
	local var_108_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("skinShop#l2dPreViewToggle" .. var_108_0, arg_108_1 and 1 or 0)
	PlayerPrefs.Save()
	arg_108_0:emit(LatestSkinShopMediator.ON_RECORD_ANIM_PREVIEW_BTN, arg_108_1)
end

function var_0_0.FlushPrice(arg_109_0, arg_109_1)
	local var_109_0 = arg_109_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit
	local var_109_1 = arg_109_1.type == Goods.TYPE_ACTIVITY or arg_109_1.type == Goods.TYPE_ACTIVITY_EXTRA

	if var_109_0 then
		if arg_109_0.mode == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			arg_109_0:UpdateExperiencePrice4Item(arg_109_1)
		else
			arg_109_0:UpdateExperiencePrice(arg_109_1)
		end
	elseif arg_109_0.isPreviewFurniture then
		arg_109_0:UpdateFurniturePrice(arg_109_1)
	elseif var_109_1 then
		-- block empty
	else
		arg_109_0:UpdateCommodityPrice(arg_109_1)
	end

	local var_109_2 = arg_109_1.type == Goods.TYPE_SKIN

	setActive(arg_109_0.price:Find("timeLimit"), var_109_0 and not var_109_1)
	setActive(arg_109_0.price:Find("normal/consume"), var_109_2 and not var_109_0 and not var_109_1)
end

function var_0_0.UpdateExperiencePrice4Item(arg_110_0, arg_110_1)
	local var_110_0 = arg_110_1:getConfig("resource_num")
	local var_110_1 = getProxy(BagProxy):GetSkinExperienceItems()
	local var_110_2 = _.detect(var_110_1, function(arg_111_0)
		return arg_111_0:CanUseForShop(arg_110_1.id)
	end)
	local var_110_3 = var_110_2 and var_110_2.count or 0
	local var_110_4 = (var_110_3 < var_110_0 and "<color=" .. COLOR_RED .. ">" or "") .. var_110_3 .. (var_110_3 < var_110_0 and "</color>" or "")

	setText(arg_110_0.price:Find("timeLimit/consume/Text"), var_110_4 .. "/" .. var_110_0)
end

function var_0_0.UpdateExperiencePrice(arg_112_0, arg_112_1)
	local var_112_0 = arg_112_1:getConfig("resource_num")
	local var_112_1 = getProxy(PlayerProxy):getRawData():getSkinTicket()
	local var_112_2 = (var_112_1 < var_112_0 and "<color=" .. COLOR_RED .. ">" or "") .. var_112_1 .. (var_112_1 < var_112_0 and "</color>" or "")

	setText(arg_112_0.price:Find("timeLimit/consume/Text"), var_112_2 .. "/" .. var_112_0)
end

function var_0_0.UpdateCommodityPrice(arg_113_0, arg_113_1)
	local var_113_0 = arg_113_1:GetPrice()
	local var_113_1 = arg_113_1:getConfig("resource_num")

	setText(arg_113_0.price:Find("normal/consume/Text"), var_113_0)
	setText(arg_113_0.price:Find("normal/consume/originalprice/Text"), var_113_1)
	setActive(arg_113_0.price:Find("normal/consume/originalprice"), var_113_0 ~= var_113_1)
end

function var_0_0.UpdateFurniturePrice(arg_114_0, arg_114_1)
	local var_114_0 = Goods.Id2FurnitureId(arg_114_1.id)
	local var_114_1 = Furniture.New({
		id = var_114_0
	})
	local var_114_2 = var_114_1:getConfig("gem_price")

	setText(arg_114_0.price:Find("normal/consume/originalprice/Text"), var_114_2)

	local var_114_3 = var_114_1:getPrice(PlayerConst.ResDiamond)

	setText(arg_114_0.price:Find("normal/consume/Text"), var_114_3)
	setActive(arg_114_0.price:Find("normal/consume/originalprice"), var_114_2 ~= var_114_3)
end

local function var_0_21(arg_115_0, arg_115_1)
	if arg_115_0 == var_0_6 or arg_115_0 == var_0_9 or arg_115_0 == var_0_8 then
		return false
	end

	local var_115_0 = arg_115_1:getSkinId()

	return getProxy(ShopsProxy):CanPurchasedByCharge(var_115_0)
end

function var_0_0.UpdateChargeView(arg_116_0, arg_116_1, arg_116_2, arg_116_3)
	local var_116_0 = arg_116_1 == var_0_4
	local var_116_1 = arg_116_0.btnsList[2]

	setActive(var_116_1:Find("buy_charge"), not var_116_0)

	local var_116_2 = pg.pay_data_display[arg_116_3]

	assert(var_116_2, "pay_data_display>>>>>>>>>>>>>" .. arg_116_3)

	local var_116_3 = GetMoneySymbol() .. GetChargePrice(var_116_2.money)

	setText(arg_116_0.btnsList[2]:Find("buy_charge/value"), var_116_3)

	local var_116_4 = var_116_1.parent:Find("consume")
	local var_116_5 = var_116_1.parent:Find("rmb")

	setText(var_116_5:Find("Text"), var_116_3)
	setActive(var_116_5:Find("originalprice"), var_116_2.cash_show > var_116_2.money)
	setText(var_116_5:Find("originalprice/Text"), GetChargePrice(var_116_2.cash_show))

	local var_116_6 = arg_116_2:GetPrice()
	local var_116_7 = arg_116_2:getConfig("resource_num")

	setActive(var_116_4:Find("originalprice"), var_116_6 ~= var_116_7)
	setText(var_116_4:Find("Text"), var_116_6)
	setText(var_116_4:Find("originalprice/Text"), var_116_7)
end

function var_0_0.FlushObtainBtn(arg_117_0, arg_117_1)
	local var_117_0 = arg_117_0:GetObtainBtnState(arg_117_1)
	local var_117_1 = var_0_19(var_117_0)
	local var_117_2, var_117_3 = var_0_21(var_117_0, arg_117_1)

	setActive(arg_117_0.btnsList[1].parent, not var_117_2)
	setActive(arg_117_0.btnsList[2].parent, var_117_2)

	local var_117_4 = var_117_2 and arg_117_0.btnsList[2] or arg_117_0.btnsList[1]

	for iter_117_0 = 0, var_117_4.childCount - 1 do
		local var_117_5 = var_117_4:GetChild(iter_117_0)

		setActive(var_117_5, var_117_5.name == var_117_1)
	end

	if var_117_2 then
		arg_117_0:UpdateChargeView(var_117_0, arg_117_1, var_117_3)
	end

	setActive(arg_117_0.price:Find("btn_charge"), var_117_2 and var_117_0 ~= var_0_4)
	setActive(arg_117_0.price:Find("btn/item"), var_117_0 == var_0_11)
	setActive(arg_117_0.price:Find("btn/tag"), var_117_0 == var_0_11)

	if var_117_0 == var_0_11 then
		arg_117_0:FlushGift(arg_117_1)
	end

	onButton(arg_117_0, arg_117_0.price:Find("btn_charge"), function()
		if not var_117_2 then
			return
		end

		arg_117_0:OpenChargePanel(var_117_3)
	end, SFX_PANEL)
	onButton(arg_117_0, arg_117_0.price:Find("btn"), function()
		local var_119_0 = {}
		local var_119_1 = SkinCouponActivity.StaticEncoreActTip(arg_117_1.id)

		if tobool(var_119_1) then
			table.insert(var_119_0, function(arg_120_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("SkinDiscount_Hint"),
					onYes = function()
						if var_119_1 and not var_119_1:isEnd() then
							arg_117_0:emit(LatestSkinShopMediator.OPEN_ACTIVITY, var_119_1.id)
						end
					end,
					onNo = arg_120_0
				})
			end)
		end

		if arg_117_1:getConfig("genre") == ShopArgs.SkinShop and not arg_117_1:IsItemDiscountType() and #SkinCouponActivity.GetOvercountEncoreActs(arg_117_1.id) > 0 then
			table.insert(var_119_0, function(arg_122_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n("SkinDiscount_Last_Coupon"),
					onYes = arg_122_0
				})
			end)
		end

		seriesAsync(var_119_0, function()
			if var_117_0 == var_0_5 or var_117_0 == var_0_7 or var_117_0 == var_0_11 then
				arg_117_0.purchaseView:ExecuteAction("Show", arg_117_1)
			else
				arg_117_0:OnClickBtn(var_117_0, arg_117_1)
			end
		end)
	end, SFX_PANEL)
end

function var_0_0.OpenChargePanel(arg_124_0, arg_124_1)
	local var_124_0 = Goods.Create({
		shop_id = arg_124_1
	}, Goods.TYPE_CHARGE)

	if ChargeConst.isNeedSetBirth() then
		arg_124_0:emit(LatestSkinShopMediator.OPEN_CHARGE_BIRTHDAY)
	else
		pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = var_124_0.id
		})
	end
end

function var_0_0.GetObtainBtnState(arg_125_0, arg_125_1)
	if arg_125_1:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		return var_0_9
	elseif arg_125_0.isPreviewFurniture then
		if getProxy(DormProxy):getRawData():HasFurniture(Goods.Id2FurnitureId(arg_125_1.id)) then
			return var_0_4
		else
			return var_0_8
		end
	elseif arg_125_1.type == Goods.TYPE_ACTIVITY or arg_125_1.type == Goods.TYPE_ACTIVITY_EXTRA then
		return var_0_6
	elseif arg_125_1.buyCount > 0 then
		return var_0_4
	elseif arg_125_1:isDisCount() and arg_125_1:IsItemDiscountType() then
		return var_0_7
	elseif arg_125_1:CanUseVoucherType() or arg_125_1:ExistExclusiveDiscountItem() or arg_125_1:ExistMeshImageSkinExchangeItem() then
		return var_0_10
	elseif #arg_125_1:GetGiftList() > 0 then
		return var_0_11
	else
		return var_0_5
	end
end

function var_0_0.FlushGift(arg_126_0, arg_126_1)
	local var_126_0 = arg_126_1:GetGiftList()[1]

	updateDrop(arg_126_0.price:Find("btn/item/mask/item"), {
		type = var_126_0.type,
		id = var_126_0.id,
		count = var_126_0.count
	})
end

function var_0_0.OnClickBtn(arg_127_0, arg_127_1, arg_127_2)
	if arg_127_1 == var_0_5 or arg_127_1 == var_0_7 or arg_127_1 == var_0_11 then
		arg_127_0:OnPurchase(arg_127_2)
	elseif arg_127_1 == var_0_10 then
		arg_127_0:OnItemPurchase(arg_127_2)
	elseif arg_127_1 == var_0_6 then
		arg_127_0:OnActivity(arg_127_2)
	elseif arg_127_1 == var_0_8 then
		arg_127_0:OnBackyard(arg_127_2)
	elseif arg_127_1 == var_0_9 then
		if arg_127_0.mode == NewSkinShopScene.MODE_EXPERIENCE_FOR_ITEM then
			arg_127_0:OnExperience4Item(arg_127_2)
		else
			arg_127_0:OnExperience(arg_127_2)
		end
	end
end

function var_0_0.FlushGifgPackBtn(arg_128_0, arg_128_1)
	local var_128_0 = false
	local var_128_1
	local var_128_2
	local var_128_3

	for iter_128_0, iter_128_1 in pairs(arg_128_0.giftSkinCommodities) do
		for iter_128_2, iter_128_3 in ipairs(iter_128_1) do
			if iter_128_3.id == arg_128_1.id then
				var_128_0 = true

				break
			end
		end

		if var_128_0 then
			var_128_1 = arg_128_0.giftPackCommodities[iter_128_0]
			var_128_2 = arg_128_0.giftSkinCommodities[iter_128_0]
			var_128_3 = arg_128_0.giftSkinProbabilitys[iter_128_0]

			break
		end
	end

	if var_128_0 then
		setText(arg_128_0.giftPackBtn:Find("title"), i18n("skinshop_on_sale_tip_2"))
		onButton(arg_128_0, arg_128_0.giftPackBtn, function()
			if not var_128_1:isChargeType() then
				return
			end

			local var_129_0 = var_128_1:GetSkinProbability()
			local var_129_1 = getProxy(ShipSkinProxy):GetProbabilitySkins(var_129_0)

			if #var_129_0 <= 0 or #var_129_0 ~= #var_129_1 then
				arg_128_0:emit(LatestSkinShopMediator.OPEN_SCENE, {
					SCENE.CHARGE,
					{
						wrap = ChargeScene.TYPE_PICK
					}
				})
			else
				arg_128_0:emit(LatestSkinShopMediator.OPEN_GIFT_PACK_LAYER, var_128_1, var_128_2, var_128_3)
			end
		end, SFX_PANEL)
	else
		var_128_0 = getProxy(ActivityProxy):GetFakeGiftPackActivity(arg_128_1)

		if var_128_0 then
			setText(arg_128_0.giftPackBtn:Find("title"), i18n("skinshop_on_sale_tip"))
			onButton(arg_128_0, arg_128_0.giftPackBtn, function()
				arg_128_0:emit(LatestSkinShopMediator.OPEN_GIFT_ACT_LAYER, var_128_0.id)
			end, SFX_PANEL)
		end
	end

	setActive(arg_128_0.giftPackBtn, var_128_0)
end

function var_0_0.SetGiftPackLayer(arg_131_0)
	return
end

function var_0_0.OnPurchase(arg_132_0, arg_132_1)
	if arg_132_1.type ~= Goods.TYPE_SKIN then
		return
	end

	if arg_132_1:isDisCount() and arg_132_1:IsItemDiscountType() then
		arg_132_0:emit(LatestSkinShopMediator.ON_SHOPPING_BY_ACT, arg_132_1.id, 1)
	else
		arg_132_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_132_1.id, 1)
	end
end

function var_0_0.OnItemPurchase(arg_133_0, arg_133_1)
	if arg_133_1.type ~= Goods.TYPE_SKIN then
		return
	end

	local var_133_0 = arg_133_1:GetVoucherIdList()
	local var_133_1 = getProxy(BagProxy):GetExclusiveDiscountItem4Shop(arg_133_1.id)
	local var_133_2 = arg_133_1:GetMeshImageSkinExchangeItems()

	if #var_133_0 <= 0 and #var_133_1 <= 0 and #var_133_2 <= 0 then
		return
	end

	local var_133_3 = {}

	for iter_133_0, iter_133_1 in ipairs(var_133_0) do
		table.insert(var_133_3, iter_133_1)
	end

	for iter_133_2, iter_133_3 in ipairs(var_133_1) do
		table.insert(var_133_3, iter_133_3.id)
	end

	local var_133_4 = {}

	for iter_133_4, iter_133_5 in ipairs(var_133_2) do
		table.insert(var_133_4, iter_133_5.id)
	end

	local var_133_5 = arg_133_0.skinId
	local var_133_6 = pg.ship_skin_template[var_133_5]
	local var_133_7 = SwitchSpecialChar(var_133_6.name, true)

	arg_133_0:ShowVoucherMsgBox(var_133_3, var_133_4, var_133_5, var_133_7, arg_133_1)
end

function var_0_0.ShowVoucherMsgBox(arg_134_0, arg_134_1, arg_134_2, arg_134_3, arg_134_4, arg_134_5)
	if #arg_134_1 <= 0 and #arg_134_2 <= 0 then
		return
	end

	local var_134_0 = {
		itemList = arg_134_1,
		meshImageItemList = arg_134_2,
		skinId = arg_134_3,
		skinName = arg_134_4,
		price = arg_134_5:GetPrice(),
		onYes = function(arg_135_0)
			if arg_135_0 then
				if Item.New({
					id = arg_135_0
				}):IsMeshImageSkinExchangeType() then
					arg_134_0:emit(LatestSkinShopMediator.ON_ITEM_PURCHASE_4_MESHIMAGE, arg_135_0, arg_134_3, arg_134_5.id)
				else
					arg_134_0:emit(LatestSkinShopMediator.ON_ITEM_PURCHASE, arg_135_0, arg_134_5.id)
				end
			else
				arg_134_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_134_5.id, 1)
			end
		end
	}

	if #arg_134_1 > 0 and #arg_134_2 > 0 then
		arg_134_0.voucherMulOpMsgBox:ExecuteAction("Show", var_134_0)
	else
		arg_134_0.voucherMsgBox:ExecuteAction("Show", var_134_0)
	end
end

function var_0_0.OnActivity(arg_136_0, arg_136_1)
	local var_136_0 = arg_136_1:getConfig("time")
	local var_136_1 = arg_136_1:getConfig("activity")
	local var_136_2 = getProxy(ActivityProxy):getActivityById(var_136_1)

	if var_136_1 == 0 and pg.TimeMgr.GetInstance():inTime(var_136_0) or var_136_2 and not var_136_2:isEnd() then
		if arg_136_1.type == Goods.TYPE_ACTIVITY then
			arg_136_0:emit(LatestSkinShopMediator.GO_SHOPS_LAYER, arg_136_1:getConfig("activity"))
		elseif arg_136_1.type == Goods.TYPE_ACTIVITY_EXTRA then
			local var_136_3 = arg_136_1:getConfig("scene")

			if var_136_3 and #var_136_3 > 0 then
				arg_136_0:emit(LatestSkinShopMediator.OPEN_SCENE, var_136_3)
			else
				arg_136_0:emit(LatestSkinShopMediator.OPEN_ACTIVITY, var_136_1)
			end
		end
	else
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))
	end
end

function var_0_0.OnBackyard(arg_137_0, arg_137_1)
	if not pg.SystemOpenMgr.GetInstance():isOpenSystem(getProxy(PlayerProxy):getRawData().level, "BackYardMediator") then
		local var_137_0 = pg.open_systems_limited[1]

		pg.TipsMgr.GetInstance():ShowTips(i18n("no_open_system_tip", var_137_0.name, var_137_0.level))

		return
	end

	arg_137_0:emit(LatestSkinShopMediator.ON_BACKYARD_SHOP)
end

function var_0_0.OnExperience(arg_138_0, arg_138_1)
	local var_138_0 = arg_138_0.skinId
	local var_138_1 = getProxy(ShipSkinProxy):getSkinById(var_138_0)

	if var_138_1 and not var_138_1:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	local var_138_2 = arg_138_1:getConfig("resource_num")
	local var_138_3 = arg_138_1:getConfig("time_second") * var_138_2
	local var_138_4, var_138_5, var_138_6, var_138_7 = pg.TimeMgr.GetInstance():parseTimeFrom(var_138_3)
	local var_138_8 = pg.ship_skin_template[arg_138_0.skinId].name

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", var_138_2, var_138_8, var_138_4, var_138_5),
		onYes = function()
			if getProxy(PlayerProxy):getRawData():getSkinTicket() < var_138_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			arg_138_0:emit(LatestSkinShopMediator.ON_SHOPPING, arg_138_1.id, 1)
		end
	})
end

function var_0_0.OnExperience4Item(arg_140_0, arg_140_1)
	local var_140_0 = arg_140_0.skinId
	local var_140_1 = getProxy(ShipSkinProxy):getSkinById(var_140_0)

	if var_140_1 and not var_140_1:isExpireType() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("already_have_the_skin"))

		return
	end

	local var_140_2 = arg_140_1:getConfig("resource_num")
	local var_140_3 = arg_140_1:getConfig("time_second") * var_140_2
	local var_140_4, var_140_5, var_140_6, var_140_7 = pg.TimeMgr.GetInstance():parseTimeFrom(var_140_3)
	local var_140_8 = pg.ship_skin_template[arg_140_0.skinId].name
	local var_140_9 = getProxy(BagProxy):GetSkinExperienceItems()
	local var_140_10 = _.detect(var_140_9, function(arg_141_0)
		return arg_141_0:CanUseForShop(arg_140_1.id)
	end)

	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("exchange_limit_skin_tip", var_140_2, var_140_8, var_140_4, var_140_5),
		onYes = function()
			if not var_140_10 or var_140_10.count < var_140_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

				return
			end

			arg_140_0:emit(LatestSkinShopMediator.ON_ITEM_EXPERIENCE, var_140_10.id, arg_140_1.id, 1)
		end
	})
end

function var_0_0.SetFilterPanel(arg_143_0)
	local var_143_0 = arg_143_0.filterContent:Find("own/options")
	local var_143_1 = arg_143_0.filterContent:Find("type/options")
	local var_143_2 = arg_143_0.filterContent:Find("shipHave/options")
	local var_143_3 = arg_143_0.filterContent:Find("camp/options")
	local var_143_4 = arg_143_0.filterContent:Find("rarity/options")
	local var_143_5 = arg_143_0.filterContent:Find("shipType/options")
	local var_143_6 = arg_143_0.filterContent:Find("themeType/options")
	local var_143_7 = arg_143_0.filterContent:Find("tag/options")

	arg_143_0:SetOptionList(var_143_3, ShipIndexConst.CampNames, true)
	arg_143_0:SetOptionList(var_143_4, ShipIndexConst.RarityNames, true)
	arg_143_0:SetOptionList(var_143_5, ShipIndexConst.TypeNames, true)
	arg_143_0:SetOptionList(var_143_6, arg_143_0.classifyNames)
	arg_143_0:SetSingleOptions(var_143_0, "ownType")
	arg_143_0:SetMultiOptions(var_143_1, "typeType")
	arg_143_0:SetSingleOptions(var_143_2, "shipHaveType")
	arg_143_0:SetMultiOptions(var_143_3, "campType")
	arg_143_0:SetMultiOptions(var_143_4, "rarityType")
	arg_143_0:SetMultiOptions(var_143_5, "shipType")
	arg_143_0:SetMultiOptions(var_143_6, "themeType")
	arg_143_0:SetMultiOptions(var_143_7, "tagType")
	arg_143_0:HideEmptyOptions()
	onButton(arg_143_0, arg_143_0.filterUI:Find("bg"), function()
		for iter_144_0, iter_144_1 in pairs(arg_143_0.filterValues) do
			arg_143_0.filterValuesTemp[iter_144_0] = Clone(arg_143_0.filterValues[iter_144_0])
		end

		setActive(arg_143_0.filterUI, false)
	end, SFX_PANEL)
	onButton(arg_143_0, arg_143_0.filterUI:Find("panelMask/panel/closeBtn"), function()
		for iter_145_0, iter_145_1 in pairs(arg_143_0.filterValues) do
			arg_143_0.filterValuesTemp[iter_145_0] = Clone(arg_143_0.filterValues[iter_145_0])
		end

		setActive(arg_143_0.filterUI, false)
	end, SFX_PANEL)
	onButton(arg_143_0, arg_143_0.filterUI:Find("panelMask/panel/bottom/ok"), function()
		for iter_146_0, iter_146_1 in pairs(arg_143_0.filterValues) do
			arg_143_0.filterValues[iter_146_0] = Clone(arg_143_0.filterValuesTemp[iter_146_0])
		end

		setActive(arg_143_0.filterUI, false)
		arg_143_0:Refresh(true)
	end, SFX_PANEL)
end

function var_0_0.OpenFilterPanel(arg_147_0)
	setActive(arg_147_0.filterUI, true)

	local var_147_0 = arg_147_0.filterContent:Find("own/options")
	local var_147_1 = arg_147_0.filterContent:Find("type/options")
	local var_147_2 = arg_147_0.filterContent:Find("shipHave/options")
	local var_147_3 = arg_147_0.filterContent:Find("camp/options")
	local var_147_4 = arg_147_0.filterContent:Find("rarity/options")
	local var_147_5 = arg_147_0.filterContent:Find("shipType/options")
	local var_147_6 = arg_147_0.filterContent:Find("themeType/options")
	local var_147_7 = arg_147_0.filterContent:Find("tag/options")

	arg_147_0:SetSingleOptions(var_147_0, "ownType", true)
	arg_147_0:SetMultiOptions(var_147_1, "typeType", true)
	arg_147_0:SetSingleOptions(var_147_2, "shipHaveType", true)
	arg_147_0:SetMultiOptions(var_147_3, "campType", true)
	arg_147_0:SetMultiOptions(var_147_4, "rarityType", true)
	arg_147_0:SetMultiOptions(var_147_5, "shipType", true)
	arg_147_0:SetMultiOptions(var_147_6, "themeType", true)
	arg_147_0:SetMultiOptions(var_147_7, "tagType", true)
end

function var_0_0.SetOptionList(arg_148_0, arg_148_1, arg_148_2, arg_148_3)
	local var_148_0 = UIItemList.New(arg_148_1, arg_148_1:GetChild(0))

	var_148_0:make(function(arg_149_0, arg_149_1, arg_149_2)
		if arg_149_0 == UIItemList.EventUpdate then
			local var_149_0 = arg_148_2[arg_149_1 + 1]

			if arg_148_3 then
				var_149_0 = i18n(var_149_0)
			end

			arg_149_2.name = arg_149_1

			setScrollText(arg_149_2:Find("mask/Text"), var_149_0)
		end
	end)
	var_148_0:align(#arg_148_2)
end

function var_0_0.SetSingleOptions(arg_150_0, arg_150_1, arg_150_2, arg_150_3)
	for iter_150_0 = 0, arg_150_1.childCount - 1 do
		local var_150_0 = arg_150_1:GetChild(iter_150_0)

		arg_150_0:SetOptionSelect(arg_150_1:GetChild(iter_150_0), iter_150_0 == arg_150_0.filterValuesTemp[arg_150_2])

		if not arg_150_3 then
			onButton(arg_150_0, var_150_0, function()
				arg_150_0.filterValuesTemp[arg_150_2] = iter_150_0

				for iter_151_0 = 0, arg_150_1.childCount - 1 do
					arg_150_0:SetOptionSelect(arg_150_1:GetChild(iter_151_0), iter_151_0 == iter_150_0)
				end
			end, SFX_PANEL)
		end
	end
end

function var_0_0.SetMultiOptions(arg_152_0, arg_152_1, arg_152_2, arg_152_3)
	for iter_152_0 = 0, arg_152_1.childCount - 1 do
		local var_152_0 = arg_152_1:GetChild(iter_152_0)

		arg_152_0:SetOptionSelect(arg_152_1:GetChild(iter_152_0), table.contains(arg_152_0.filterValuesTemp[arg_152_2], iter_152_0))

		if not arg_152_3 then
			onButton(arg_152_0, var_152_0, function()
				if iter_152_0 == 0 then
					arg_152_0.filterValuesTemp[arg_152_2] = {
						0
					}

					for iter_153_0 = 0, arg_152_1.childCount - 1 do
						arg_152_0:SetOptionSelect(arg_152_1:GetChild(iter_153_0), iter_153_0 == 0)
					end
				else
					table.removebyvalue(arg_152_0.filterValuesTemp[arg_152_2], 0)

					if table.contains(arg_152_0.filterValuesTemp[arg_152_2], iter_152_0) then
						table.removebyvalue(arg_152_0.filterValuesTemp[arg_152_2], iter_152_0)
					else
						table.insert(arg_152_0.filterValuesTemp[arg_152_2], iter_152_0)
					end

					local var_153_0 = true

					for iter_153_1 = 1, arg_152_1.childCount - 1 do
						if not table.contains(arg_152_0.filterValuesTemp[arg_152_2], iter_153_1) and arg_152_1:GetChild(iter_153_1).gameObject.activeSelf then
							var_153_0 = false

							break
						end
					end

					if #arg_152_0.filterValuesTemp[arg_152_2] == 0 then
						var_153_0 = true
					end

					if var_153_0 and arg_152_2 ~= "tagType" then
						arg_152_0.filterValuesTemp[arg_152_2] = {
							0
						}
					end

					for iter_153_2 = 0, arg_152_1.childCount - 1 do
						arg_152_0:SetOptionSelect(arg_152_1:GetChild(iter_153_2), table.contains(arg_152_0.filterValuesTemp[arg_152_2], iter_153_2))
					end
				end
			end, SFX_PANEL)
		end
	end
end

function var_0_0.SetOptionSelect(arg_154_0, arg_154_1, arg_154_2)
	setActive(arg_154_1:Find("selectedFrame"), arg_154_2)

	local var_154_0

	if IsNil(arg_154_1:Find("Text")) then
		var_154_0 = arg_154_1:Find("mask/Text"):GetComponent(typeof(Text))
	else
		var_154_0 = arg_154_1:Find("Text"):GetComponent(typeof(Text))
	end

	if arg_154_2 then
		var_154_0.color = Color.New(1, 1, 1, 1)
	else
		var_154_0.color = Color.New(0, 0, 0, 0.5)
	end
end

function var_0_0.HideEmptyOptions(arg_155_0, arg_155_1, arg_155_2)
	local var_155_0 = {
		typeType = {
			0
		},
		shipHaveType = {
			0
		},
		campType = {
			0
		},
		rarityType = {
			0
		},
		shipType = {
			0
		},
		tagType = {
			0
		}
	}

	for iter_155_0, iter_155_1 in ipairs(arg_155_0.commodities) do
		local var_155_1 = iter_155_1:getSkinId()
		local var_155_2 = ShipSkin.New({
			id = var_155_1
		})
		local var_155_3 = arg_155_0:GetSkinType(var_155_2)

		for iter_155_2, iter_155_3 in ipairs(var_155_3) do
			if not table.keyof(var_155_0.typeType, iter_155_3) then
				table.insert(var_155_0.typeType, iter_155_3)
			end
		end

		local var_155_4 = arg_155_0:GetShipHave(var_155_2)

		if not table.keyof(var_155_0.shipHaveType, var_155_4) then
			table.insert(var_155_0.shipHaveType, var_155_4)
		end

		local var_155_5 = arg_155_0:GetCampType(var_155_2)

		if not table.keyof(var_155_0.campType, var_155_5) then
			table.insert(var_155_0.campType, var_155_5)
		end

		local var_155_6 = arg_155_0:GetRarityType(var_155_2)

		if not table.keyof(var_155_0.rarityType, var_155_6) then
			table.insert(var_155_0.rarityType, var_155_6)
		end

		local var_155_7 = arg_155_0:GetShipType(var_155_2)

		if not table.keyof(var_155_0.shipType, var_155_7) then
			table.insert(var_155_0.shipType, var_155_7)
		end

		local var_155_8 = arg_155_0:GetTagType(iter_155_1)

		if not table.keyof(var_155_0.tagType, var_155_8) then
			table.insert(var_155_0.tagType, var_155_8)
		end
	end

	for iter_155_4, iter_155_5 in pairs(var_155_0) do
		table.sort(iter_155_5, function(arg_156_0, arg_156_1)
			return arg_156_0 < arg_156_1
		end)
	end

	for iter_155_6 = 1, arg_155_0.uiTypeOptions.childCount - 1 do
		setActive(arg_155_0.uiTypeOptions:GetChild(iter_155_6), table.contains(var_155_0.typeType, iter_155_6))
	end

	for iter_155_7 = 1, arg_155_0.uiShipHaveOptions.childCount - 1 do
		setActive(arg_155_0.uiShipHaveOptions:GetChild(iter_155_7), table.contains(var_155_0.shipHaveType, iter_155_7))
	end

	for iter_155_8 = 1, arg_155_0.uiCampOptions.childCount - 1 do
		setActive(arg_155_0.uiCampOptions:GetChild(iter_155_8), table.contains(var_155_0.campType, iter_155_8))
	end

	for iter_155_9 = 1, arg_155_0.uiRrarityOptions.childCount - 1 do
		setActive(arg_155_0.uiRrarityOptions:GetChild(iter_155_9), table.contains(var_155_0.rarityType, iter_155_9))
	end

	for iter_155_10 = 1, arg_155_0.uiShipTypeOptions.childCount - 1 do
		setActive(arg_155_0.uiShipTypeOptions:GetChild(iter_155_10), table.contains(var_155_0.shipType, iter_155_10))
	end

	for iter_155_11 = 1, arg_155_0.uiTagTypeOptions.childCount - 1 do
		setActive(arg_155_0.uiTagTypeOptions:GetChild(iter_155_11), table.contains(var_155_0.tagType, iter_155_11))
	end
end

function var_0_0.GetSkinType(arg_157_0, arg_157_1)
	local var_157_0 = {}

	if arg_157_1:IsLive2d() or arg_157_1:IsLive2dPlus() then
		table.insert(var_157_0, 1)
	end

	if not arg_157_1:IsLive2d() and not arg_157_1:IsLive2dPlus() and not arg_157_1:IsSpine() and not arg_157_1:IsSpinePlus() then
		table.insert(var_157_0, 2)
	end

	if arg_157_1:IsSpine() or arg_157_1:IsSpinePlus() then
		table.insert(var_157_0, 3)
	end

	if arg_157_1:IsBG() then
		table.insert(var_157_0, 4)
	end

	if arg_157_1:IsDbg() then
		table.insert(var_157_0, 5)
	end

	if arg_157_1:isBgm() then
		table.insert(var_157_0, 6)
	end

	return var_157_0
end

function var_0_0.GetShipHave(arg_158_0, arg_158_1)
	if arg_158_1:CantUse() then
		return 2
	else
		return 1
	end
end

function var_0_0.GetCampType(arg_159_0, arg_159_1)
	local var_159_0 = arg_159_1:GetDefaultShipConfig()

	if not var_159_0 then
		return 0
	end

	local var_159_1 = arg_159_0:ToVShip(var_159_0):getNation()
	local var_159_2 = ShipIndexCfg.camp

	for iter_159_0, iter_159_1 in ipairs(var_159_2) do
		for iter_159_2, iter_159_3 in ipairs(iter_159_1.types) do
			if iter_159_3 == Nation.LINK then
				if var_159_1 >= Nation.LINK then
					return iter_159_0 - 1
				end
			elseif var_159_1 == iter_159_3 then
				return iter_159_0 - 1
			end
		end
	end

	return 0
end

function var_0_0.GetRarityType(arg_160_0, arg_160_1)
	local var_160_0 = arg_160_1:GetDefaultShipConfig()

	if not var_160_0 then
		return 0
	end

	local var_160_1 = arg_160_0:ToVShip(var_160_0):getRarity()
	local var_160_2 = ShipIndexCfg.rarity

	for iter_160_0, iter_160_1 in ipairs(var_160_2) do
		if table.contains(iter_160_1.types, var_160_1) then
			return iter_160_0 - 1
		end
	end

	return 0
end

function var_0_0.GetShipType(arg_161_0, arg_161_1)
	local var_161_0 = arg_161_1:GetDefaultShipConfig()

	if not var_161_0 then
		return 0
	end

	local var_161_1 = arg_161_0:ToVShip(var_161_0):getShipType()
	local var_161_2 = ShipIndexCfg.type

	for iter_161_0, iter_161_1 in ipairs(var_161_2) do
		for iter_161_2, iter_161_3 in pairs(iter_161_1) do
			if table.keyof(iter_161_3, var_161_1) then
				return iter_161_0 - 1
			end
		end
	end

	return 0
end

function var_0_0.GetTagType(arg_162_0, arg_162_1)
	local var_162_0 = table.contains(arg_162_0.returnSkins, arg_162_1.id)
	local var_162_1 = NewShopSkinCard.GetTagId(arg_162_1, var_162_0)

	if var_162_1 > 0 then
		return var_162_1
	else
		return 0
	end
end

function var_0_0.GetSkinClassify(arg_163_0)
	arg_163_0.classifyIds = {}
	arg_163_0.classifyNames = {}

	local var_163_0 = {}
	local var_163_1 = {}

	for iter_163_0, iter_163_1 in ipairs(arg_163_0.commodities) do
		local var_163_2 = arg_163_0:GetShopTypeIdBySkinId(iter_163_1:getSkinId())
		local var_163_3 = var_163_2 == 0 and var_0_16 or var_163_2

		var_163_1[var_163_3] = (var_163_1[var_163_3] or 0) + 1
	end

	local var_163_4 = {}

	for iter_163_2, iter_163_3 in ipairs(arg_163_0.returnSkins) do
		var_163_4[iter_163_3] = true
	end

	if underscore.any(arg_163_0.commodities, function(arg_164_0)
		return var_163_4[arg_164_0.id]
	end) then
		table.insert(var_163_0, var_0_14)
	end

	for iter_163_4, iter_163_5 in ipairs(pg.skin_page_template.all) do
		if iter_163_5 ~= var_0_17 and iter_163_5 ~= var_0_18 and (var_163_1[iter_163_5] or 0) > 0 then
			table.insert(var_163_0, iter_163_5)
		end
	end

	if arg_163_0.mode == var_0_0.MODE_EXPERIENCE then
		table.insert(var_163_0, 1, var_0_13)
	end

	if arg_163_0.mode == var_0_0.MODE_EXPERIENCE_FOR_ITEM then
		table.insert(var_163_0, 1, var_0_15)
	end

	table.insert(var_163_0, 1, var_0_12)

	arg_163_0.classifyIds = var_163_0

	for iter_163_6, iter_163_7 in ipairs(arg_163_0.classifyIds) do
		if iter_163_7 == var_0_12 then
			table.insert(arg_163_0.classifyNames, i18n("shop_filter_all"))
		elseif iter_163_7 == var_0_13 or iter_163_7 == var_0_15 then
			table.insert(arg_163_0.classifyNames, i18n("shop_filter_trial"))
		elseif iter_163_7 == var_0_14 then
			table.insert(arg_163_0.classifyNames, i18n("shop_filter_retro"))
		else
			table.insert(arg_163_0.classifyNames, pg.skin_page_template[iter_163_7].name)
		end
	end
end

function var_0_0.GetShopTypeIdBySkinId(arg_165_0, arg_165_1)
	local var_165_0 = pg.ship_skin_template.get_id_list_by_shop_type_id

	if not arg_165_0.shopTypeIdList then
		arg_165_0.shopTypeIdList = {}
	end

	if arg_165_0.shopTypeIdList[arg_165_1] then
		return arg_165_0.shopTypeIdList[arg_165_1]
	end

	for iter_165_0, iter_165_1 in pairs(var_165_0) do
		for iter_165_2, iter_165_3 in ipairs(iter_165_1) do
			arg_165_0.shopTypeIdList[iter_165_3] = iter_165_0

			if iter_165_3 == arg_165_1 then
				return iter_165_0
			end
		end
	end
end

function var_0_0.OnShopping(arg_166_0, arg_166_1)
	if not arg_166_0.showingCommodity then
		return
	end

	if arg_166_0.purchaseView and arg_166_0.purchaseView:GetLoaded() then
		arg_166_0.purchaseView:Hide()
	end

	if arg_166_0.showingCommodity.id == arg_166_1 then
		arg_166_0.pendingSelectId = arg_166_0:GetNextCommodityIndex(arg_166_1)

		arg_166_0:GetAllCommodities()
		arg_166_0:Refresh(false)
	end
end

function var_0_0.OnFurnitureUpdate(arg_167_0, arg_167_1)
	if not arg_167_0.showingCommodity then
		return
	end

	local var_167_0 = arg_167_0.showingCommodity.id

	if Goods.ExistFurniture(var_167_0) and Goods.Id2FurnitureId(var_167_0) == arg_167_1 then
		arg_167_0:GetAllCommodities()
		arg_167_0:Refresh(true)
	end
end

function var_0_0.CheckDownloadSkinList(arg_168_0, arg_168_1)
	local var_168_0 = {}

	if not arg_168_0.commodities then
		arg_168_0.commodities = {}
	end

	for iter_168_0, iter_168_1 in ipairs(arg_168_0.commodities) do
		PaintingGroupConst.AddPaintingNameBySkinID(var_168_0, iter_168_1:getSkinId())
	end

	local var_168_1 = {
		showMask = true,
		isShowBox = true,
		paintingNameList = var_168_0,
		finishFunc = arg_168_1
	}

	PaintingGroupConst.PaintingDownload(var_168_1)
end

function var_0_0.willExit(arg_169_0)
	arg_169_0:ClearCards()

	arg_169_0.spriteCache = nil

	ClearLScrollrect(arg_169_0.scrollrect)
	pg.DynamicBgMgr.GetInstance():ClearBg(arg_169_0:getUIName())

	if arg_169_0.live2dChar then
		arg_169_0.live2dChar:Dispose()

		arg_169_0.live2dChar = nil
	end

	if arg_169_0.voucherMsgBox then
		arg_169_0.voucherMsgBox:Destroy()

		arg_169_0.voucherMsgBox = nil
	end

	if arg_169_0.voucherMulOpMsgBox then
		arg_169_0.voucherMulOpMsgBox:Destroy()

		arg_169_0.voucherMulOpMsgBox = nil
	end

	if arg_169_0.skinCouponMultiMsgBox then
		arg_169_0.skinCouponMultiMsgBox:Destroy()

		arg_169_0.skinCouponMultiMsgBox = nil
	end

	if arg_169_0.purchaseView then
		arg_169_0.purchaseView:Destroy()

		arg_169_0.purchaseView = nil
	end

	for iter_169_0, iter_169_1 in pairs(arg_169_0.downloads) do
		iter_169_1:Dispose()
	end

	arg_169_0.downloads = {}

	arg_169_0:ClearPainting()

	if arg_169_0._paintingManager then
		arg_169_0._paintingManager:Dispose()
	end

	if arg_169_0.interactionPreview then
		arg_169_0.interactionPreview:Dispose()

		arg_169_0.interactionPreview = nil
	end

	arg_169_0:disposeEvent()
	arg_169_0:ClearTimer()
	arg_169_0:ReturnChar()
	arg_169_0:UnOverlay()
end

function var_0_0.GetNextCommodityIndex(arg_170_0, arg_170_1)
	for iter_170_0, iter_170_1 in ipairs(arg_170_0.displays) do
		if iter_170_1.id == arg_170_1 then
			if iter_170_0 == #arg_170_0.displays then
				return arg_170_1
			end

			return arg_170_0.displays[iter_170_0 + 1].id
		end
	end
end

function var_0_0.onBackPressed(arg_171_0)
	pg.m02:sendNotification(NewShopMainScene.CLOSE_VIEW)
end

return var_0_0
