local var_0_0 = class("WorldShopPurchaseMode")

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0._binder = arg_1_1
	arg_1_0._tf = arg_1_2
	arg_1_0.btnSwitch = arg_1_0._tf:Find("btnPurchase")
	arg_1_0.mode = arg_1_0._tf:Find("mode")
	arg_1_0.btnCancel = arg_1_0.mode:Find("btnCancel")
	arg_1_0.btnConfirm = arg_1_0.mode:Find("btnConfirm")
	arg_1_0.btnSelectAll = arg_1_0.mode:Find("btnSelectAll")
	arg_1_0.rtCostOverview = arg_1_0.mode:Find("btnConfirm/overview")
	arg_1_0.costTpl = arg_1_0.rtCostOverview:Find("tpl")
	arg_1_0.rtWindow = arg_1_0._binder._tf:Find("purchase_window")
	arg_1_0.isOn = false
	arg_1_0.isWinOpened = false

	onButton(arg_1_0._binder, arg_1_0.btnCancel, function()
		arg_1_0:Switch()
	end)
	onButton(arg_1_0._binder, arg_1_0.btnSelectAll, function()
		arg_1_0:onSelectAll()
	end)
	onButton(arg_1_0._binder, arg_1_0.btnConfirm, function()
		arg_1_0:openWindow()
	end)
end

function var_0_0.IsOn(arg_5_0)
	return arg_5_0.isOn
end

function var_0_0.Switch(arg_6_0)
	arg_6_0.isOn = not arg_6_0.isOn

	setActive(arg_6_0.mode, arg_6_0.isOn)
	arg_6_0:Reset()
end

function var_0_0.Reset(arg_7_0)
	arg_7_0.shoppingCart = {}
	arg_7_0.shoppingCartIds = {}
	arg_7_0.costs = {}

	arg_7_0:updateBinderView()
end

function var_0_0.setShop(arg_8_0, arg_8_1)
	arg_8_0.shop = arg_8_1
end

function var_0_0.updateBinderView(arg_9_0)
	arg_9_0:updateCostOverview()
	arg_9_0._binder:emit(WorldPortMediator.RefreshItemList)
end

function var_0_0.addShoppingCart(arg_10_0, arg_10_1)
	local var_10_0 = arg_10_1:GetPriceInfo()
	local var_10_1 = arg_10_0:getOwnedCount(var_10_0)

	if var_10_1 < var_10_0.count then
		return false
	end

	local var_10_2 = math.min(arg_10_1:GetPurchasableCnt(), math.floor(var_10_1 / var_10_0.count))

	arg_10_0.shoppingCart[arg_10_1.id] = {
		vo = arg_10_1,
		buyCount = var_10_2
	}

	table.insert(arg_10_0.shoppingCartIds, arg_10_1.id)
	arg_10_0:addShoppingCartCost(arg_10_1)

	return true
end

function var_0_0.subShoppingCart(arg_11_0, arg_11_1)
	arg_11_0:subShoppingCartCost(arg_11_1)

	arg_11_0.shoppingCart[arg_11_1.id] = nil

	table.removebyvalue(arg_11_0.shoppingCartIds, arg_11_1.id)
end

function var_0_0.updateShoppingCart(arg_12_0, arg_12_1, arg_12_2, arg_12_3)
	if arg_12_0:isInShoppingCart(arg_12_1.id) then
		arg_12_0:subShoppingCart(arg_12_1)
	elseif arg_12_0._binder.atlas:GetPressingUnlockCount() >= arg_12_1:getConfig("unlock_num") and arg_12_1:canPurchase() and not arg_12_0:addShoppingCart(arg_12_1) then
		local var_12_0 = arg_12_1:GetPriceInfo()

		pg.TipsMgr.GetInstance():ShowTips(i18n("buyProp_noResource_error", var_12_0:getName()))

		return
	end

	arg_12_0:updateCostOverview()
	arg_12_2()
end

function var_0_0.isInShoppingCart(arg_13_0, arg_13_1)
	return arg_13_0:getGoodBuyCount(arg_13_1) > 0
end

function var_0_0.getGoodBuyCount(arg_14_0, arg_14_1)
	return arg_14_0.shoppingCart and arg_14_0.shoppingCart[arg_14_1] and arg_14_0.shoppingCart[arg_14_1].buyCount or 0
end

function var_0_0.getCostKey(arg_15_0, arg_15_1)
	return arg_15_1.type .. "_" .. arg_15_1.id
end

function var_0_0.getCurrentCost(arg_16_0, arg_16_1)
	return arg_16_0.costs[arg_16_1] and arg_16_0.costs[arg_16_1].total or 0
end

function var_0_0.getOwnedCount(arg_17_0, arg_17_1)
	return arg_17_1:getOwnedCount() - arg_17_0:getCurrentCost(arg_17_0:getCostKey(arg_17_1))
end

function var_0_0.addShoppingCartCost(arg_18_0, arg_18_1)
	local var_18_0 = arg_18_1:GetPriceInfo()
	local var_18_1 = arg_18_0:getCostKey(var_18_0)

	if not arg_18_0.costs[var_18_1] then
		arg_18_0.costs[var_18_1] = arg_18_0.costs[var_18_1] or {
			total = 0,
			type = var_18_0.type,
			id = var_18_0.id,
			drop = var_18_0
		}
	end

	arg_18_0.costs[var_18_1].total = arg_18_0.costs[var_18_1].total + var_18_0.count * arg_18_0.shoppingCart[arg_18_1.id].buyCount
end

function var_0_0.subShoppingCartCost(arg_19_0, arg_19_1)
	local var_19_0 = arg_19_1:GetPriceInfo()
	local var_19_1 = arg_19_0:getCostKey(var_19_0)

	if not arg_19_0.costs[var_19_1] then
		return
	end

	arg_19_0.costs[var_19_1].total = arg_19_0.costs[var_19_1].total - var_19_0.count * arg_19_0.shoppingCart[arg_19_1.id].buyCount

	if arg_19_0.costs[var_19_1].total <= 0 then
		arg_19_0.costs[var_19_1] = nil
	end
end

function var_0_0.updateCostOverview(arg_20_0)
	setActive(arg_20_0.rtCostOverview, next(arg_20_0.costs))

	if not next(arg_20_0.costs) then
		return
	end

	for iter_20_0 = 1, arg_20_0.rtCostOverview.childCount do
		local var_20_0 = arg_20_0.rtCostOverview:GetChild(iter_20_0 - 1)

		setActive(var_20_0, false)
	end

	local var_20_1 = 0

	for iter_20_1, iter_20_2 in pairs(arg_20_0.costs) do
		local var_20_2 = iter_20_2.drop:getIcon()
		local var_20_3 = arg_20_0.rtCostOverview:GetChild(var_20_1) or cloneTplTo(arg_20_0.costTpl, arg_20_0.rtCostOverview, iter_20_1)

		setActive(var_20_3, true)
		GetImageSpriteFromAtlasAsync(var_20_2, "", var_20_3:Find("icon"))
		setText(var_20_3:Find("text"), string.format("%d/%d", arg_20_0:getCurrentCost(iter_20_1), iter_20_2.drop:getOwnedCount()))

		var_20_1 = var_20_1 + 1
	end
end

function var_0_0.clear(arg_21_0)
	arg_21_0.shop = nil
	arg_21_0.shoppingCart = nil
	arg_21_0.costs = nil
	arg_21_0.isOn = false

	setActive(arg_21_0.mode, arg_21_0.isOn)
	arg_21_0:updateBinderView()
end

function var_0_0.getDisplayOrderGoods(arg_22_0)
	local var_22_0 = {}

	for iter_22_0, iter_22_1 in ipairs(arg_22_0.shop or {}) do
		local var_22_1 = iter_22_1:getConfig("unlock_num")

		var_22_0[var_22_1] = var_22_0[var_22_1] or {}

		table.insert(var_22_0[var_22_1], iter_22_1)
	end

	local var_22_2 = underscore.keys(var_22_0)

	table.sort(var_22_2)

	local var_22_3 = {}

	for iter_22_2, iter_22_3 in ipairs(var_22_2) do
		for iter_22_4, iter_22_5 in ipairs(var_22_0[iter_22_3]) do
			table.insert(var_22_3, iter_22_5)
		end
	end

	return var_22_3
end

function var_0_0.onSelectAll(arg_23_0)
	if not arg_23_0.shop then
		return
	end

	local var_23_0 = arg_23_0._binder.atlas:GetPressingUnlockCount()

	for iter_23_0, iter_23_1 in ipairs(arg_23_0:getDisplayOrderGoods()) do
		if var_23_0 >= iter_23_1:getConfig("unlock_num") and iter_23_1:canPurchase() and not arg_23_0:isInShoppingCart(iter_23_1.id) then
			arg_23_0:addShoppingCart(iter_23_1)
		end
	end

	arg_23_0:updateBinderView()
end

function var_0_0.openWindow(arg_24_0)
	if table.isEmpty(arg_24_0.shoppingCart) then
		return
	end

	arg_24_0:initWindow()
	arg_24_0:updateWindow()
end

function var_0_0.onUpdateItem(arg_25_0, arg_25_1, arg_25_2)
	local var_25_0 = arg_25_0.shoppingCart[arg_25_0.shoppingCartIds[arg_25_1 + 1]].vo
	local var_25_1 = var_25_0:getDropInfo()
	local var_25_2 = tf(arg_25_2)

	setActive(var_25_2, true)
	updateDrop(var_25_2:Find("IconTpl"), var_25_1)
	setText(var_25_2:Find("name_mask/name"), shortenString(var_25_1:getConfig("name"), 6))

	local var_25_3 = var_25_0:GetPriceInfo()

	GetImageSpriteFromAtlasAsync(var_25_3:getIcon(), "", var_25_2:Find("consume/contain/icon"), false)
	setText(var_25_2:Find("consume/contain/Text"), var_25_3.count)
	setText(var_25_2:Find("count_contain/count"), var_25_0:GetPurchasableCnt() .. "/" .. var_25_0:GetLimitGoodCount())
	setText(var_25_2:Find("count_contain/label"), i18n("activity_shop_exchange_count"))
	onButton(arg_25_0._binder, var_25_2:Find("select/off"), function()
		arg_25_0:subShoppingCart(var_25_0)
		arg_25_0:updateWindow()
		setActive(var_25_2, false)

		if table.isEmpty(arg_25_0.shoppingCart) then
			arg_25_0:closeWindow()
		end
	end)
end

function var_0_0.initWindow(arg_27_0)
	setActive(arg_27_0.rtWindow, true)

	arg_27_0.scrollRect = findTF(arg_27_0.rtWindow, "main/goodsView"):GetComponent("LScrollRect")

	function arg_27_0.scrollRect.onUpdateItem(arg_28_0, arg_28_1)
		arg_27_0:onUpdateItem(arg_28_0, arg_28_1)
	end

	onButton(arg_27_0._binder, arg_27_0.rtWindow:Find("main/top/btnClose"), function()
		arg_27_0:closeWindow()
	end)
	onButton(arg_27_0._binder, arg_27_0.rtWindow:Find("main/btnCancel"), function()
		arg_27_0:closeWindow()
	end)
	onButton(arg_27_0._binder, arg_27_0.rtWindow:Find("main/btnConfirm"), function()
		arg_27_0:onConfirm()
	end)
	arg_27_0.scrollRect:SetTotalCount(#arg_27_0.shoppingCartIds, 0)

	arg_27_0.isWinOpened = true

	pg.UIMgr.GetInstance():BlurPanel(arg_27_0.rtWindow)
end

function var_0_0.updateWindow(arg_32_0)
	local var_32_0 = arg_32_0.rtWindow:Find("main/top/cost")
	local var_32_1 = arg_32_0.rtWindow:Find("main/top/cost/tpl")

	for iter_32_0 = 1, var_32_0.childCount do
		local var_32_2 = var_32_0:GetChild(iter_32_0 - 1)

		setActive(var_32_2, false)
	end

	local var_32_3 = 1

	for iter_32_1, iter_32_2 in pairs(arg_32_0.costs) do
		local var_32_4 = iter_32_2.drop:getIcon()
		local var_32_5 = var_32_0:GetChild(var_32_3 - 1) or cloneTplTo(var_32_1, var_32_0, iter_32_1)

		setActive(var_32_5, true)
		GetImageSpriteFromAtlasAsync(var_32_4, "", var_32_5:Find("icon"))

		local var_32_6 = iter_32_2.drop:getOwnedCount()

		setText(var_32_5:Find("text"), string.format("%d → %d", var_32_6, var_32_6 - arg_32_0:getCurrentCost(iter_32_1)))

		var_32_3 = var_32_3 + 1
	end
end

function var_0_0.closeWindow(arg_33_0)
	setActive(arg_33_0.rtWindow, false)

	if arg_33_0.scrollRect then
		arg_33_0.scrollRect.onUpdateItem = nil
		arg_33_0.scrollRect = nil
	end

	arg_33_0.isWinOpened = false

	pg.UIMgr.GetInstance():UnOverlayPanel(arg_33_0.rtWindow, arg_33_0._tf)
	arg_33_0:updateBinderView()
end

function var_0_0.onConfirm(arg_34_0)
	if not next(arg_34_0.shoppingCart) then
		return
	end

	arg_34_0._binder:emit(WorldPortMediator.OnBuyNShopGoods, arg_34_0.shoppingCart)

	if arg_34_0.isWinOpened then
		arg_34_0:closeWindow()
	end
end

function var_0_0.Dispose(arg_35_0)
	arg_35_0:closeWindow()
	arg_35_0:clear()
end

return var_0_0
