local var_0_0 = class("CgSkinShopLayer", import("...base.BaseUI"))
local var_0_1 = 2
local var_0_2 = 1
local var_0_3 = 2
local var_0_4 = {
	["2"] = "spine"
}

function var_0_0.getResource(arg_1_0)
	if not arg_1_0.commodities or #arg_1_0.commodities == 0 then
		arg_1_0:GetAllCommodities()
	end

	local var_1_0 = {}
	local var_1_1 = {}

	for iter_1_0, iter_1_1 in ipairs(arg_1_0.commodities) do
		local var_1_2 = iter_1_1:GetResource()

		for iter_1_2, iter_1_3 in ipairs(var_1_2) do
			table.insert(var_1_0, iter_1_3)
		end
	end

	return ResPathSupport.UniqueLuaArr(ResPathSupport.MergeLuaArr(var_0_0.super.getResource(arg_1_0), var_1_1, var_1_0))
end

function var_0_0.getUIName(arg_2_0)
	return "CgSkinShopUI"
end

function var_0_0.init(arg_3_0)
	arg_3_0:GetAllCommodities()
end

function var_0_0.didEnter(arg_4_0)
	arg_4_0.charContainer = arg_4_0._tf:Find("charContainer")
	arg_4_0.paintingTF = arg_4_0._tf:Find("painting/paint")
	arg_4_0.adapt = arg_4_0._tf:Find("adapt")
	arg_4_0.top = arg_4_0.adapt:Find("top")
	arg_4_0.bottom = arg_4_0.adapt:Find("bottom")
	arg_4_0.limitTimeTf = arg_4_0.adapt:Find("top/title/limit_time/Text")
	arg_4_0.scrollrectTf = arg_4_0.adapt:Find("bottom/scroll/content")
	arg_4_0.scrollrect = arg_4_0.adapt:Find("bottom/scroll/content"):GetComponent("LScrollRect")
	arg_4_0.spBg = arg_4_0._tf:Find("painting/paintBg/spinePainting")
	arg_4_0.spTF = arg_4_0._tf:Find("painting/paint/spinePainting")
	arg_4_0.hideUITg = arg_4_0.adapt:Find("right/hideUITg")
	arg_4_0.tag = arg_4_0.adapt:Find("right/functionsAndTags/tags/tag")
	arg_4_0.btns = arg_4_0.adapt:Find("right/price/btns")

	setText(arg_4_0.adapt:Find("right/price/btns/goumai_button/Text"), i18n("shop_new_purchase"))
	setText(arg_4_0.adapt:Find("right/price/btns/yigoumai_button/Text"), i18n("shop_new_purchased"))
	onButton(arg_4_0, arg_4_0.adapt:Find("right/price/btns/goumai_button"), function()
		if arg_4_0.selectedId then
			pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
				shopId = arg_4_0.selectedId
			})
		end
	end, SFX_CONFIRM)
	onToggle(arg_4_0, arg_4_0.hideUITg, function(arg_6_0)
		setActive(arg_4_0.top, not arg_6_0)
		setActive(arg_4_0.bottom, not arg_6_0)
		setActive(arg_4_0.btns, not arg_6_0)
		setText(arg_4_0.adapt:Find("top/title/skin_name_mask/skin_name"), arg_4_0.showingCommodity:getCgConfig("name_illustration"))
		pg.m02:sendNotification(NewShopMainScene.SHOW_OR_HIDE_UI, not arg_6_0)
	end, SFX_PANEL)
	onDelayTick(function()
		local var_7_0 = {}

		table.insert(var_7_0, function(arg_8_0)
			arg_4_0:CheckDownloadSkinList(arg_8_0)
		end)
		seriesAsync(var_7_0, function()
			arg_4_0:SetSkinScroll()
			arg_4_0:Refresh(true)
		end)
	end, 0.001)
end

function var_0_0.GetAllCommodities(arg_10_0)
	arg_10_0.commodities = {}

	for iter_10_0, iter_10_1 in ipairs(pg.ship_skin_illustration.all or {}) do
		local var_10_0 = pg.ship_skin_illustration[iter_10_1]

		if var_10_0 and var_10_0.pay_id > 0 then
			local var_10_1 = pg.pay_data_display[var_10_0.pay_id]

			if var_10_1 then
				local var_10_2, var_10_3 = pg.TimeMgr.GetInstance():inTime(var_10_1.time)

				if var_10_2 then
					local var_10_4 = CgShopInfo.New(var_10_1, var_10_0)

					table.insert(arg_10_0.commodities, var_10_4)
				end
			end
		end
	end
end

function var_0_0.SetSkinScroll(arg_11_0)
	arg_11_0.scrollrect.isNewLoadingMethod = true

	function arg_11_0.scrollrect.onInitItem(arg_12_0)
		arg_11_0:OnInitItem(arg_12_0)
	end

	function arg_11_0.scrollrect.onUpdateItem(arg_13_0, arg_13_1)
		arg_11_0:OnUpdateItem(arg_13_0, arg_13_1)
	end

	arg_11_0.scrollrect.enabled = true
end

function var_0_0.OnInitItem(arg_14_0, arg_14_1)
	local var_14_0 = NewShopCgCard.New(arg_14_1)

	onButton(arg_14_0, var_14_0._go, function()
		if not var_14_0.commodity then
			return
		end

		if arg_14_0.selectedId == var_14_0.commodity.id then
			return
		end

		for iter_15_0, iter_15_1 in pairs(arg_14_0.cards) do
			iter_15_1:UpdateSelected(false)
		end

		arg_14_0.selectedId = var_14_0.commodity.id

		var_14_0:UpdateSelected(true)
		arg_14_0:UpdateMainView(var_14_0.commodity)

		arg_14_0.pendingSelectId = arg_14_0.selectedId
	end, SFX_PANEL)

	arg_14_0.cards[arg_14_1] = var_14_0
end

function var_0_0.OnUpdateItem(arg_16_0, arg_16_1, arg_16_2)
	local var_16_0 = arg_16_0.cards[arg_16_2]

	if not var_16_0 then
		arg_16_0:OnInitItem(arg_16_2)

		var_16_0 = arg_16_0.cards[arg_16_2]
	end

	local var_16_1 = arg_16_0.displays[arg_16_1 + 1]

	if not var_16_1 then
		return
	end

	local var_16_2 = arg_16_0.selectedId == var_16_1.id

	var_16_0:Update(var_16_1, var_16_2)

	if arg_16_0.pendingSelectId and arg_16_0.pendingSelectId == var_16_1.id then
		arg_16_0.pendingSelectId = nil

		triggerButton(var_16_0._go)
	end

	if arg_16_0.triggerFirstCard and arg_16_1 == 0 then
		arg_16_0.triggerFirstCard = false

		triggerButton(var_16_0._go)
	end
end

function var_0_0.GetCardByCommodityId(arg_17_0, arg_17_1)
	for iter_17_0, iter_17_1 in pairs(arg_17_0.cards) do
		if iter_17_1.commodity and iter_17_1.commodity.id == arg_17_1 then
			return iter_17_1
		end
	end

	return nil
end

function var_0_0.UpdateMainView(arg_18_0, arg_18_1)
	if arg_18_1 then
		arg_18_0.cgId = arg_18_1.id
		arg_18_0.showingCommodity = arg_18_1
	elseif not arg_18_0.showingCommodity then
		return
	end

	arg_18_1 = arg_18_0.showingCommodity

	arg_18_0:FlushTimeLimit(arg_18_1)
	arg_18_0:FlushPainting(arg_18_1)
	arg_18_0:FlushPrice(arg_18_1)
	arg_18_0:FlushObtainBtn(arg_18_1)
	arg_18_0:FlushName(arg_18_1)
	arg_18_0:FlushTag(arg_18_1)

	local var_18_0 = arg_18_0:GetCardByCommodityId(arg_18_1.id)

	if var_18_0 then
		var_18_0:Update(arg_18_1, true)
	end
end

function var_0_0.FlushTag(arg_19_0, arg_19_1)
	local var_19_0 = var_0_4[arg_19_1:getCgConfig("tag")]

	if not var_19_0 then
		setActive(arg_19_0.tag, false)

		return
	end

	LoadSpriteAsync("SkinIcon", "type_" .. var_19_0, function(arg_20_0)
		if arg_19_0.showingCommodity:getCgConfig("id") ~= arg_19_1:getCgConfig("id") then
			return
		end

		arg_19_0.tag:GetComponent(typeof(Image)).sprite = arg_20_0

		setActive(arg_19_0.tag, true)
	end)
end

function var_0_0.FlushTimeLimit(arg_21_0, arg_21_1)
	local var_21_0 = false
	local var_21_1
	local var_21_2, var_21_3 = pg.TimeMgr.GetInstance():inTime(arg_21_1:getPayConfig("time"))
	local var_21_4 = var_21_3

	if var_21_4 then
		local var_21_5 = pg.TimeMgr.GetInstance():Table2ServerTime(var_21_3)

		function var_21_1()
			return skinCommdityTimeStamp(var_21_5)
		end
	end

	setActive(arg_21_0.top:Find("title/limit_time"), var_21_4)
	arg_21_0:ClearTimer()

	if var_21_4 then
		arg_21_0:AddTimer(var_21_1)
	end
end

function var_0_0.AddTimer(arg_23_0, arg_23_1)
	arg_23_0.timer = Timer.New(function()
		setText(arg_23_0.limitTimeTf, arg_23_1())
	end, 1, -1)

	arg_23_0.timer.func()
	arg_23_0.timer:Start()
end

function var_0_0.ClearTimer(arg_25_0)
	if arg_25_0.timer then
		arg_25_0.timer:Stop()

		arg_25_0.timer = nil
	end
end

function var_0_0.FlushPainting(arg_26_0, arg_26_1)
	arg_26_0:clearPainting()

	local var_26_0 = arg_26_1:getCgConfig("painting")
	local var_26_1 = arg_26_1:getCgConfig("tag")
	local var_26_2 = arg_26_1:getCgConfig("shop_offset")

	if checkABExist("spinepainting/" .. var_26_0) and var_0_1 == var_0_3 then
		local var_26_3 = VirtualCgCharShip.New(arg_26_1:getCgConfig("id"))
		local var_26_4 = SpinePainting.GenerateData({
			ship = var_26_3,
			position = Vector3(0, 0, 0),
			parent = arg_26_0.spTF,
			effectParent = arg_26_0.spBg
		})

		pg.UIMgr.GetInstance():LoadingOn()
		SpinePainting.New(var_26_4, function(arg_27_0)
			if arg_26_0.paintingName and arg_26_0.paintingName ~= var_26_0 or arg_26_0._isExit then
				arg_27_0:Dispose()

				return
			end

			arg_26_0.spinePainting = arg_27_0
			arg_26_0.paintingName = var_26_0
			arg_26_0.loadPaintingTF = arg_27_0:GetSpineTransform()
			arg_26_0.loadPaintingTF.anchoredPosition = Vector2(var_26_2[1], var_26_2[2])
			arg_26_0.loadPaintingTF.localScale = Vector3(var_26_2[3], var_26_2[3], var_26_2[3])

			arg_27_0:SetShopHx(true)
			pg.UIMgr.GetInstance():LoadingOff()
		end)
	else
		local var_26_5 = findTF(arg_26_0.paintingTF, "fitter")
		local var_26_6 = GetOrAddComponent(var_26_5, "PaintingScaler")

		var_26_6.FrameName = "chuanwu"
		var_26_6.Tween = 1

		pg.UIMgr.GetInstance():LoadingOn()
		PoolMgr.GetInstance():GetPainting(var_26_0, true, function(arg_28_0)
			pg.UIMgr.GetInstance():LoadingOff()
			setParent(arg_28_0, var_26_5, false)

			if arg_26_0.paintingName ~= var_26_0 or arg_26_0._isExit then
				PoolMgr.GetInstance():ReturnPainting(var_26_0, arg_28_0)

				return
			end

			arg_26_0.paintingName = var_26_0
			arg_26_0._meshPaintingGO = arg_28_0
		end)
	end
end

function var_0_0.clearPainting(arg_29_0)
	if arg_29_0._meshPaintingGO then
		PoolMgr.GetInstance():ReturnCgPainting(arg_29_0.paintingName, arg_29_0._meshPaintingGO, "painting/")

		arg_29_0._meshPaintingGO = nil
	end

	if arg_29_0.spinePainting then
		arg_29_0.spinePainting:Dispose()

		arg_29_0.spinePainting = nil
	end

	arg_29_0.paintingName = nil
end

function var_0_0.FlushPrice(arg_30_0, arg_30_1)
	local var_30_0 = GetMoneySymbol() .. GetChargePrice(arg_30_1:getPayConfig("money"))

	setText(arg_30_0.adapt:Find("right/price/btns/goumai_button/consume/Text"), var_30_0)
end

function var_0_0.FlushObtainBtn(arg_31_0, arg_31_1)
	local var_31_0 = arg_31_1:getBuyCount()
	local var_31_1 = arg_31_1:getCgConfig("id")
	local var_31_2 = getProxy(PlayerProxy):getRawData():ExistCgId(var_31_1)

	if var_31_0 == 0 and not var_31_2 then
		setActive(arg_31_0.adapt:Find("right/price/btns/goumai_button"), true)
		setActive(arg_31_0.adapt:Find("right/price/btns/yigoumai_button"), false)
	else
		setActive(arg_31_0.adapt:Find("right/price/btns/goumai_button"), false)
		setActive(arg_31_0.adapt:Find("right/price/btns/yigoumai_button"), true)
	end
end

function var_0_0.FlushName(arg_32_0, arg_32_1)
	local var_32_0 = arg_32_1:getCgConfig("name_illustration")

	setText(arg_32_0.adapt:Find("top/title/skin_name_mask/skin_name"), var_32_0)

	local var_32_1 = arg_32_1:getCgConfig("ship_id")
	local var_32_2 = ShipGroup.getDefaultShipConfig(var_32_1)

	setScrollText(arg_32_0.adapt:Find("top/title/name_mask/name"), var_32_2.name)
end

function var_0_0.Refresh(arg_33_0, arg_33_1)
	arg_33_0.displays = {}
	arg_33_0.cards = {}

	arg_33_0:updateCommodityBuyCount()

	for iter_33_0, iter_33_1 in ipairs(arg_33_0.commodities) do
		table.insert(arg_33_0.displays, iter_33_1)
	end

	local var_33_0 = #arg_33_0.displays == 0

	setActive(arg_33_0.scrollrectTf, false)

	if not var_33_0 then
		if arg_33_1 then
			arg_33_0.triggerFirstCard = true

			arg_33_0.scrollrect:SetTotalCount(#arg_33_0.displays, 0)
		else
			arg_33_0.scrollrect:SetTotalCount(#arg_33_0.displays)
		end
	end

	setActive(arg_33_0.scrollrectTf, true)
end

function var_0_0.updateCommodityBuyCount(arg_34_0)
	local var_34_0 = getProxy(ShopsProxy):getChargedList()

	for iter_34_0, iter_34_1 in ipairs(arg_34_0.commodities) do
		if var_34_0 and var_34_0[iter_34_1.id] then
			iter_34_1:setBuyCount(var_34_0[iter_34_1.id].buyCount)
		end
	end
end

function var_0_0.CheckDownloadSkinList(arg_35_0, arg_35_1)
	local var_35_0 = {}
	local var_35_1 = {
		isShowBox = true,
		paintingNameList = var_35_0,
		finishFunc = arg_35_1
	}

	PaintingGroupConst.PaintingDownload(var_35_1)
end

function var_0_0.ClearCards(arg_36_0)
	if not arg_36_0.cards then
		return
	end

	for iter_36_0, iter_36_1 in pairs(arg_36_0.cards) do
		iter_36_1:Dispose()
	end

	arg_36_0.cards = nil
end

function var_0_0.onBackPressed(arg_37_0)
	arg_37_0:emit(var_0_0.ON_HOME)
end

function var_0_0.willExit(arg_38_0)
	var_0_0.super.willExit(arg_38_0)
	arg_38_0:ClearTimer()
	arg_38_0:ClearCards()
	arg_38_0:clearPainting()
	ClearLScrollrect(arg_38_0.scrollrect)

	arg_38_0._isExit = true
end

return var_0_0
