local var_0_0 = class("PlayerResUI", pm.Mediator)

var_0_0.GO_MALL = "PlayerResUI:GO_MALL"
var_0_0.CHANGE_TOUCH_ABLE = "PlayerResUI:CHANGE_TOUCH_ABLE"
var_0_0.HIDE = "PlayerResUI:HIDE"
var_0_0.SHOW = "PlayerResUI:SHOW"

local var_0_1 = 1
local var_0_2 = 2
local var_0_3 = 3
local var_0_4 = 4

var_0_0.TYPE_OIL = 2
var_0_0.TYPE_GOLD = 4
var_0_0.TYPE_GEM = 8
var_0_0.TYPE_ALL = bit.bor(2, 4, 8)
var_0_0.DEFAULT_MODE = {
	showType = var_0_0.TYPE_ALL
}

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0)
	var_0_0.super.Ctor(arg_2_0)
	pg.DelegateInfo.New(arg_2_0)
	pg.m02:registerMediator(arg_2_0)

	arg_2_0.state = var_0_1
	arg_2_0.settingsDic = {}
	arg_2_0.settingsStack = {}
end

function var_0_0.GetPlayer(arg_3_0)
	return getProxy(PlayerProxy):getRawData()
end

function var_0_0.IsLoaded(arg_4_0)
	return arg_4_0.state > var_0_2
end

function var_0_0.IsEnable(arg_5_0)
	return arg_5_0.state == var_0_4
end

function var_0_0.Load(arg_6_0, arg_6_1)
	if arg_6_0.state ~= var_0_1 then
		return
	end

	arg_6_0.state = var_0_2
	arg_6_0.requestUI = arg_6_0:GetLoader():GetPrefab("ui/ResPanel", "", true, arg_6_1)
end

function var_0_0.Init(arg_7_0, arg_7_1)
	arg_7_0._go = arg_7_1
	arg_7_0.oilAddBtn = findTF(arg_7_0._go, "oil")
	arg_7_0.goldAddBtn = findTF(arg_7_0._go, "gold")
	arg_7_0.gemAddBtn = findTF(arg_7_0._go, "gem")
	arg_7_0.goldMax = findTF(arg_7_0._go, "gold/gold_max_value"):GetComponent(typeof(Text))
	arg_7_0.goldValue = findTF(arg_7_0._go, "gold/gold_value"):GetComponent(typeof(Text))
	arg_7_0.oilMax = findTF(arg_7_0._go, "oil/oil_max_value"):GetComponent(typeof(Text))
	arg_7_0.oilValue = findTF(arg_7_0._go, "oil/oil_value"):GetComponent(typeof(Text))
	arg_7_0.gemValue = findTF(arg_7_0._go, "gem/gem_value"):GetComponent(typeof(Text))
	arg_7_0.animation = arg_7_0._go:GetComponent(typeof(Animation))
	arg_7_0.gemPos = arg_7_0.gemAddBtn.anchoredPosition
	arg_7_0.oilPos = arg_7_0.oilAddBtn.anchoredPosition
	arg_7_0.foldableHelper = MainFoldableHelper.New(arg_7_0._go.transform, Vector2(0, 1))

	onButton(arg_7_0, arg_7_0.goldAddBtn, function()
		arg_7_0:ClickGold()
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.oilAddBtn, function()
		arg_7_0:ClickOil()
	end, SFX_PANEL)
	onButton(arg_7_0, arg_7_0.gemAddBtn, function()
		arg_7_0:ClickGem()
	end, SFX_PANEL)

	arg_7_0.position = tf(arg_7_0._go).anchoredPosition

	setActive(arg_7_0._go, true)
end

function var_0_0.SetSettings(arg_11_0, arg_11_1, arg_11_2)
	arg_11_0.settingsDic[arg_11_1] = arg_11_2

	arg_11_0:Reflush()
end

function var_0_0.RemoveSettings(arg_12_0, arg_12_1)
	arg_12_0.settingsDic[arg_12_1] = nil

	arg_12_0:Reflush()
end

function var_0_0.GetWeight(arg_13_0, arg_13_1)
	return pg.LayerWeightMgr.GetInstance().groupWeightDic[arg_13_1]
end

function var_0_0.Reflush(arg_14_0)
	local var_14_0

	for iter_14_0, iter_14_1 in pairs(arg_14_0.settingsDic) do
		if not var_14_0 or arg_14_0:GetWeight(var_14_0) < arg_14_0:GetWeight(iter_14_0) then
			var_14_0 = iter_14_0
		end
	end

	if (var_14_0 and arg_14_0.settingsDic[var_14_0] or nil) ~= arg_14_0.topSettings then
		arg_14_0.topSettings = var_14_0 and arg_14_0.settingsDic[var_14_0] or nil

		if arg_14_0.topSettings then
			arg_14_0:Enable(arg_14_0.topSettings)
		else
			arg_14_0:Disable()
		end
	end
end

function var_0_0.Enable(arg_15_0, arg_15_1)
	if not arg_15_0:IsLoaded() then
		arg_15_0:Load(function(arg_16_0)
			arg_15_0._tf = arg_16_0.transform
			arg_15_0.state = var_0_4

			arg_15_0:Init(arg_15_0._tf:Find("frame").gameObject)
			arg_15_0:CustomSetting(arg_15_1)
			arg_15_0:Flush()
		end)
	elseif arg_15_0.state == var_0_4 then
		arg_15_0:CustomSetting(arg_15_1)
	else
		arg_15_0.state = var_0_4

		arg_15_0:CustomSetting(arg_15_1)
		setActive(arg_15_0._go, true)

		if arg_15_0:IsDirty() then
			arg_15_0:Flush()
		end
	end
end

function var_0_0.Disable(arg_17_0)
	if pg.goldExchangeMgr then
		pg.goldExchangeMgr:exit()

		pg.goldExchangeMgr = nil
	end

	if arg_17_0:IsLoaded() then
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_17_0._tf)
		setActive(arg_17_0._go, false)

		arg_17_0.state = var_0_3
	end
end

function var_0_0.CustomSetting(arg_18_0, arg_18_1)
	local var_18_0 = arg_18_1.showType

	setActive(arg_18_0.oilAddBtn, bit.band(var_18_0, var_0_0.TYPE_OIL) > 0)
	setActive(arg_18_0.goldAddBtn, bit.band(var_18_0, var_0_0.TYPE_GOLD) > 0)
	setActive(arg_18_0.gemAddBtn, bit.band(var_18_0, var_0_0.TYPE_GEM) > 0)

	if arg_18_1.anim then
		arg_18_0:DoAnimation()
	end

	local var_18_1 = arg_18_1.gemOffsetX or 0

	arg_18_0.gemAddBtn.anchoredPosition3D = Vector3(arg_18_0.gemPos.x + var_18_1, arg_18_0.gemPos.y, 1)
	arg_18_0.oilAddBtn.anchoredPosition3D = Vector3(arg_18_0.oilPos.x + var_18_1, arg_18_0.oilPos.y, 1)

	pg.UIMgr.GetInstance():OverlayPanel(arg_18_0._tf, {
		groupName = arg_18_1.groupName,
		groupDelta = arg_18_1.groupDelta
	})
end

function var_0_0.DoAnimation(arg_19_0)
	arg_19_0.foldableHelper:Fold(true, 0)
	arg_19_0.foldableHelper:Fold(false, 0.5)
end

function var_0_0.ClickGem(arg_20_0)
	local var_20_0 = arg_20_0:GetPlayer()

	local function var_20_1()
		if not pg.m02:hasMediator(NewShopMainMediator.__cname) then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.CHARGE, {
				wrap = ChargeScene.TYPE_DIAMOND
			})
		else
			pg.m02:sendNotification(var_0_0.GO_MALL)
		end
	end

	if PLATFORM_CODE == PLATFORM_JP then
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			fontSize = 23,
			yesText = "text_buy",
			content = i18n("word_diamond_tip", var_20_0:getFreeGem(), var_20_0:getChargeGem(), var_20_0:getTotalGem()),
			onYes = var_20_1,
			alignment = TextAnchor.UpperLeft
		})
	else
		var_20_1()
	end
end

function var_0_0.ClickGold(arg_22_0)
	if not pg.goldExchangeMgr then
		pg.goldExchangeMgr = GoldExchangeView.New()
	end
end

function var_0_0.ClickOil(arg_23_0)
	local var_23_0 = arg_23_0:GetPlayer()
	local var_23_1 = ShoppingStreet.getRiseShopId(ShopArgs.BuyOil, var_23_0.buyOilCount)

	if not var_23_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_today_buy_limit"))

		return
	end

	local var_23_2 = ShopConst.GetShopConfig(var_23_1)
	local var_23_3 = var_23_2.num

	if var_23_2.num == -1 and var_23_2.genre == ShopArgs.BuyOil then
		var_23_3 = ShopArgs.getOilByLevel(var_23_0.level)
	end

	if pg.gameset.buy_oil_limit.key_value > var_23_0.buyOilCount then
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_SINGLE_ITEM,
			windowSize = {
				y = 570
			},
			content = i18n("oil_buy_tip", var_23_2.resource_num, var_23_3, var_23_0.buyOilCount),
			drop = {
				id = 2,
				type = DROP_TYPE_RESOURCE,
				count = var_23_3
			},
			onYes = function()
				pg.m02:sendNotification(GAME.SHOPPING, {
					isQuickShopping = true,
					count = 1,
					id = var_23_1
				})
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_PAY_OIL)
			end
		})
	else
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("help_oil_buy_limit"),
			custom = {
				{
					text = "text_iknow",
					sound = SFX_CANCEL
				}
			}
		})
	end
end

function var_0_0.Flush(arg_25_0)
	local var_25_0 = arg_25_0:GetPlayer()

	var_0_0.StaticFlush(var_25_0, arg_25_0.goldMax, arg_25_0.goldValue, arg_25_0.oilMax, arg_25_0.oilValue, arg_25_0.gemValue)
	arg_25_0:SetDirty(false)
end

function var_0_0.StaticFlush(arg_26_0, arg_26_1, arg_26_2, arg_26_3, arg_26_4, arg_26_5)
	local var_26_0 = arg_26_0:getLevelMaxGold()
	local var_26_1 = arg_26_0:getLevelMaxOil()

	arg_26_1.text = "MAX: " .. var_26_0
	arg_26_2.text = arg_26_0.gold
	arg_26_3.text = "MAX: " .. var_26_1
	arg_26_4.text = arg_26_0.oil
	arg_26_5.text = arg_26_0:getTotalGem()
end

function var_0_0.Dispose(arg_27_0)
	pg.DelegateInfo.Dispose(arg_27_0)
	arg_27_0:Disable()
	pg.m02:removeMediator(arg_27_0.__cname)

	if arg_27_0.requestUI then
		arg_27_0:GetLoader():CancelRequest(arg_27_0.requestUI)

		arg_27_0.requestUI = nil
	end

	arg_27_0.state = var_0_1
end

function var_0_0.SetDirty(arg_28_0, arg_28_1)
	arg_28_0.dirty = arg_28_1
end

function var_0_0.IsDirty(arg_29_0)
	return arg_29_0.dirty
end

function var_0_0.Fold(arg_30_0, arg_30_1, arg_30_2)
	if not arg_30_0:IsLoaded() then
		return
	end

	arg_30_0.foldableHelper:Fold(arg_30_1, arg_30_2)
end

function var_0_0.listNotificationInterests(arg_31_0)
	return {
		PlayerProxy.UPDATED,
		GAME.GUILD_GET_USER_INFO_DONE,
		GAME.GET_PUBLIC_GUILD_USER_DATA_DONE,
		PlayerResUI.CHANGE_TOUCH_ABLE,
		var_0_0.HIDE,
		var_0_0.SHOW
	}
end

function var_0_0.handleNotification(arg_32_0, arg_32_1)
	local var_32_0 = arg_32_1:getName()

	if var_32_0 == PlayerResUI.CHANGE_TOUCH_ABLE then
		local var_32_1 = arg_32_1:getBody()
		local var_32_2 = GetComponent(tf(arg_32_0._go), typeof(CanvasGroup))

		var_32_2.interactable = var_32_1
		var_32_2.blocksRaycasts = var_32_1

		return
	end

	arg_32_0:updateResPanel(var_32_0)
end

function var_0_0.updateResPanel(arg_33_0, arg_33_1)
	if not arg_33_0:IsEnable() then
		arg_33_0:SetDirty(true)

		return
	end

	if arg_33_1 == PlayerProxy.UPDATED or arg_33_1 == GAME.GUILD_GET_USER_INFO_DONE or arg_33_1 == GAME.GET_PUBLIC_GUILD_USER_DATA_DONE then
		arg_33_0:Flush()
	end
end

function var_0_0.checkBackPressed(arg_34_0)
	if pg.goldExchangeMgr then
		pg.goldExchangeMgr:exit()

		pg.goldExchangeMgr = nil

		return true
	else
		return false
	end
end

return var_0_0
