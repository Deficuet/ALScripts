local var_0_0 = class("AtelierCompositeScene", import("view.base.BaseUI"))

function var_0_0.getUIName(arg_1_0)
	return "AtelierCompositeUI"
end

local var_0_1 = import("model.vo.AtelierFormula")
local var_0_2 = import("model.vo.AtelierFormulaCircle")

var_0_0.FilterAll = bit.bor(1, 2, 4)

function var_0_0.init(arg_2_0)
	arg_2_0.layerEmpty = arg_2_0._tf:Find("Empty")
	arg_2_0.layerFormula = arg_2_0._tf:Find("FormulaList")
	arg_2_0.painting = arg_2_0._tf:Find("Painting")
	arg_2_0.chat = arg_2_0.painting:Find("Chat")
	arg_2_0.layerFormulaDetail = arg_2_0._tf:Find("FormulaDetail")
	arg_2_0.layerFormulaOverlay = arg_2_0.layerFormulaDetail:Find("Overlay")
	arg_2_0.layerMaterialSelect = arg_2_0.layerFormulaOverlay:Find("AvaliableMaterials")
	arg_2_0.layerCompositeConfirm = arg_2_0._tf:Find("CompositeConfirmWindow")
	arg_2_0.layerCompositeResult = arg_2_0._tf:Find("CompositeResultWindow")
	arg_2_0.layerStoreHouse = arg_2_0._tf:Find("StoreHouseWindow")
	arg_2_0.layerMaterialsPreview = arg_2_0._tf:Find("FormulaMaterialsPreview")
	arg_2_0.top = arg_2_0._tf:Find("Top")
	arg_2_0.formulaRect = arg_2_0.layerFormula:Find("Frame/ScrollView"):GetComponent("LScrollRect")

	local var_2_0 = arg_2_0.layerFormula:Find("Frame/Item")

	setActive(var_2_0, false)

	function arg_2_0.formulaRect.onUpdateItem(arg_3_0, arg_3_1)
		arg_2_0:UpdateFormulaItem(arg_3_0 + 1, arg_3_1)
	end

	arg_2_0.formulaFilterButtons = _.map({
		1,
		2,
		3
	}, function(arg_4_0)
		return arg_2_0.layerFormula:Find("Frame/Tabs"):GetChild(arg_4_0 - 1)
	end)
	arg_2_0.candicatesRect = arg_2_0.layerMaterialSelect:Find("Frame/List"):GetComponent("LScrollRect")

	local var_2_1 = arg_2_0.layerMaterialSelect:Find("Frame/Item")

	setActive(var_2_1, false)

	function arg_2_0.candicatesRect.onUpdateItem(arg_5_0, arg_5_1)
		arg_2_0:UpdateCandicateItem(arg_5_0 + 1, arg_5_1)
	end

	arg_2_0.storehouseRect = arg_2_0.layerStoreHouse:Find("Window/ScrollView"):GetComponent("LScrollRect")

	local var_2_2 = arg_2_0.layerStoreHouse:Find("Window/ScrollView/Item")

	setActive(var_2_2, false)
	setActive(arg_2_0.layerFormula, false)
	setActive(arg_2_0.layerFormulaDetail, false)
	setActive(arg_2_0.layerMaterialSelect, false)
	setActive(arg_2_0.layerEmpty, false)
	setActive(arg_2_0.layerStoreHouse, false)
	setActive(arg_2_0.chat, false)
	pg.ViewUtils.SetSortingOrder(arg_2_0._tf:Find("Mask/BG"):GetChild(0), -1)
	setText(arg_2_0._tf:Find("Empty/Bar/Text"), i18n("ryza_tip_composite_unlock"))
	setText(arg_2_0.layerFormula:Find("Frame/Filter/Text"), i18n("ryza_toggle_only_composite"))
	setText(arg_2_0.layerFormula:Find("Frame/Empty"), i18n("ryza_tip_no_recipe"))
	setText(arg_2_0.layerFormula:Find("Frame/Item/Lock/Text"), i18n("ryza_tip_unlock_all_tools"))
	setText(arg_2_0.layerFormula:Find("Bar/Text"), i18n("ryza_tip_select_recipe"))
	setText(arg_2_0.layerStoreHouse:Find("Window/Empty"), i18n("ryza_tip_no_item"))
	setText(arg_2_0.layerCompositeResult:Find("Window/CountBG/Tip"), i18n("ryza_composite_count"))
	setText(arg_2_0.layerMaterialsPreview:Find("Frame/Text"), i18n("ryza_tip_item_access"))
	setText(var_2_1:Find("IconBG/Lack/Text"), i18n("ryza_ui_show_acess"))
end

function var_0_0.SetEnabled(arg_6_0, arg_6_1)
	arg_6_0.unlockSystem = arg_6_1
end

function var_0_0.SetActivity(arg_7_0, arg_7_1)
	arg_7_0.activity = arg_7_1
end

local var_0_3 = "ui/AtelierCompositeUI_atlas"
local var_0_4 = "ui/AtelierCommonUI_atlas"

function var_0_0.preload(arg_8_0, arg_8_1)
	table.ParallelIpairsAsync({
		var_0_3,
		var_0_4
	}, function(arg_9_0, arg_9_1, arg_9_2)
		arg_8_0._loader:StoreBundle(arg_9_1, arg_9_2)
	end, arg_8_1)
end

function var_0_0.getResource(arg_10_0)
	local var_10_0 = var_0_0.super.getResource(arg_10_0)
	local var_10_1 = {
		var_0_3,
		var_0_4,
		"ui/laisha_ui_huo_o",
		"ui/laisha_ui_huo_6",
		"ui/laisha_ui_bing_o",
		"ui/laisha_ui_bing_6",
		"ui/laisha_ui_lei_o",
		"ui/laisha_ui_lei_6",
		"ui/laisha_ui_feng_o",
		"ui/laisha_ui_feng_6",
		"ui/laisha_ui_sairen_o",
		"ui/laisha_ui_sairen_6",
		"ui/laisha_ui_wupinshanguang",
		"ui/laisha_ui_jiesuo",
		"ui/laisha_ui_lianjie01",
		"ui/laisha_ui_lianjie02",
		"ui/laisha_ui_lianjie_qiehuan",
		"ui/laisha_ui_wupinzhiru",
		"ui/laisha_ui_baoshi"
	}

	for iter_10_0, iter_10_1 in ipairs(var_10_1) do
		if noEmptyStr(iter_10_1) and not table.contains(var_10_0, iter_10_1) then
			table.insert(var_10_0, iter_10_1)
		end
	end

	return var_10_0
end

function var_0_0.didEnter(arg_11_0)
	arg_11_0.contextData.filterType = var_0_0.FilterAll

	table.Foreach(arg_11_0.formulaFilterButtons, function(arg_12_0, arg_12_1)
		onButton(arg_11_0, arg_12_1, function()
			if arg_11_0.contextData.filterType == var_0_0.FilterAll then
				arg_11_0.contextData.filterType = bit.lshift(1, arg_12_0 - 1)
			else
				arg_11_0.contextData.filterType = bit.bxor(arg_11_0.contextData.filterType, bit.lshift(1, arg_12_0 - 1))

				if arg_11_0.contextData.filterType == 0 then
					arg_11_0.contextData.filterType = var_0_0.FilterAll
				end
			end

			arg_11_0:UpdateFilterButtons()
			arg_11_0:FilterFormulas()
			arg_11_0:UpdateFormulaList()
		end, SFX_PANEL)
	end)
	onToggle(arg_11_0, arg_11_0.layerFormula:Find("Frame/Filter/Toggle"), function(arg_14_0)
		arg_11_0.showOnlyComposite = arg_14_0

		arg_11_0:FilterFormulas()
		arg_11_0:UpdateFormulaList()
	end)
	onButton(arg_11_0, arg_11_0.layerFormulaOverlay:Find("Description/List"), function()
		arg_11_0:HideFormulaDetail()

		arg_11_0.contextData.formulaId = nil

		arg_11_0:ShowFormulaList()
	end)
	onButton(arg_11_0, arg_11_0._tf:Find("Top/Back"), function()
		arg_11_0:onBackPressed()
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0._tf:Find("Top/Home"), function()
		arg_11_0:quickExitFunc()
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0._tf:Find("Top/Help"), function()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("ryza_composite_help_tip")
		})
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.layerMaterialSelect:Find("BG"), function()
		arg_11_0:CloseCandicatePanel()
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0.layerCompositeConfirm:Find("BG"), function()
		arg_11_0:HideCompositeConfirmWindow()
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0.layerCompositeConfirm:Find("Window/Cancel"), function()
		arg_11_0:HideCompositeConfirmWindow()
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0.layerCompositeResult:Find("BG"), function()
		arg_11_0:HideCompositeResult()
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0._tf:Find("Top/StoreHouse"), function()
		arg_11_0.contextData.showStoreHouse = true

		arg_11_0:ShowStoreHouseWindow()
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.layerStoreHouse:Find("Window/Close"), function()
		arg_11_0:CloseStoreHouseWindow()
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0.layerStoreHouse:Find("BG"), function()
		arg_11_0:CloseStoreHouseWindow()
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0.layerMaterialsPreview:Find("BG"), function()
		arg_11_0:HideMaterialsPreview()
	end, SFX_CANCEL)
	pg.UIMgr.GetInstance():OverlayPanel(arg_11_0.top)

	if not arg_11_0.unlockSystem then
		setActive(arg_11_0.layerEmpty, true)
		setActive(arg_11_0.painting, false)
	else
		if arg_11_0.contextData.formulaId then
			local var_11_0 = arg_11_0.activity:GetFormulas()[arg_11_0.contextData.formulaId]

			arg_11_0:ShowFormulaDetail(var_11_0)
		else
			arg_11_0:DispalyChat({
				"ryza_atellier1"
			})
			arg_11_0:ShowFormulaList()
		end

		if arg_11_0.contextData.showStoreHouse then
			arg_11_0:ShowStoreHouseWindow()
		end
	end

	if arg_11_0.unlockSystem and PlayerPrefs.GetInt("first_enter_ryza_atelier_" .. getProxy(PlayerProxy):getRawData().id, 0) == 0 then
		triggerButton(arg_11_0._tf:Find("Top/Help"))
		PlayerPrefs.SetInt("first_enter_ryza_atelier_" .. getProxy(PlayerProxy):getRawData().id, 1)
	end
end

function var_0_0.onBackPressed(arg_27_0)
	if arg_27_0.animating then
		return true
	end

	if arg_27_0:CloseStoreHouseWindow() then
		return true
	end

	if arg_27_0:HideMaterialsPreview() then
		return true
	end

	if arg_27_0:HideCompositeResult() then
		return true
	end

	if arg_27_0:HideCompositeConfirmWindow() then
		return true
	end

	if arg_27_0:HideCandicatePanel() then
		return true
	end

	if arg_27_0:HideFormulaDetail() then
		arg_27_0.contextData.formulaId = nil

		arg_27_0:ShowFormulaList()

		return true
	end

	arg_27_0:emit(var_0_0.ON_BACK_PRESSED)
end

function var_0_0.UpdateFilterButtons(arg_28_0)
	table.Foreach(arg_28_0.formulaFilterButtons, function(arg_29_0, arg_29_1)
		local var_29_0 = arg_28_0.contextData.filterType ~= var_0_0.FilterAll

		var_29_0 = var_29_0 and bit.band(arg_28_0.contextData.filterType, bit.lshift(1, arg_29_0 - 1)) > 0

		setActive(arg_29_1:Find("Selected"), var_29_0)
	end)
end

function var_0_0.AddIdleTimer(arg_30_0)
	arg_30_0:RemoveIdleTimer()

	arg_30_0.idleTimer = Timer.New(function()
		arg_30_0:DispalyChat({
			"ryza_atellier1"
		})
		arg_30_0:AddIdleTimer()
	end, 8 + math.random() * 4)

	arg_30_0.idleTimer:Start()
end

function var_0_0.RemoveIdleTimer(arg_32_0)
	if not arg_32_0.idleTimer then
		return
	end

	arg_32_0.idleTimer:Stop()

	arg_32_0.idleTimer = nil
end

function var_0_0.ShowFormulaList(arg_33_0)
	arg_33_0:AddIdleTimer()
	setActive(arg_33_0.layerFormula, true)
	setParent(arg_33_0.layerFormula, arg_33_0.top)
	arg_33_0.layerFormula:SetSiblingIndex(0)
	arg_33_0:UpdateFilterButtons()
	arg_33_0:FilterFormulas()
	arg_33_0:UpdateFormulaList()
end

function var_0_0.HideFormulaList(arg_34_0)
	if not arg_34_0.layerFormula then
		return
	end

	arg_34_0:RemoveIdleTimer()
	setParent(arg_34_0.layerFormula, arg_34_0._tf)
	setActive(arg_34_0.layerFormula, false)

	return true
end

function var_0_0.FilterFormulas(arg_35_0)
	arg_35_0.filterFormulas = {}

	local var_35_0 = arg_35_0.contextData.filterType

	local function var_35_1(arg_36_0)
		if var_35_0 == var_0_0.FilterAll then
			return true
		end

		return switch(arg_36_0:GetType(), {
			[var_0_1.TYPE.EQUIP] = function()
				return bit.band(var_35_0, 1) > 0
			end,
			[var_0_1.TYPE.ITEM] = function()
				return bit.band(var_35_0, 2) > 0
			end,
			[var_0_1.TYPE.TOOL] = function()
				return bit.band(var_35_0, 4) > 0
			end,
			[var_0_1.TYPE.OTHER] = function()
				return bit.band(var_35_0, 4) > 0
			end
		})
	end

	for iter_35_0, iter_35_1 in ipairs(_.values(arg_35_0.activity:GetFormulas())) do
		if var_35_1(iter_35_1) and (not arg_35_0.showOnlyComposite or iter_35_1:IsAvaliable() and var_0_1.IsFormualCanComposite(iter_35_1, arg_35_0.activity)) then
			table.insert(arg_35_0.filterFormulas, iter_35_1)
		end
	end

	local function var_35_2(arg_41_0, arg_41_1)
		local var_41_0 = {
			function(arg_42_0)
				return arg_42_0:IsAvaliable() and 0 or 1
			end,
			function(arg_43_0)
				if arg_43_0:GetType() ~= var_0_1.TYPE.TOOL and not arg_35_0.activity:IsCompleteAllTools() then
					return 1
				else
					return 0
				end
			end,
			function(arg_44_0)
				return arg_44_0:GetConfigID()
			end
		}

		for iter_41_0, iter_41_1 in ipairs(var_41_0) do
			local var_41_1 = iter_41_1(arg_41_0)
			local var_41_2 = iter_41_1(arg_41_1)

			if var_41_1 ~= var_41_2 then
				return var_41_1 < var_41_2
			end
		end

		return false
	end

	table.sort(arg_35_0.filterFormulas, var_35_2)
end

function var_0_0.UpdateFormulaList(arg_45_0)
	local var_45_0 = #arg_45_0.filterFormulas == 0

	setActive(arg_45_0.layerFormula:Find("Frame/Empty"), var_45_0)
	setActive(arg_45_0.layerFormula:Find("Frame/ScrollView"), not var_45_0)
	arg_45_0.formulaRect:SetTotalCount(#arg_45_0.filterFormulas)
end

local var_0_5 = {
	[var_0_1.TYPE.EQUIP] = "ryza_word_equip",
	[var_0_1.TYPE.ITEM] = "word_item",
	[var_0_1.TYPE.TOOL] = "word_tool",
	[var_0_1.TYPE.OTHER] = "word_other"
}

function var_0_0.UpdateFormulaItem(arg_46_0, arg_46_1, arg_46_2)
	local var_46_0 = tf(arg_46_2)
	local var_46_1 = arg_46_0.filterFormulas[arg_46_1]
	local var_46_2 = var_46_1:GetProduction()

	arg_46_0:UpdateRyzaDrop(var_46_0:Find("BG/Icon"), {
		type = var_46_2[1],
		id = var_46_2[2]
	}, true)

	local var_46_3 = var_0_5[var_46_1:GetType()]
	local var_46_4 = var_46_1:GetType() ~= var_0_1.TYPE.TOOL and not arg_46_0.activity:IsCompleteAllTools()

	setActive(var_46_0:Find("Lock"), var_46_4)
	setActive(var_46_0:Find("BG"), not var_46_4)
	setText(var_46_0:Find("BG/Type"), i18n(var_46_3))
	setScrollText(var_46_0:Find("BG/Name/Text"), var_46_1:GetName())

	local var_46_5

	if var_46_1:GetMaxLimit() > 0 then
		var_46_5 = var_46_1:GetMaxLimit() - var_46_1:GetUsedCount() .. "/" .. var_46_1:GetMaxLimit()
	else
		var_46_5 = "∞"
	end

	local var_46_6 = var_46_1:IsAvaliable()

	setActive(var_46_0:Find("BG/Count"), var_46_6)
	setActive(var_46_0:Find("Completed"), not var_46_6)

	if var_46_6 then
		local var_46_7 = var_0_1.IsFormualCanComposite(var_46_1, arg_46_0.activity)
		local var_46_8 = SummerFeastScene.TransformColor(var_46_7 and "4fb3a3" or "d55a54")

		setTextColor(var_46_0:Find("BG/Count"), var_46_8)
	end

	setText(var_46_0:Find("BG/Count"), var_46_5)
	onButton(arg_46_0, var_46_0, function()
		if not var_46_6 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_composite_invalid"))

			return
		end

		if var_46_4 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_unlock_all_tools"))

			return
		end

		arg_46_0:HideFormulaList()
		arg_46_0:ShowFormulaDetail(var_46_1)
		arg_46_0:DispalyChat({
			"ryza_atellier2",
			"ryza_atellier3",
			"ryza_atellier4"
		})
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_1")
	end, SFX_PANEL)
end

function var_0_0.UpdateRyzaDrop(arg_48_0, arg_48_1, arg_48_2, arg_48_3)
	updateDrop(arg_48_1, arg_48_2)
	SetCompomentEnabled(arg_48_1:Find("icon_bg"), typeof(Image), false)
	setActive(arg_48_1:Find("bg"), false)
	setActive(arg_48_1:Find("icon_bg/frame"), false)
	setActive(arg_48_1:Find("icon_bg/stars"), false)

	local var_48_0 = arg_48_2:getConfig("rarity")

	if arg_48_2.type == DROP_TYPE_EQUIP or arg_48_2.type == DROP_TYPE_EQUIPMENT_SKIN then
		var_48_0 = var_48_0 - 1
	end

	local var_48_1 = "icon_frame_" .. var_48_0

	if arg_48_3 then
		var_48_1 = var_48_1 .. "_small"
	end

	arg_48_0._loader:GetImageSprite(var_0_4, var_48_1, arg_48_1)

	if arg_48_2.type == DROP_TYPE_EQUIP or arg_48_2.type == DROP_TYPE_SPWEAPON then
		onButton(arg_48_0, arg_48_1, function()
			arg_48_0:emit(var_0_0.ON_DROP, arg_48_2)
		end, SFX_PANEL)
	else
		removeOnButton(arg_48_1)
	end
end

local var_0_6 = {
	[var_0_2.TYPE.BASE] = "circle",
	[var_0_2.TYPE.NORMAL] = "hexagon",
	[var_0_2.TYPE.SAIREN] = "doubleHexagon",
	[var_0_2.TYPE.ANY] = "anyHexagon"
}

function var_0_0.ShowFormulaDetail(arg_50_0, arg_50_1)
	setActive(arg_50_0.layerFormulaDetail, true)
	setParent(arg_50_0.layerFormulaOverlay, arg_50_0.top)
	arg_50_0.layerFormulaOverlay:SetSiblingIndex(0)
	setParent(arg_50_0.painting, arg_50_0.layerFormulaOverlay)
	arg_50_0.painting:SetSiblingIndex(0)

	if not arg_50_0.nodePools then
		arg_50_0.nodePools = {
			circle = PoolUtil.New(arg_50_0.layerFormulaDetail:Find("CircleNode").gameObject, 100),
			hexagon = PoolUtil.New(arg_50_0.layerFormulaDetail:Find("HexagonNode").gameObject, 100),
			anyHexagon = PoolUtil.New(arg_50_0.layerFormulaDetail:Find("AnyHexagonNode").gameObject, 100),
			doubleHexagon = PoolUtil.New(arg_50_0.layerFormulaDetail:Find("DoubleHexagonNode").gameObject, 100)
		}

		table.Foreach(arg_50_0.nodePools, function(arg_51_0, arg_51_1)
			setActive(arg_51_1.prefab, false)
		end)
	end

	arg_50_0.pluralRoot = arg_50_0.pluralRoot or pg.PoolMgr.GetInstance().root
	arg_50_0.nodeList = arg_50_0.nodeList or {}

	_.each(arg_50_0.nodeList, function(arg_52_0)
		local var_52_0 = arg_50_0.nodePools[var_0_6[arg_52_0.Data:GetType()]]
		local var_52_1 = tf(arg_52_0.GO)

		SetCompomentEnabled(var_52_1:Find("Item"), typeof(Image), false)

		if not var_52_0:Enqueue(go(arg_52_0.GO)) then
			setParent(go(arg_52_0.GO), arg_50_0.pluralRoot)
			setActive(go(arg_52_0.GO), false)
		end
	end)
	table.clean(arg_50_0.nodeList)
	arg_50_0:InitFormula(arg_50_1)
end

function var_0_0.HideFormulaDetail(arg_53_0)
	if not isActive(arg_53_0.layerFormulaDetail) then
		return
	end

	arg_53_0:HideCandicatePanel()
	setParent(arg_53_0.painting, arg_53_0._tf)
	arg_53_0.painting:SetSiblingIndex(1)
	setParent(arg_53_0.layerFormulaOverlay, arg_53_0.layerFormulaDetail)
	setActive(arg_53_0.layerFormulaDetail, false)

	return true
end

local var_0_7 = {
	{
		0,
		1
	},
	{
		-1,
		1
	},
	{
		-1,
		0
	},
	{
		0,
		-1
	},
	{
		1,
		-1
	},
	{
		1,
		0
	}
}
local var_0_8 = {
	[var_0_1.TYPE.EQUIP] = "text_equip",
	[var_0_1.TYPE.ITEM] = "text_item",
	[var_0_1.TYPE.TOOL] = "text_other",
	[var_0_1.TYPE.OTHER] = "text_other"
}

function var_0_0.InitFormula(arg_54_0, arg_54_1)
	arg_54_0.contextData.formulaId = arg_54_1:GetConfigID()

	local var_54_0 = arg_54_0.layerFormulaOverlay:Find("Description")

	arg_54_0._loader:GetImageSprite(var_0_3, var_0_8[arg_54_1:GetType()], var_54_0:Find("Type"))

	local var_54_1 = {
		type = arg_54_1:GetProduction()[1],
		id = arg_54_1:GetProduction()[2]
	}

	arg_54_0:UpdateRyzaDrop(var_54_0:Find("Icon"), var_54_1)
	setText(var_54_0:Find("Name"), arg_54_1:GetName())
	setText(var_54_0:Find("Description/Text"), arg_54_1:GetDesc())

	local var_54_2 = tostring(arg_54_1:GetMaxLimit() - arg_54_1:GetUsedCount())

	if arg_54_1:GetMaxLimit() < 0 then
		var_54_2 = "∞"
	end

	setText(var_54_0:Find("RestCount/Text"), i18n("ryza_rest_produce_count", var_54_2))
	setActive(arg_54_0.layerMaterialSelect, false)

	local var_54_3 = arg_54_0.layerFormulaDetail:Find("ScrollView/Content")

	setAnchoredPosition(var_54_3, Vector2.zero)
	_.each(arg_54_1:GetCircleList(), function(arg_55_0)
		local var_55_0 = var_0_2.New({
			configId = arg_55_0
		})
		local var_55_1 = arg_54_0.nodePools[var_0_6[var_55_0:GetType()]]:Dequeue()

		var_55_1.name = arg_55_0

		setActive(var_55_1, true)
		setParent(tf(var_55_1), var_54_3)

		local var_55_2 = {
			Change = true,
			Data = var_55_0,
			GO = var_55_1
		}

		table.insert(arg_54_0.nodeList, var_55_2)
	end)

	local var_54_4 = 280
	local var_54_5 = math.deg2Rad * 30
	local var_54_6 = var_54_4 * Vector2.New(math.cos(var_54_5), math.sin(var_54_5))
	local var_54_7 = var_54_4 * Vector2(0, 1)
	local var_54_8 = Vector2.zero

	local function var_54_9(arg_56_0, arg_56_1)
		setAnchoredPosition(arg_56_0.GO, arg_56_1)

		local var_56_0 = arg_56_0.Data:GetNeighbors()

		arg_56_0.links = {}

		_.each(var_56_0, function(arg_57_0)
			local var_57_0 = arg_57_0[1]
			local var_57_1 = arg_57_0[2]
			local var_57_2 = var_0_7[var_57_0]
			local var_57_3 = var_57_2[1] * var_54_6 + var_57_2[2] * var_54_7
			local var_57_4 = _.detect(arg_54_0.nodeList, function(arg_58_0)
				return arg_58_0.Data:GetConfigID() == var_57_1
			end)

			var_57_4.prevLink = {
				(var_57_0 + 2) % 5 + 1,
				arg_56_0
			}
			arg_56_0.links[var_57_0] = var_57_4

			local var_57_5 = arg_56_1 + var_57_3

			var_54_9(var_57_4, var_57_5)

			var_54_8 = Vector2.Max(var_54_8, -var_57_5)
			var_54_8 = Vector2.Max(var_54_8, var_57_5)
		end)
	end

	var_54_9(arg_54_0.nodeList[1], Vector2.zero)
	setSizeDelta(var_54_3, (var_54_8 + Vector2.New(var_54_4, var_54_4)) * 2)
	onButton(arg_54_0, arg_54_0.layerFormulaDetail:Find("Composite"), function()
		if not _.all(arg_54_0.nodeList, function(arg_60_0)
			return arg_60_0.Instance
		end) then
			arg_54_0:ShowMaterialsPreview()

			return
		end

		if not arg_54_0.activity:GetFormulas()[arg_54_0.contextData.formulaId]:IsAvaliable() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_composite_invalid"))

			return
		end

		arg_54_0:ShowCompositeConfirmWindow()
	end, SFX_PANEL)
	onButton(arg_54_0, arg_54_0.layerFormulaDetail:Find("AutoFill"), function()
		local var_61_0 = {}
		local var_61_1 = arg_54_0.activity:GetItems()

		local function var_61_2(arg_62_0)
			local var_62_0 = var_61_0[arg_62_0:GetConfigID()] or Clone(var_61_1[arg_62_0:GetConfigID()])

			assert(var_62_0, "Using Unexist material")

			var_62_0.count = var_62_0.count - 1
			var_61_0[arg_62_0:GetConfigID()] = var_62_0
		end

		local var_61_3 = {}

		_.each(arg_54_0.nodeList, function(arg_63_0)
			if arg_63_0.Instance then
				var_61_2(arg_63_0.Instance)
			else
				table.insert(var_61_3, arg_63_0)
			end
		end)

		if #var_61_3 <= 0 then
			return
		end

		local var_61_4 = true

		local function var_61_5()
			if not var_61_4 then
				return
			end

			arg_54_0:DispalyChat({
				"ryza_atellier5",
				"ryza_atellier6",
				"ryza_atellier7"
			})

			var_61_4 = false
		end

		local var_61_6 = false
		local var_61_7

		local function var_61_8()
			if var_61_7 and coroutine.status(var_61_7) == "suspended" then
				local var_65_0, var_65_1 = coroutine.resume(var_61_7)

				assert(var_65_0, debug.traceback(var_61_7, var_65_1))
			end
		end

		var_61_7 = coroutine.create(function()
			_.each(var_61_3, function(arg_67_0)
				local var_67_0 = arg_67_0.Data

				if var_67_0:GetType() == var_0_2.TYPE.BASE or var_67_0:GetType() == var_0_2.TYPE.SAIREN then
					local var_67_1 = var_67_0:GetLimitItemID()
					local var_67_2 = var_61_0[var_67_1] or var_61_1[var_67_1]

					if var_67_2 and var_67_2.count > 0 then
						var_61_2(var_67_2)
						var_61_5()
						arg_54_0:FillNodeAndPlayAnim(arg_67_0, AtelierMaterial.New({
							count = 1,
							configId = var_67_1
						}), var_61_8, true)
						coroutine.yield()
					else
						var_61_6 = true
					end
				end
			end)

			if not var_61_6 then
				local var_66_0 = false
				local var_66_1 = false

				arg_54_0:DisPlayUnlockEffect(function()
					var_66_0 = true

					if var_66_1 then
						var_61_8()
					end
				end)

				if not var_66_0 then
					var_66_1 = true

					coroutine.yield()
				end

				local var_66_2 = true

				local function var_66_3()
					if not var_66_2 then
						return
					end

					pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_5")

					var_66_2 = false
				end

				local var_66_4 = AtelierMaterial.bindConfigTable()

				local function var_66_5(arg_70_0)
					local var_70_0 = arg_70_0.Data

					for iter_70_0, iter_70_1 in ipairs(var_66_4.all) do
						local var_70_1 = var_61_0[iter_70_1] or var_61_1[iter_70_1]

						if var_70_1 and var_70_1.count > 0 and var_70_1:IsNormal() and var_70_0:CanUseMaterial(var_70_1, arg_54_1) then
							var_61_2(var_70_1)
							var_61_5()
							var_66_3()
							arg_54_0:FillNodeAndPlayAnim(arg_70_0, AtelierMaterial.New({
								count = 1,
								configId = var_70_1:GetConfigID()
							}), true)

							return
						end
					end

					var_61_6 = true
				end

				_.each(var_61_3, function(arg_71_0)
					if arg_71_0.Data:GetType() == var_0_2.TYPE.NORMAL then
						var_66_5(arg_71_0)
					end
				end)
				_.each(var_61_3, function(arg_72_0)
					if arg_72_0.Data:GetType() == var_0_2.TYPE.ANY then
						var_66_5(arg_72_0)
					end
				end)
			end

			if var_61_6 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_material_not_enough"))
			end

			arg_54_0:UpdateFormulaDetail()
		end)

		var_61_8()
	end, SFX_PANEL)
	arg_54_0:UpdateFormulaDetail()
end

function var_0_0.CleanNodeInstance(arg_73_0)
	local var_73_0 = arg_73_0.activity:GetFormulas()[arg_73_0.contextData.formulaId]

	if not var_73_0:IsAvaliable() then
		arg_73_0:HideFormulaDetail()

		arg_73_0.contextData.formulaId = nil

		arg_73_0:ShowFormulaList()

		return
	end

	_.each(arg_73_0.nodeList, function(arg_74_0)
		arg_74_0.Instance = nil
		arg_74_0.Change = true
	end)
	arg_73_0:ShowFormulaDetail(var_73_0)
end

function var_0_0.UpdateFormulaDetail(arg_75_0)
	local var_75_0 = 0
	local var_75_1 = 0
	local var_75_2 = tobool(arg_75_0.unlockAllBase)

	arg_75_0.unlockAllBase = true

	_.each(arg_75_0.nodeList, function(arg_76_0)
		var_75_0 = var_75_0 + 1
		var_75_1 = var_75_1 + (arg_76_0.Instance and 1 or 0)
		arg_75_0.unlockAllBase = arg_75_0.unlockAllBase and (arg_76_0.Data:GetType() ~= var_0_2.TYPE.BASE and arg_76_0.Data:GetType() ~= var_0_2.TYPE.SAIREN or arg_76_0.Instance)
	end)
	_.each(arg_75_0.nodeList, function(arg_77_0)
		local var_77_0 = not arg_75_0.unlockAllBase and arg_77_0.Data:GetType() ~= var_0_2.TYPE.BASE and arg_77_0.Data:GetType() ~= var_0_2.TYPE.SAIREN

		arg_77_0.ChangeLock = arg_77_0.ChangeLock or tobool(arg_77_0.Lock) and not var_77_0
		arg_77_0.Lock = var_77_0
	end)

	local var_75_3 = arg_75_0.unlockAllBase ~= var_75_2

	_.each(arg_75_0.nodeList, function(arg_78_0)
		if var_75_3 then
			arg_78_0.Change = true
		end

		arg_75_0:UpdateNodeView(arg_78_0)
	end)
	setText(arg_75_0.layerFormulaDetail:Find("Bar/Text"), i18n("ryza_tip_put_materials", var_75_1, var_75_0))
	setGray(arg_75_0.layerFormulaDetail:Find("AutoFill"), not arg_75_0.activity:GetFormulas()[arg_75_0.contextData.formulaId]:IsAvaliable())
	setActive(arg_75_0.layerFormulaDetail:Find("Composite/Disabled"), var_75_1 < var_75_0)
end

local var_0_9 = {
	[var_0_2.ELEMENT_TYPE.PYRO] = "laisha_ui_huo",
	[var_0_2.ELEMENT_TYPE.CRYO] = "laisha_ui_bing",
	[var_0_2.ELEMENT_TYPE.ELECTRO] = "laisha_ui_lei",
	[var_0_2.ELEMENT_TYPE.ANEMO] = "laisha_ui_feng",
	[var_0_2.ELEMENT_TYPE.SAIREN] = "laisha_ui_sairen"
}
local var_0_10 = "laisha_ui_wupinshanguang"
local var_0_11 = "laisha_ui_jiesuo"
local var_0_12 = {
	"laisha_ui_lianjie01",
	"laisha_ui_lianjie02",
	"laisha_ui_lianjie_qiehuan"
}

function var_0_0.UpdateNodeView(arg_79_0, arg_79_1)
	local var_79_0 = tf(arg_79_1.GO)

	for iter_79_0 = 1, 6 do
		setActive(var_79_0:Find("Links"):GetChild(iter_79_0 - 1), false)
	end

	local var_79_1 = arg_79_1.Data

	_.each(var_79_1:GetNeighbors(), function(arg_80_0)
		setActive(var_79_0:Find("Links"):GetChild(arg_80_0[1] - 1), true)
	end)

	local var_79_2 = var_79_1:GetElementName()
	local var_79_3 = arg_79_1.Lock

	setActive(var_79_0:Find("Lock"), var_79_3)

	if var_79_3 then
		if var_79_1:GetType() ~= var_0_2.TYPE.ANY then
			arg_79_0._loader:GetImageSprite(var_0_4, "element_" .. var_79_2, var_79_0:Find("Lock/Require/Icon"))
		end

		setText(var_79_0:Find("Lock/Require/Text"), "X" .. var_79_1:GetLevel())
	end

	for iter_79_1 = 3, var_79_1:GetLevel() + 1, -1 do
		local var_79_4 = var_79_0:Find("Slots"):GetChild(iter_79_1 - 1)

		arg_79_0._loader:GetImageSprite(var_0_3, "slot_BLOCKED", var_79_4:Find("Image"))
	end

	local var_79_5 = arg_79_1.Instance

	if not var_79_5 then
		if var_79_1:GetType() == var_0_2.TYPE.ANY then
			setActive(var_79_0:Find("All"), true)
		else
			setActive(var_79_0:Find("Icon"), true)
			arg_79_0._loader:GetImageSprite(var_0_3, "icon_" .. var_79_2, var_79_0:Find("Icon"), true)
		end

		setActive(var_79_0:Find("Item"), false)

		if var_79_1:GetType() == var_0_2.TYPE.BASE or var_79_1:GetType() == var_0_2.TYPE.SAIREN then
			local var_79_6 = AtelierMaterial.New({
				configId = var_79_1:GetLimitItemID()
			})

			setActive(var_79_0:Find("Name"), true)
			setScrollText(var_79_0:Find("Name/Rect/Text"), var_79_6:GetName())
		else
			setActive(var_79_0:Find("Name"), false)
		end

		for iter_79_2 = 1, var_79_1:GetLevel() do
			local var_79_7 = var_79_0:Find("Slots"):GetChild(iter_79_2 - 1)

			arg_79_0._loader:GetImageSprite(var_0_3, "slot_NULL", var_79_7:Find("Image"))
		end
	else
		local var_79_8 = var_79_1:GetRingElement(var_79_5)
		local var_79_9 = var_0_2.ELEMENT_NAME[var_79_8]

		if var_79_1:GetType() == var_0_2.TYPE.ANY then
			setActive(var_79_0:Find("All"), false)
		else
			setActive(var_79_0:Find("Icon"), false)
		end

		setActive(var_79_0:Find("Item"), true)

		local var_79_10

		if var_79_1:GetType() == var_0_2.TYPE.BASE or var_79_1:GetType() == var_0_2.TYPE.SAIREN then
			var_79_10 = var_79_5:GetBaseCircleTransform()
		else
			var_79_10 = var_79_5:GetNormalCircleTransform()
		end

		setLocalScale(var_79_0:Find("Item"), Vector3.New(unpack(var_79_10, 1, 3)))
		setAnchoredPosition(var_79_0:Find("Item"), Vector2.New(unpack(var_79_10, 4, 5)))
		arg_79_0._loader:GetImageSprite(var_79_5:GetIconPath(), "", var_79_0:Find("Item"), true)
		setActive(var_79_0:Find("Name"), true)
		setScrollText(var_79_0:Find("Name/Rect/Text"), var_79_5:GetName())

		for iter_79_3 = 1, var_79_1:GetLevel() do
			local var_79_11 = var_79_0:Find("Slots"):GetChild(iter_79_3 - 1)

			arg_79_0._loader:GetImageSprite(var_0_3, "slot_" .. var_79_9, var_79_11:Find("Image"))
		end
	end

	local var_79_12 = var_79_0:Find("Ring")

	setImageColor(var_79_12, var_79_1:GetElementRingColor(var_79_5))

	if arg_79_1.Change then
		local var_79_13 = arg_79_1.Data:GetRingElement(var_79_5)

		if var_79_3 then
			var_79_13 = nil
		end

		arg_79_0._loader:RemoveInst(var_79_12)

		if var_0_9[var_79_13] then
			local var_79_14 = arg_79_1.Data:GetType() == var_0_2.TYPE.BASE and "_o" or "_6"

			arg_79_0._loader:RegisterInst(var_79_12, arg_79_0._loader:GetPrefab("ui/" .. var_0_9[var_79_13] .. var_79_14, "", true, function(arg_81_0)
				setParent(arg_81_0, var_79_12)
				setAnchoredPosition(arg_81_0, Vector2.zero)
			end))
		end

		table.Foreach(arg_79_1.links, function(arg_82_0, arg_82_1)
			local var_82_0 = var_79_0:Find("Links/" .. arg_82_0)
			local var_82_1 = var_0_12[3]

			if arg_82_1.Lock and var_79_3 then
				var_82_1 = var_0_12[1]
			elseif not arg_82_1.Lock and not var_79_3 then
				var_82_1 = var_0_12[2]
			end

			arg_79_0._loader:RemoveInst(var_79_12)
			arg_79_0._loader:RegisterInst(var_79_12, arg_79_0._loader:GetPrefab("ui/" .. var_82_1, "", true, function(arg_83_0)
				setParent(arg_83_0, var_82_0:Find("Link"))
				setAnchoredPosition(arg_83_0, Vector2.New(0, -15))
			end))
		end)

		arg_79_1.Change = nil
	end

	if arg_79_1.ChangeInstance then
		local var_79_15 = var_79_0:Find("Item")

		arg_79_0._loader:RemoveInst(var_79_0)

		if var_79_5 then
			arg_79_0._loader:RegisterInst(var_79_0, arg_79_0._loader:GetPrefab("ui/" .. var_0_10, "", true, function(arg_84_0)
				setParent(arg_84_0, var_79_15)
				setAnchoredPosition(arg_84_0, Vector2.zero)
			end))
		end

		arg_79_1.ChangeInstance = nil
	end

	onButton(arg_79_0, var_79_0, function()
		if var_79_3 then
			return
		end

		local var_85_0 = arg_79_0.layerMaterialSelect:Find("TargetBG")

		var_85_0.localRotation = Quaternion.identity

		local var_85_1 = var_79_1:GetType() == var_0_2.TYPE.BASE and 300 or 245

		setSizeDelta(var_85_0, {
			x = var_85_1,
			y = var_85_1
		})

		local var_85_2 = arg_79_0.layerMaterialSelect:Find("Target")

		arg_79_0:ShowCandicatePanel()

		local var_85_3 = tf(Instantiate(var_79_0))

		SetCompomentEnabled(var_85_3, typeof(Button), false)
		setParent(var_85_3, var_85_2)
		setAnchoredPosition(var_85_3, Vector2.zero)

		for iter_85_0 = 1, 6 do
			setActive(var_85_3:Find("Links"):GetChild(iter_85_0 - 1), false)
		end

		local var_85_4 = var_85_2.anchoredPosition
		local var_85_5 = arg_79_0.layerFormulaDetail:Find("ScrollView/Content")
		local var_85_6 = var_79_0.anchoredPosition + arg_79_0.layerFormulaDetail:Find("ScrollView").anchoredPosition

		setAnchoredPosition(var_85_5, var_85_4 - var_85_6)

		arg_79_0.candicateTarget = arg_79_1

		GetComponent(var_85_0, typeof(Animator)):SetBool("Selecting", true)
		arg_79_0:UpdateCandicatePanel()
	end, SFX_PANEL)
end

function var_0_0.FillNodeAndPlayAnim(arg_86_0, arg_86_1, arg_86_2, arg_86_3, arg_86_4)
	arg_86_0:LoadingOn()

	arg_86_1.ChangeInstance = arg_86_1.ChangeInstance or tobool(arg_86_1.Instance) ~= tobool(arg_86_2)
	arg_86_1.Instance = arg_86_2
	arg_86_1.Change = true

	local var_86_0 = {}
	local var_86_1 = {}

	seriesAsync({
		function(arg_87_0)
			table.ParallelIpairsAsync({
				"ui/laisha_ui_wupinzhiru",
				"ui/laisha_ui_baoshi"
			}, function(arg_88_0, arg_88_1, arg_88_2)
				var_86_0[arg_88_0] = arg_86_0._loader:GetPrefab(arg_88_1, "", true, function(arg_89_0)
					setParent(arg_89_0, tf(arg_86_1.GO))
					setAnchoredPosition(arg_89_0, Vector2.zero)

					var_86_1[arg_88_0] = arg_89_0

					setActive(arg_89_0, false)
					arg_88_2()
				end)
			end, arg_87_0)
		end,
		function(arg_90_0)
			setActive(var_86_1[1], true)
			arg_86_0:managedTween(LeanTween.delayedCall, function()
				if not arg_86_4 then
					arg_86_0:UpdateFormulaDetail()
				else
					arg_86_0:UpdateNodeView(arg_86_1)
				end

				pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_4")
				arg_90_0()
			end, 0.2, nil)
		end,
		function(arg_92_0)
			setActive(var_86_1[2], true)
			arg_86_0:managedTween(LeanTween.delayedCall, function()
				arg_92_0()
			end, 0.5, nil)
		end,
		function(arg_94_0)
			arg_86_0._loader:CancelRequest(var_86_0[1])
			arg_86_0._loader:CancelRequest(var_86_0[2])
			arg_86_0:LoadingOff()
			existCall(arg_86_3)
		end
	})
end

function var_0_0.DisPlayUnlockEffect(arg_95_0, arg_95_1)
	arg_95_0.unlockAllBase = true

	_.each(arg_95_0.nodeList, function(arg_96_0)
		arg_95_0.unlockAllBase = arg_95_0.unlockAllBase and (arg_96_0.Data:GetType() ~= var_0_2.TYPE.BASE and arg_96_0.Data:GetType() ~= var_0_2.TYPE.SAIREN or arg_96_0.Instance)
	end)
	_.each(arg_95_0.nodeList, function(arg_97_0)
		local var_97_0 = not arg_95_0.unlockAllBase and arg_97_0.Data:GetType() ~= var_0_2.TYPE.BASE and arg_97_0.Data:GetType() ~= var_0_2.TYPE.SAIREN

		arg_97_0.ChangeLock = arg_97_0.ChangeLock or tobool(arg_97_0.Lock) and not var_97_0
		arg_97_0.Lock = var_97_0
	end)

	if not _.any(arg_95_0.nodeList, function(arg_98_0)
		return arg_98_0.ChangeLock
	end) then
		existCall(arg_95_1)

		return
	end

	arg_95_0:LoadingOn()

	local var_95_0 = {}

	_.each(arg_95_0.nodeList, function(arg_99_0)
		local var_99_0 = tf(arg_99_0.GO)

		if arg_99_0.ChangeLock then
			if arg_99_0.prevLink then
				arg_99_0.prevLink[2].Change = true
			end

			local var_99_1 = arg_95_0._loader:GetPrefab("ui/" .. var_0_11, "", true, function(arg_100_0)
				setParent(arg_100_0, var_99_0)
				setAnchoredPosition(arg_100_0, Vector2.zero)
			end)

			table.insert(var_95_0, var_99_1)

			arg_99_0.ChangeLock = nil
		end
	end)
	arg_95_0:managedTween(LeanTween.delayedCall, function()
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_3")
	end, 0.7, nil)
	arg_95_0:managedTween(LeanTween.delayedCall, function()
		_.each(var_95_0, function(arg_103_0)
			arg_95_0._loader:CancelRequest(arg_103_0)
		end)
		arg_95_0:LoadingOff()
		existCall(arg_95_1)
	end, 1.7, nil)
end

function var_0_0.ShowCandicatePanel(arg_104_0)
	arg_104_0:DispalyChat({
		"ryza_atellier2",
		"ryza_atellier3",
		"ryza_atellier4"
	})
	pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_1")
	pg.UIMgr.GetInstance():BlurPanel(arg_104_0.top)
	setActive(arg_104_0.layerMaterialSelect, true)
	SetCompomentEnabled(arg_104_0.layerFormulaDetail:Find("ScrollView"), typeof(ScrollRect), false)
	removeAllChildren(arg_104_0.layerMaterialSelect:Find("Target"))
end

function var_0_0.CloseCandicatePanel(arg_105_0)
	arg_105_0:LoadingOn()

	local var_105_0 = GetComponent(arg_105_0.layerMaterialSelect:Find("TargetBG"), typeof(DftAniEvent))

	var_105_0:SetEndEvent(function()
		arg_105_0:LoadingOff()
		arg_105_0:HideCandicatePanel()
		var_105_0:SetEndEvent(nil)
	end)
	GetComponent(arg_105_0.layerMaterialSelect:Find("TargetBG"), typeof(Animator)):SetBool("Selecting", false)
end

function var_0_0.HideCandicatePanel(arg_107_0)
	if not isActive(arg_107_0.layerMaterialSelect) then
		return
	end

	pg.UIMgr.GetInstance():OverlayPanel(arg_107_0.top)
	arg_107_0.painting:SetSiblingIndex(1)
	setActive(arg_107_0.layerMaterialSelect, false)
	removeAllChildren(arg_107_0.layerMaterialSelect:Find("Target"))
	SetCompomentEnabled(arg_107_0.layerFormulaDetail:Find("ScrollView"), typeof(ScrollRect), true)

	arg_107_0.candicateTarget = nil

	return true
end

function var_0_0.UpdateCandicatePanel(arg_108_0)
	arg_108_0.candicates = {}

	local var_108_0 = arg_108_0.activity:GetItems()
	local var_108_1 = arg_108_0.activity:GetFormulas()[arg_108_0.contextData.formulaId]
	local var_108_2 = AtelierMaterial.bindConfigTable()
	local var_108_3 = _.map(var_108_2.all, function(arg_109_0)
		local var_109_0 = var_108_0[arg_109_0] or AtelierMaterial.New({
			configId = arg_109_0
		})

		if arg_108_0.candicateTarget.Data:CanUseMaterial(var_109_0, var_108_1) then
			if var_108_0[arg_109_0] then
				var_109_0 = AtelierMaterial.New({
					configId = arg_109_0,
					count = var_108_0[arg_109_0].count
				})
				var_109_0.count = _.reduce(arg_108_0.nodeList, var_109_0.count, function(arg_110_0, arg_110_1)
					if arg_110_1.Instance and arg_110_1.Instance:GetConfigID() == arg_109_0 then
						arg_110_0 = arg_110_0 - 1
					end

					return arg_110_0
				end)
			end

			return var_109_0
		end
	end)

	table.sort(var_108_3, function(arg_111_0, arg_111_1)
		if arg_111_0.count * arg_111_1.count == 0 and arg_111_0.count - arg_111_1.count ~= 0 then
			return arg_111_0.count < arg_111_1.count
		else
			return arg_111_0:GetConfigID() < arg_111_1:GetConfigID()
		end
	end)
	_.each(var_108_3, function(arg_112_0)
		for iter_112_0 = 1, math.max(arg_112_0.count, 1) do
			table.insert(arg_108_0.candicates, arg_112_0)
		end
	end)
	arg_108_0.candicatesRect:SetTotalCount(#arg_108_0.candicates, 0)
end

function var_0_0.UpdateCandicateItem(arg_113_0, arg_113_1, arg_113_2)
	local var_113_0 = tf(arg_113_2)
	local var_113_1 = arg_113_0.candicates[arg_113_1]

	arg_113_0:UpdateRyzaItem(var_113_0:Find("IconBG"), var_113_1, true)

	local var_113_2 = var_113_1.count <= 0

	setActive(var_113_0:Find("IconBG/Lack"), var_113_2)
	onButton(arg_113_0, var_113_0, function()
		if var_113_2 then
			var_113_1 = CreateShell(var_113_1)
			var_113_1.count = false

			arg_113_0:ShowItemDetail(var_113_1)
		else
			arg_113_0:DispalyChat({
				"ryza_atellier5",
				"ryza_atellier6",
				"ryza_atellier7"
			})
			pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_2")

			local var_114_0 = arg_113_0.candicateTarget

			arg_113_0:HideCandicatePanel()
			seriesAsync({
				function(arg_115_0)
					arg_113_0:FillNodeAndPlayAnim(var_114_0, AtelierMaterial.New({
						count = 1,
						configId = var_113_1:GetConfigID()
					}), arg_115_0, true)
				end,
				function(arg_116_0)
					arg_113_0:DisPlayUnlockEffect(arg_116_0)
				end,
				function(arg_117_0)
					arg_113_0:UpdateFormulaDetail()
				end
			})
		end
	end, SFX_PANEL)
end

function var_0_0.UpdateRyzaItem(arg_118_0, arg_118_1, arg_118_2, arg_118_3)
	local var_118_0 = "icon_frame_" .. arg_118_2:GetRarity()

	if arg_118_3 then
		var_118_0 = var_118_0 .. "_small"
	end

	arg_118_0._loader:GetImageSprite(var_0_4, var_118_0, arg_118_1)
	arg_118_0._loader:GetImageSprite(arg_118_2:GetIconPath(), "", arg_118_1:Find("Icon"))

	if not IsNil(arg_118_1:Find("Lv")) then
		setText(arg_118_1:Find("Lv/Text"), arg_118_2:GetLevel())
	end

	local var_118_1 = arg_118_2:GetProps()
	local var_118_2 = CustomIndexLayer.Clone2Full(arg_118_1:Find("List"), #var_118_1)

	for iter_118_0, iter_118_1 in ipairs(var_118_2) do
		arg_118_0._loader:GetImageSprite(var_0_4, "element_" .. var_0_2.ELEMENT_NAME[var_118_1[iter_118_0]], iter_118_1)
	end

	if not IsNil(arg_118_1:Find("Text")) then
		setText(arg_118_1:Find("Text"), arg_118_2.count)
	end
end

function var_0_0.ShowItemDetail(arg_119_0, arg_119_1)
	arg_119_0:emit(AtelierMaterialDetailMediator.SHOW_DETAIL, arg_119_1)
end

local var_0_13 = 41
local var_0_14 = 5

function var_0_0.ShowCompositeConfirmWindow(arg_120_0)
	setActive(arg_120_0.layerCompositeConfirm, true)
	pg.UIMgr.GetInstance():BlurPanel(arg_120_0.layerCompositeConfirm)

	local var_120_0 = 1
	local var_120_1 = {}
	local var_120_2 = {}

	_.each(arg_120_0.nodeList, function(arg_121_0)
		local var_121_0 = arg_121_0.Instance:GetConfigID()

		table.insert(var_120_1, {
			key = arg_121_0.Data:GetConfigID(),
			value = var_121_0
		})

		var_120_2[var_121_0] = (var_120_2[var_121_0] or 0) + 1
	end)
	onButton(arg_120_0, arg_120_0.layerCompositeConfirm:Find("Window/Confirm"), function()
		arg_120_0:emit(GAME.COMPOSITE_ATELIER_RECIPE, var_120_1, var_120_0)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_6")
	end, SFX_PANEL)

	local var_120_3 = arg_120_0.activity:GetFormulas()[arg_120_0.contextData.formulaId]
	local var_120_4 = var_120_3:GetMaxLimit() ~= 1
	local var_120_5 = var_120_3:GetMaxLimit() > 0 and var_120_3:GetMaxLimit() - var_120_3:GetUsedCount() or 10000
	local var_120_6 = arg_120_0.activity:GetItems()

	for iter_120_0, iter_120_1 in pairs(var_120_2) do
		local var_120_7 = var_120_6[iter_120_0] and var_120_6[iter_120_0].count or 0

		var_120_5 = math.min(var_120_5, math.floor(var_120_7 / iter_120_1))
	end

	local var_120_8 = var_120_5
	local var_120_9 = {
		1,
		var_120_4 and var_120_8 or 1
	}
	local var_120_10 = Drop.New({
		type = var_120_3:GetProduction()[1],
		id = var_120_3:GetProduction()[2]
	})

	arg_120_0:UpdateRyzaDrop(arg_120_0.layerCompositeConfirm:Find("Window/Icon"), var_120_10)

	local var_120_11 = arg_120_0.layerCompositeConfirm:Find("Window/Counters")
	local var_120_12 = var_120_10:getConfig("name")

	setActive(var_120_11, var_120_4)

	if var_120_4 then
		setAnchoredPosition(arg_120_0.layerCompositeConfirm:Find("Window/Icon"), {
			y = var_0_13
		})

		local function var_120_13()
			setText(var_120_11:Find("Number"), var_120_0)
			setText(arg_120_0.layerCompositeConfirm:Find("Window/Text"), i18n("ryza_composite_confirm", var_120_12, var_120_0))
		end

		var_120_13()
		onButton(arg_120_0, var_120_11:Find("Plus"), function()
			local var_124_0 = var_120_0

			var_120_0 = var_120_0 + 1
			var_120_0 = math.clamp(var_120_0, var_120_9[1], var_120_9[2])

			if var_124_0 == var_120_0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_max_composite_count"))

				return
			end

			var_120_13()
		end)
		onButton(arg_120_0, var_120_11:Find("Minus"), function()
			var_120_0 = var_120_0 - 1
			var_120_0 = math.clamp(var_120_0, var_120_9[1], var_120_9[2])

			var_120_13()
		end)
		onButton(arg_120_0, var_120_11:Find("Plus10"), function()
			local var_126_0 = var_120_0

			var_120_0 = var_120_0 + 10
			var_120_0 = math.clamp(var_120_0, var_120_9[1], var_120_9[2])

			if var_126_0 == var_120_0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_max_composite_count"))

				return
			end

			var_120_13()
		end)
		onButton(arg_120_0, var_120_11:Find("Minus10"), function()
			var_120_0 = var_120_0 - 10
			var_120_0 = math.clamp(var_120_0, var_120_9[1], var_120_9[2])

			var_120_13()
		end)
	else
		setAnchoredPosition(arg_120_0.layerCompositeConfirm:Find("Window/Icon"), {
			y = var_0_14
		})
		setText(arg_120_0.layerCompositeConfirm:Find("Window/Text"), i18n("ryza_composite_confirm_single", var_120_12, var_120_0))
	end
end

function var_0_0.HideCompositeConfirmWindow(arg_128_0)
	if not isActive(arg_128_0.layerCompositeConfirm) then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(arg_128_0.layerCompositeConfirm, arg_128_0._tf)
	setActive(arg_128_0.layerCompositeConfirm, false)

	return true
end

local var_0_15 = "laisha_lianjin"

function var_0_0.OnCompositeResult(arg_129_0, arg_129_1)
	arg_129_0:LoadingOn()
	arg_129_0:DispalyChat({
		"ryza_atellier8",
		"ryza_atellier9"
	})

	local var_129_0 = 1.5
	local var_129_1 = 0.5

	if arg_129_0.CompositeResult then
		arg_129_0._loader:CancelRequest(arg_129_0.CompositeResult)

		arg_129_0.CompositeResult = nil
	end

	arg_129_0.CompositeResult = arg_129_0._loader:GetPrefab("ui/" .. var_0_15, "", true, function(arg_130_0)
		pg.UIMgr.GetInstance():OverlayPanel(tf(arg_130_0))
		setAnchoredPosition(arg_130_0, Vector2.zero)
		arg_129_0:managedTween(LeanTween.alphaCanvas, nil, GetComponent(arg_129_0._tf, typeof(CanvasGroup)), 0, var_129_0):setFrom(1)
		arg_129_0:managedTween(LeanTween.alphaCanvas, nil, GetComponent(arg_129_0.top, typeof(CanvasGroup)), 0, var_129_0):setFrom(1)
		arg_129_0:managedTween(LeanTween.alphaCanvas, nil, GetComponent(arg_129_0.layerCompositeConfirm, typeof(CanvasGroup)), 0, var_129_0):setFrom(1)
		arg_129_0:managedTween(LeanTween.delayedCall, function()
			arg_129_0:HideCompositeConfirmWindow()
			setCanvasGroupAlpha(arg_129_0.layerCompositeConfirm, 1)
			arg_129_0:CleanNodeInstance()
			arg_129_0:ShowCompositeResult(arg_129_1)
			arg_129_0:DispalyChat({
				"ryza_atellier10",
				"ryza_atellier11"
			})
			arg_129_0:managedTween(LeanTween.alphaCanvas, nil, GetComponent(arg_129_0._tf, typeof(CanvasGroup)), 1, var_129_1):setFrom(0)
			arg_129_0:managedTween(LeanTween.alphaCanvas, nil, GetComponent(arg_129_0.top, typeof(CanvasGroup)), 1, var_129_1):setFrom(0)
			arg_129_0:managedTween(LeanTween.alphaCanvas, nil, GetOrAddComponent(arg_129_0.layerCompositeResult, typeof(CanvasGroup)), 1, var_129_1):setFrom(0)
			arg_129_0:managedTween(LeanTween.delayedCall, function()
				arg_129_0:LoadingOff()
				pg.UIMgr.GetInstance():UnOverlayPanel(tf(arg_130_0), arg_129_0._tf)

				if arg_129_0.CompositeResult then
					arg_129_0._loader:CancelRequest(arg_129_0.CompositeResult)

					arg_129_0.CompositeResult = nil
				end
			end, go(arg_129_0.layerCompositeResult), var_129_1, nil)
		end, go(arg_129_0.layerCompositeResult), var_129_0, nil)
	end)
end

function var_0_0.ShowCompositeResult(arg_133_0, arg_133_1)
	setActive(arg_133_0.layerCompositeResult, true)
	pg.UIMgr.GetInstance():BlurPanel(arg_133_0.layerCompositeResult)

	local var_133_0 = arg_133_1[1]

	if var_133_0 == nil then
		return
	end

	arg_133_0:UpdateRyzaDrop(arg_133_0.layerCompositeResult:Find("Window/Icon"), var_133_0)
	setScrollText(arg_133_0.layerCompositeResult:Find("Window/NameBG/Rect/Name"), var_133_0:getName())
	setText(arg_133_0.layerCompositeResult:Find("Window/CountBG/Text"), var_133_0.count)
end

function var_0_0.HideCompositeResult(arg_134_0)
	if not isActive(arg_134_0.layerCompositeResult) then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(arg_134_0.layerCompositeResult, arg_134_0._tf)
	setActive(arg_134_0.layerCompositeResult, false)

	if pg.NewStoryMgr.GetInstance():IsPlayed("NG0032") then
		pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0033", {
			2
		})
	end

	return true
end

function var_0_0.ShowStoreHouseWindow(arg_135_0)
	setActive(arg_135_0.layerStoreHouse, true)
	pg.UIMgr.GetInstance():BlurPanel(arg_135_0.layerStoreHouse)

	local var_135_0 = _.filter(_.values(arg_135_0.activity:GetItems()), function(arg_136_0)
		return arg_136_0.count > 0
	end)

	table.sort(var_135_0, function(arg_137_0, arg_137_1)
		return arg_137_0:GetConfigID() < arg_137_1:GetConfigID()
	end)
	setActive(arg_135_0.layerStoreHouse:Find("Window/Empty"), #var_135_0 == 0)
	setActive(arg_135_0.layerStoreHouse:Find("Window/ScrollView"), #var_135_0 > 0)

	if #var_135_0 == 0 then
		return
	end

	function arg_135_0.storehouseRect.onUpdateItem(arg_138_0, arg_138_1)
		arg_138_0 = arg_138_0 + 1

		local var_138_0 = tf(arg_138_1)
		local var_138_1 = var_135_0[arg_138_0]

		arg_135_0:UpdateRyzaItem(var_138_0:Find("IconBG"), var_138_1)
		setScrollText(var_138_0:Find("NameBG/Rect/Name"), var_138_1:GetName())
		onButton(arg_135_0, var_138_0, function()
			arg_135_0:ShowItemDetail(var_138_1)
		end, SFX_PANEL)
	end

	arg_135_0.storehouseRect:SetTotalCount(#var_135_0)
end

function var_0_0.CloseStoreHouseWindow(arg_140_0)
	arg_140_0.contextData.showStoreHouse = nil

	return arg_140_0:HideStoreHouseWindow()
end

function var_0_0.HideStoreHouseWindow(arg_141_0)
	if not isActive(arg_141_0.layerStoreHouse) then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(arg_141_0.layerStoreHouse, arg_141_0._tf)
	setActive(arg_141_0.layerStoreHouse, false)

	return true
end

function var_0_0.ShowMaterialsPreview(arg_142_0)
	setActive(arg_142_0.layerMaterialsPreview, true)
	pg.UIMgr.GetInstance():BlurPanel(arg_142_0.layerMaterialsPreview)

	local var_142_0 = arg_142_0.activity:GetItems()
	local var_142_1 = arg_142_0.activity:GetFormulas()[arg_142_0.contextData.formulaId]
	local var_142_2 = AtelierMaterial.bindConfigTable()
	local var_142_3 = {}
	local var_142_4 = {}
	local var_142_5 = {}

	local function var_142_6(arg_143_0)
		local var_143_0 = var_142_5[arg_143_0:GetConfigID()] or Clone(var_142_0[arg_143_0:GetConfigID()])

		assert(var_143_0, "Using Unexist material")

		var_143_0.count = var_143_0.count - 1
		var_142_5[arg_143_0:GetConfigID()] = var_143_0
	end

	_.each(arg_142_0.nodeList, function(arg_144_0)
		local var_144_0 = arg_144_0.Data

		if var_144_0:GetType() == var_0_2.TYPE.BASE or var_144_0:GetType() == var_0_2.TYPE.SAIREN then
			local var_144_1 = var_144_0:GetLimitItemID()
			local var_144_2 = var_142_5[var_144_1] or var_142_0[var_144_1]

			if var_144_2 and var_144_2.count > 0 then
				local var_144_3 = AtelierMaterial.New({
					configId = var_144_1
				})

				var_144_3.count = false

				table.insert(var_142_3, var_144_3)
				var_142_6(var_144_2)
			else
				local var_144_4 = AtelierMaterial.New({
					configId = var_144_1
				})

				var_144_4.count = false

				table.insert(var_142_4, var_144_4)
			end
		end
	end)

	local function var_142_7(arg_145_0)
		if arg_145_0.Instance then
			local var_145_0 = AtelierMaterial.New({
				configId = arg_145_0.Instance:GetConfigID()
			})

			var_145_0.count = false

			table.insert(var_142_3, var_145_0)
			var_142_6(arg_145_0.Instance)

			return
		end

		local var_145_1 = arg_145_0.Data
		local var_145_2

		for iter_145_0, iter_145_1 in ipairs(var_142_2.all) do
			local var_145_3 = var_142_5[iter_145_1] or var_142_0[iter_145_1] or AtelierMaterial.New({
				configId = iter_145_1
			})

			if var_145_3:IsNormal() and var_145_1:CanUseMaterial(var_145_3, var_142_1) then
				var_145_2 = var_145_2 or iter_145_1

				if var_145_3.count > 0 then
					local var_145_4 = AtelierMaterial.New({
						configId = iter_145_1
					})

					var_145_4.count = false

					table.insert(var_142_3, var_145_4)
					var_142_6(var_145_3)

					return
				end
			end
		end

		local var_145_5 = AtelierMaterial.New({
			configId = var_145_2
		})

		var_145_5.count = false

		table.insert(var_142_4, var_145_5)
	end

	_.each(arg_142_0.nodeList, function(arg_146_0)
		if arg_146_0.Data:GetType() == var_0_2.TYPE.NORMAL then
			var_142_7(arg_146_0)
		end
	end)
	_.each(arg_142_0.nodeList, function(arg_147_0)
		if arg_147_0.Data:GetType() == var_0_2.TYPE.ANY then
			var_142_7(arg_147_0)
		end
	end)

	local function var_142_8(arg_148_0, arg_148_1)
		return arg_148_0:GetConfigID() < arg_148_1:GetConfigID()
	end

	table.sort(var_142_3, var_142_8)
	table.sort(var_142_4, var_142_8)

	local function var_142_9()
		local var_149_0 = arg_142_0.layerMaterialsPreview:Find("Frame/Scroll/Content/Owned/List")

		setActive(var_149_0.parent, #var_142_3 > 0)

		if #var_142_3 == 0 then
			return
		end

		local var_149_1 = CustomIndexLayer.Clone2Full(var_149_0, #var_142_3)

		table.Foreach(var_149_1, function(arg_150_0, arg_150_1)
			local var_150_0 = var_142_3[arg_150_0]

			arg_142_0:UpdateRyzaItem(arg_150_1:Find("IconBG"), var_150_0, true)
			onButton(arg_142_0, arg_150_1, function()
				arg_142_0:ShowItemDetail(var_150_0)
			end, SFX_PANEL)
		end)
	end

	local function var_142_10()
		local var_152_0 = arg_142_0.layerMaterialsPreview:Find("Frame/Scroll/Content/Lack/List")

		setActive(var_152_0.parent, #var_142_4 > 0)

		if #var_142_4 == 0 then
			return
		end

		local var_152_1 = CustomIndexLayer.Clone2Full(var_152_0, #var_142_4)

		table.Foreach(var_152_1, function(arg_153_0, arg_153_1)
			local var_153_0 = var_142_4[arg_153_0]

			arg_142_0:UpdateRyzaItem(arg_153_1:Find("IconBG"), var_153_0, true)
			onButton(arg_142_0, arg_153_1, function()
				arg_142_0:ShowItemDetail(var_153_0)
			end, SFX_PANEL)
		end)
	end

	var_142_9()
	var_142_10()
end

function var_0_0.HideMaterialsPreview(arg_155_0)
	if not isActive(arg_155_0.layerMaterialsPreview) then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(arg_155_0.layerMaterialsPreview, arg_155_0._tf)
	setActive(arg_155_0.layerMaterialsPreview, false)

	return true
end

function var_0_0.OnReceiveFormualRequest(arg_156_0, arg_156_1)
	arg_156_0:HideCandicatePanel()
	arg_156_0:HideCompositeConfirmWindow()
	arg_156_0:HideCompositeResult()
	arg_156_0:HideMaterialsPreview()
	arg_156_0:CloseStoreHouseWindow()
	arg_156_0:HideFormulaList()

	local var_156_0 = arg_156_0.activity:GetFormulas()[arg_156_1]

	arg_156_0:ShowFormulaDetail(var_156_0)
end

function var_0_0.DispalyChat(arg_157_0, arg_157_1)
	arg_157_0:HideChat()
	setActive(arg_157_0.chat, true)

	arg_157_0.chatTween = LeanTween.delayedCall(go(arg_157_0.chat), 4, System.Action(function()
		arg_157_0:HideChat()
	end)).uniqueId

	local var_157_0 = arg_157_1[math.random(#arg_157_1)]
	local var_157_1 = pg.gametip.ryza_composite_words.tip
	local var_157_2 = _.detect(var_157_1, function(arg_159_0)
		return arg_159_0[1] == var_157_0
	end)
	local var_157_3 = var_157_2 and var_157_2[2]

	setText(arg_157_0.chat:Find("Text"), var_157_3)

	local var_157_4 = 1090001
	local var_157_5 = "event:/cv/" .. var_157_4 .. "/" .. var_157_0

	arg_157_0:PlaySound(var_157_5)
end

function var_0_0.HideChat(arg_160_0)
	if arg_160_0.chatTween then
		LeanTween.cancel(arg_160_0.chatTween)

		arg_160_0.chatTween = nil
	end

	setActive(arg_160_0.chat, false)
end

function var_0_0.PlaySound(arg_161_0, arg_161_1, arg_161_2)
	if not arg_161_0.playbackInfo or arg_161_1 ~= arg_161_0.prevCvPath or arg_161_0.playbackInfo.channelPlayer == nil then
		arg_161_0:StopSound()
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(arg_161_1, function(arg_162_0)
			if arg_162_0 then
				arg_161_0.playbackInfo = arg_162_0

				arg_161_0.playbackInfo:SetIgnoreAutoUnload(true)

				if arg_161_2 then
					arg_161_2(arg_161_0.playbackInfo.cueInfo)
				end
			elseif arg_161_2 then
				arg_161_2()
			end
		end)

		arg_161_0.prevCvPath = arg_161_1

		if arg_161_0.playbackInfo == nil then
			return nil
		end

		return arg_161_0.playbackInfo.cueInfo
	elseif arg_161_0.playbackInfo then
		arg_161_0.playbackInfo:PlaybackStop()
		arg_161_0.playbackInfo:SetStartTimeAndPlay()

		if arg_161_2 then
			arg_161_2(arg_161_0.playbackInfo.cueInfo)
		end

		return arg_161_0.playbackInfo.cueInfo
	elseif arg_161_2 then
		arg_161_2()
	end

	return nil
end

function var_0_0.StopSound(arg_163_0)
	if arg_163_0.playbackInfo then
		pg.CriMgr.GetInstance():StopPlaybackInfoForce(arg_163_0.playbackInfo)
		arg_163_0.playbackInfo:SetIgnoreAutoUnload(false)
	end
end

function var_0_0.ClearSound(arg_164_0)
	arg_164_0:StopSound()

	if arg_164_0.playbackInfo then
		arg_164_0.playbackInfo:Dispose()

		arg_164_0.playbackInfo = nil
	end
end

function var_0_0.LoadingOn(arg_165_0)
	if arg_165_0.animating then
		return
	end

	arg_165_0.animating = true

	pg.UIMgr.GetInstance():LoadingOn(false)
end

function var_0_0.LoadingOff(arg_166_0)
	if not arg_166_0.animating then
		return
	end

	pg.UIMgr.GetInstance():LoadingOff()

	arg_166_0.animating = false
end

function var_0_0.willExit(arg_167_0)
	arg_167_0:LoadingOff()
	arg_167_0:HideChat()
	arg_167_0:ClearSound()
	arg_167_0:HideStoreHouseWindow()
	arg_167_0:HideMaterialsPreview()
	arg_167_0:HideCompositeResult()
	arg_167_0:HideCompositeConfirmWindow()
	arg_167_0:HideCandicatePanel()
	arg_167_0:HideFormulaDetail()
	arg_167_0:HideFormulaList()
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_167_0.top, arg_167_0._tf)

	if arg_167_0.nodePools then
		for iter_167_0, iter_167_1 in pairs(arg_167_0.nodePools) do
			iter_167_1:ClearItems()
		end
	end
end

return var_0_0
