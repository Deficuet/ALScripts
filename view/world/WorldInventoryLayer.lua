local var_0_0 = class("WorldInventoryLayer", import("..base.BaseUI"))
local var_0_1 = require("view.equipment.EquipmentSortCfg")

var_0_0.PAGE = {
	Equipment = 2,
	Property = 1,
	Material = 3
}

function var_0_0.getUIName(arg_1_0)
	return "WorldInventoryUI"
end

function var_0_0.init(arg_2_0)
	function arg_2_0.itemUpdateListenerFunc(...)
		arg_2_0:setItemList(arg_2_0.inventoryProxy:GetItemList())
	end

	arg_2_0.blurPanel = arg_2_0._tf:Find("adapt/blur_panel")
	arg_2_0.backBtn = arg_2_0.blurPanel:Find("adapt/top/back_btn")
	arg_2_0.topItems = arg_2_0._tf:Find("adapt/topItems")
	arg_2_0.itemView = arg_2_0._tf:Find("adapt/item_scrollview")
	arg_2_0.equipmentView = arg_2_0._tf:Find("adapt/equipment_scrollview")
	arg_2_0.materialtView = arg_2_0._tf:Find("adapt/material_scrollview")

	local var_2_0
	local var_2_1 = getProxy(SettingsProxy)

	if NotchAdapt.CheckNotchRatio == 2 or not var_2_1:CheckLargeScreen() then
		var_2_0 = arg_2_0.itemView.rect.width > 2000
	else
		var_2_0 = NotchAdapt.CheckNotchRatio >= 2
	end

	arg_2_0.itemView:Find("Viewport/item_grid"):GetComponent(typeof(GridLayoutGroup)).constraintCount = var_2_0 and 8 or 7
	arg_2_0.equipmentView:Find("Viewport/moudle_grid"):GetComponent(typeof(GridLayoutGroup)).constraintCount = var_2_0 and 8 or 7
	arg_2_0.materialtView:Find("Viewport/item_grid"):GetComponent(typeof(GridLayoutGroup)).constraintCount = var_2_0 and 8 or 7
	arg_2_0.itemUsagePanel = ItemUsagePanel.New(arg_2_0._tf:Find("adapt/item_usage_panel"), arg_2_0._tf:Find("adapt"))
	arg_2_0.itemResetPanel = ItemResetPanel.New(arg_2_0._tf:Find("adapt/reset_info_panel"), arg_2_0._tf:Find("adapt"))
	arg_2_0.assignedItemView = WorldAssignedItemView.New(arg_2_0._tf:Find("adapt"), arg_2_0.event)
	arg_2_0.itemCards = {}
	arg_2_0.equipmetItems = {}
	arg_2_0.materialCards = {}
	arg_2_0._itemToggle = arg_2_0.topItems:Find("bottom_back/types/properties")
	arg_2_0._weaponToggle = arg_2_0.topItems:Find("bottom_back/types/siren_weapon")
	arg_2_0._materialToggle = arg_2_0.topItems:Find("bottom_back/types/material")
	arg_2_0.exchangeTips = arg_2_0.topItems:Find("bottom_back/reset_exchange")

	setText(arg_2_0.topItems:Find("bottom_back/reset_exchange/Text"), i18n("world_inventory_tip"))

	arg_2_0.filterBusyToggle = arg_2_0.blurPanel:Find("adapt/left_length/frame/toggle_equip")
	arg_2_0.sortBtn = arg_2_0.blurPanel:Find("adapt/top/buttons/sort_button")
	arg_2_0.indexBtn = arg_2_0.blurPanel:Find("adapt/top/buttons/index_button")
	arg_2_0.decBtn = arg_2_0.blurPanel:Find("adapt/top/buttons/dec_btn")
	arg_2_0.upOrderTF = arg_2_0.decBtn:Find("asc")
	arg_2_0.downOrderTF = arg_2_0.decBtn:Find("desc")
	arg_2_0.sortPanel = arg_2_0.topItems:Find("sort")
	arg_2_0.sortContain = arg_2_0.sortPanel:Find("adapt/mask/panel")
	arg_2_0.sortTpl = arg_2_0.sortContain:Find("tpl")

	setActive(arg_2_0.sortTpl, false)
	arg_2_0:initData()
	arg_2_0:addListener()
	print(arg_2_0._tf:Find("bg").rect.width)
end

function var_0_0.didEnter(arg_4_0)
	arg_4_0:initItems()
	arg_4_0:initEquipments()
	arg_4_0:InitMaterials()
	setActive(arg_4_0._weaponToggle, true)
	setActive(arg_4_0._itemToggle, true)

	local var_4_0 = arg_4_0.contextData.pageNum

	arg_4_0.contextData.pageNum = nil

	if var_4_0 == var_0_0.PAGE.Property then
		triggerToggle(arg_4_0._itemToggle, true)
	elseif var_4_0 == var_0_0.PAGE.Equipment then
		triggerToggle(arg_4_0._weaponToggle, true)
	elseif var_4_0 == var_0_0.PAGE.Material then
		triggerToggle(arg_4_0._materialToggle, true)
	end

	if arg_4_0.contextData.equipScrollPos then
		arg_4_0:ScrollEquipPos(arg_4_0.contextData.equipScrollPos.y)
	end

	onButton(arg_4_0, arg_4_0.exchangeTips:Find("capcity"), function()
		arg_4_0:emit(var_0_0.ON_DROP, {
			type = DROP_TYPE_RESOURCE,
			id = WorldConst.ResourceID
		})
	end, SFX_PANEL)
	arg_4_0:OverlayPanel(arg_4_0._tf)
end

function var_0_0.onBackPressed(arg_6_0)
	print(arg_6_0._tf:Find("bg").rect.width)

	if isActive(arg_6_0.itemResetPanel._go) then
		arg_6_0.itemResetPanel:Close()
	elseif isActive(arg_6_0.itemUsagePanel._go) then
		arg_6_0.itemUsagePanel:Close()
	elseif arg_6_0.assignedItemView:isShowing() then
		arg_6_0.assignedItemView:Hide()
	else
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		triggerButton(arg_6_0.backBtn)
	end
end

function var_0_0.willExit(arg_7_0)
	arg_7_0.assignedItemView:Destroy()
	arg_7_0.inventoryProxy:RemoveListener(WorldInventoryProxy.EventUpdateItem, arg_7_0.itemUpdateListenerFunc)
	arg_7_0:UnOverlayPanel(arg_7_0._tf)
end

function var_0_0.initData(arg_8_0)
	arg_8_0.contextData.pageNum = arg_8_0.contextData.pageNum or var_0_0.PAGE.Property
	arg_8_0.contextData.asc = arg_8_0.contextData.asc or false

	if not arg_8_0.contextData.sortData then
		arg_8_0.contextData.sortData = var_0_1.sort[1]
	end

	arg_8_0.contextData.indexDatas = arg_8_0.contextData.indexDatas or {}
	arg_8_0.isEquipingOn = false
end

function var_0_0.GetShowBusyFlag(arg_9_0)
	return arg_9_0.isEquipingOn
end

function var_0_0.SetShowBusyFlag(arg_10_0, arg_10_1)
	arg_10_0.isEquipingOn = arg_10_1
end

function var_0_0.addListener(arg_11_0)
	onButton(arg_11_0, arg_11_0.backBtn, function()
		print(arg_11_0._tf:Find("bg").rect.width)
		arg_11_0:closeView()
	end, SFX_CANCEL)
	onButton(arg_11_0, arg_11_0.decBtn, function()
		arg_11_0.contextData.asc = not arg_11_0.contextData.asc

		if arg_11_0.contextData.pageNum == var_0_0.PAGE.Equipment then
			arg_11_0:filterEquipment()
		end
	end, SFX_PANEL)

	arg_11_0.sortButtons = {}

	eachChild(arg_11_0.sortContain, function(arg_14_0)
		setActive(arg_14_0, false)
	end)

	for iter_11_0, iter_11_1 in ipairs(var_0_1.sort) do
		local var_11_0 = iter_11_0 <= arg_11_0.sortContain.childCount and arg_11_0.sortContain:GetChild(iter_11_0 - 1) or cloneTplTo(arg_11_0.sortTpl, arg_11_0.sortContain)

		setActive(var_11_0, true)
		setImageSprite(findTF(var_11_0, "Image"), LoadSprite("ui/equipmentui_atlas", iter_11_1.spr), true)
		onToggle(arg_11_0, var_11_0, function(arg_15_0)
			if arg_15_0 then
				arg_11_0.contextData.sortData = iter_11_1

				arg_11_0:filterEquipment()
				triggerToggle(arg_11_0.sortBtn, false)
			end
		end, SFX_PANEL)

		arg_11_0.sortButtons[iter_11_0] = var_11_0
	end

	onToggle(arg_11_0, arg_11_0.sortBtn, function(arg_16_0)
		if arg_16_0 then
			arg_11_0:OverlayPanel(arg_11_0.sortPanel)
			setActive(arg_11_0.sortPanel, true)
		else
			arg_11_0:UnOverlayPanel(arg_11_0.sortPanel, arg_11_0.topItems)
			setActive(arg_11_0.sortPanel, false)
		end
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.sortPanel, function()
		triggerToggle(arg_11_0.sortBtn, false)
	end, SFX_PANEL)
	onToggle(arg_11_0, arg_11_0.filterBusyToggle, function(arg_18_0)
		arg_11_0:SetShowBusyFlag(arg_18_0)

		if arg_11_0.contextData.pageNum == var_0_0.PAGE.Equipment then
			arg_11_0:filterEquipment()
		end
	end, SFX_PANEL)
	onButton(arg_11_0, arg_11_0.indexBtn, function()
		local var_19_0 = {
			indexDatas = Clone(arg_11_0.contextData.indexDatas),
			customPanels = {
				minHeight = 650,
				typeIndex = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipmentTypeIndexs,
					names = IndexConst.EquipmentTypeNames
				},
				equipPropertyIndex = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipPropertyIndexs,
					names = IndexConst.EquipPropertyNames
				},
				equipPropertyIndex2 = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipPropertyIndexs,
					names = IndexConst.EquipPropertyNames
				},
				equipAmmoIndex1 = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipAmmoIndexs_1,
					names = IndexConst.EquipAmmoIndexs_1_Names
				},
				equipAmmoIndex2 = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipAmmoIndexs_2,
					names = IndexConst.EquipAmmoIndexs_2_Names
				},
				equipCampIndex = {
					mode = CustomIndexLayer.Mode.AND,
					options = IndexConst.EquipCampIndexs,
					names = IndexConst.EquipCampNames
				},
				rarityIndex = {
					mode = CustomIndexLayer.Mode.AND,
					options = IndexConst.EquipmentRarityIndexs,
					names = IndexConst.RarityNames
				},
				extraIndex = {
					mode = CustomIndexLayer.Mode.OR,
					options = IndexConst.EquipmentExtraIndexs,
					names = IndexConst.EquipmentExtraNames
				}
			},
			groupList = {
				{
					dropdown = false,
					titleTxt = "indexsort_type",
					titleENTxt = "indexsort_typeeng",
					tags = {
						"typeIndex"
					}
				},
				{
					dropdown = true,
					titleTxt = "indexsort_index",
					titleENTxt = "indexsort_indexeng",
					tags = {
						"equipPropertyIndex",
						"equipPropertyIndex2",
						"equipAmmoIndex1",
						"equipAmmoIndex2"
					}
				},
				{
					dropdown = false,
					titleTxt = "indexsort_camp",
					titleENTxt = "indexsort_campeng",
					tags = {
						"equipCampIndex"
					}
				},
				{
					dropdown = false,
					titleTxt = "indexsort_rarity",
					titleENTxt = "indexsort_rarityeng",
					tags = {
						"rarityIndex"
					}
				},
				{
					dropdown = false,
					titleTxt = "indexsort_extraindex",
					titleENTxt = "indexsort_indexeng",
					tags = {
						"extraIndex"
					}
				}
			},
			dropdownLimit = {
				equipPropertyIndex = {
					include = {
						typeIndex = IndexConst.EquipmentTypeAll
					},
					exclude = {}
				},
				equipPropertyIndex2 = {
					include = {
						typeIndex = IndexConst.EquipmentTypeEquip
					},
					exclude = {
						typeIndex = IndexConst.EquipmentTypeAll
					}
				},
				equipAmmoIndex1 = {
					include = {
						typeIndex = IndexConst.BitAll({
							IndexConst.EquipmentTypeSmallCannon,
							IndexConst.EquipmentTypeMediumCannon,
							IndexConst.EquipmentTypeBigCannon
						})
					},
					exclude = {
						typeIndex = IndexConst.EquipmentTypeAll
					}
				},
				equipAmmoIndex2 = {
					include = {
						typeIndex = IndexConst.BitAll({
							IndexConst.EquipmentTypeWarshipTorpedo,
							IndexConst.EquipmentTypeSubmaraineTorpedo
						})
					},
					exclude = {
						typeIndex = IndexConst.EquipmentTypeAll
					}
				}
			},
			callback = function(arg_20_0)
				arg_11_0.contextData.indexDatas.typeIndex = arg_20_0.typeIndex
				arg_11_0.contextData.indexDatas.equipPropertyIndex = arg_20_0.equipPropertyIndex
				arg_11_0.contextData.indexDatas.equipPropertyIndex2 = arg_20_0.equipPropertyIndex2
				arg_11_0.contextData.indexDatas.equipAmmoIndex1 = arg_20_0.equipAmmoIndex1
				arg_11_0.contextData.indexDatas.equipAmmoIndex2 = arg_20_0.equipAmmoIndex2
				arg_11_0.contextData.indexDatas.equipCampIndex = arg_20_0.equipCampIndex
				arg_11_0.contextData.indexDatas.rarityIndex = arg_20_0.rarityIndex
				arg_11_0.contextData.indexDatas.extraIndex = arg_20_0.extraIndex

				if arg_11_0.filterBusyToggle:GetComponent(typeof(Toggle)) then
					if bit.band(arg_20_0.extraIndex, IndexConst.EquipmentExtraEquiping) > 0 then
						arg_11_0:SetShowBusyFlag(true)
					end

					triggerToggle(arg_11_0.filterBusyToggle, arg_11_0:GetShowBusyFlag())
				else
					arg_11_0:filterEquipment()
				end
			end
		}

		arg_11_0:emit(WorldInventoryMediator.OPEN_EQUIPMENT_INDEX, var_19_0)
	end, SFX_PANEL)
	onToggle(arg_11_0, arg_11_0._itemToggle, function(arg_21_0)
		if arg_21_0 and arg_11_0.contextData.pageNum ~= var_0_0.PAGE.Property then
			arg_11_0.contextData.pageNum = var_0_0.PAGE.Property

			arg_11_0:activeResetExchange(arg_11_0.contextData.pageNum == var_0_0.PAGE.Property)
			arg_11_0:sortItems()
		end
	end, SFX_PANEL)
	onToggle(arg_11_0, arg_11_0._weaponToggle, function(arg_22_0)
		if arg_22_0 and arg_11_0.contextData.pageNum ~= var_0_0.PAGE.Equipment then
			arg_11_0.contextData.pageNum = var_0_0.PAGE.Equipment

			arg_11_0:activeResetExchange(arg_11_0.contextData.pageNum == var_0_0.PAGE.Property)
			arg_11_0:filterEquipment()
		end
	end, SFX_PANEL)
	onToggle(arg_11_0, arg_11_0._materialToggle, function(arg_23_0)
		if arg_23_0 and arg_11_0.contextData.pageNum ~= var_0_0.PAGE.Material then
			arg_11_0.contextData.pageNum = var_0_0.PAGE.Material

			arg_11_0:activeResetExchange(arg_11_0.contextData.pageNum == var_0_0.PAGE.Property)
			arg_11_0:SortMaterials()
		end
	end, SFX_PANEL)
end

function var_0_0.setWorldFleet(arg_24_0, arg_24_1)
	arg_24_0.worldFleetList = arg_24_1
end

function var_0_0.setInventoryProxy(arg_25_0, arg_25_1)
	arg_25_0.inventoryProxy = arg_25_1

	arg_25_0.inventoryProxy:AddListener(WorldInventoryProxy.EventUpdateItem, arg_25_0.itemUpdateListenerFunc)
	arg_25_0:setItemList(arg_25_0.inventoryProxy:GetItemList())
end

function var_0_0.setItemList(arg_26_0, arg_26_1)
	arg_26_0.itemList = arg_26_1

	if arg_26_0.isInitItems then
		arg_26_0:sortItems()
	end
end

function var_0_0.initItems(arg_27_0)
	arg_27_0.isInitItems = true
	arg_27_0.itemRect = arg_27_0.itemView:GetComponent("LScrollRect")

	function arg_27_0.itemRect.onInitItem(arg_28_0)
		arg_27_0:initItem(arg_28_0)
	end

	function arg_27_0.itemRect.onUpdateItem(arg_29_0, arg_29_1)
		arg_27_0:updateItem(arg_29_0, arg_29_1)
	end

	function arg_27_0.itemRect.onReturnItem(arg_30_0, arg_30_1)
		arg_27_0:returnItem(arg_30_0, arg_30_1)
	end
end

function var_0_0.initItem(arg_31_0, arg_31_1)
	local var_31_0 = WSInventoryItem.New(arg_31_1)

	onButton(arg_31_0, var_31_0.go, function()
		local var_32_0 = var_31_0.itemVO:getWorldItemType()

		if var_32_0 == WorldItem.UsageBuff or var_32_0 == WorldItem.UsageHPRegenerate or var_32_0 == WorldItem.UsageHPRegenerateValue then
			arg_31_0:emit(WorldInventoryMediator.OnOpenAllocateLayer, {
				itemVO = var_31_0.itemVO,
				fleetList = arg_31_0.worldFleetList,
				fleetIndex = arg_31_0.contextData.currentFleetIndex,
				confirmCallback = function(arg_33_0, arg_33_1)
					arg_31_0:emit(WorldInventoryMediator.OnUseItem, arg_33_0, 1, arg_33_1)
				end,
				onResetInfo = function(arg_34_0)
					arg_31_0.itemResetPanel:Open(arg_34_0)
				end
			})
		elseif var_32_0 == WorldItem.UsageWorldMap then
			arg_31_0.itemUsagePanel:Open({
				item = var_31_0.itemVO,
				mode = ItemUsagePanel.SEE,
				onUse = function()
					arg_31_0:PlayOpenBox(var_31_0.itemVO:getWorldItemOpenDisplay(), function()
						arg_31_0:emit(WorldInventoryMediator.OnMap, var_31_0.itemVO.id)
						arg_31_0:closeView()
					end)
				end,
				onResetInfo = function(arg_37_0)
					arg_31_0.itemResetPanel:Open(arg_37_0)
				end
			})
		elseif var_32_0 == WorldItem.UsageDrop or var_32_0 == WorldItem.UsageRecoverAp or var_32_0 == WorldItem.UsageWorldItem or var_32_0 == WorldItem.UsageWorldBuff then
			arg_31_0.itemUsagePanel:Open({
				item = var_31_0.itemVO,
				mode = ItemUsagePanel.BATCH,
				onUseBatch = function(arg_38_0)
					arg_31_0:emit(WorldInventoryMediator.OnUseItem, var_31_0.itemVO.id, arg_38_0, {})
				end,
				onUseOne = function()
					arg_31_0:emit(WorldInventoryMediator.OnUseItem, var_31_0.itemVO.id, 1, {})
				end,
				onResetInfo = function(arg_40_0)
					arg_31_0.itemResetPanel:Open(arg_40_0)
				end
			})
		elseif var_32_0 == WorldItem.UsageLoot then
			arg_31_0.itemUsagePanel:Open({
				item = var_31_0.itemVO,
				mode = ItemUsagePanel.INFO,
				onResetInfo = function(arg_41_0)
					arg_31_0.itemResetPanel:Open(arg_41_0)
				end
			})
		elseif var_32_0 == WorldItem.UsageWorldClean or var_32_0 == WorldItem.UsageWorldFlag then
			arg_31_0.itemUsagePanel:Open({
				item = var_31_0.itemVO,
				onUse = function()
					arg_31_0:emit(WorldInventoryMediator.OnUseItem, var_31_0.itemVO.id, 1, {})
				end,
				onResetInfo = function(arg_43_0)
					arg_31_0.itemResetPanel:Open(arg_43_0)
				end
			})
		elseif var_32_0 == WorldItem.UsageDropAppointed then
			arg_31_0.assignedItemView:Load()
			arg_31_0.assignedItemView:ActionInvoke("update", var_31_0.itemVO)
			arg_31_0.assignedItemView:ActionInvoke("Show")
		end
	end, SFX_PANEL)

	arg_31_0.itemCards[arg_31_1] = var_31_0
end

function var_0_0.updateItem(arg_44_0, arg_44_1, arg_44_2)
	local var_44_0 = arg_44_0.itemCards[arg_44_2]

	if not var_44_0 then
		arg_44_0:initItem(arg_44_2)

		var_44_0 = arg_44_0.itemCards[arg_44_2]
	end

	local var_44_1 = arg_44_0.itemList[arg_44_1 + 1]

	var_44_0:update(var_44_1)
end

function var_0_0.returnItem(arg_45_0, arg_45_1, arg_45_2)
	if arg_45_0.exited then
		return
	end

	local var_45_0 = arg_45_0.itemCards[arg_45_2]

	if var_45_0 then
		var_45_0:clear()
	end
end

function var_0_0.sortItems(arg_46_0)
	table.sort(arg_46_0.itemList, CompareFuncs({
		function(arg_47_0)
			return -arg_47_0:getConfig("sort_priority")
		end,
		function(arg_48_0)
			return arg_48_0:getConfig("id")
		end
	}))
	arg_46_0.itemRect:SetTotalCount(#arg_46_0.itemList, -1)
	arg_46_0:updateResetExchange()
end

function var_0_0.updateResetExchange(arg_49_0)
	local var_49_0 = arg_49_0.inventoryProxy:CalcResetExchangeResource()

	setText(arg_49_0.exchangeTips:Find("capcity/Text"), defaultValue(checkExist(var_49_0, {
		DROP_TYPE_RESOURCE
	}, {
		WorldConst.ResourceID
	}), 0))
end

function var_0_0.activeResetExchange(arg_50_0, arg_50_1)
	local var_50_0 = nowWorld():IsSystemOpen(WorldConst.SystemResetExchange)

	setActive(arg_50_0.exchangeTips, var_50_0 and arg_50_1)
end

function var_0_0.PlayOpenBox(arg_51_0, arg_51_1, arg_51_2)
	if not arg_51_1 or arg_51_1 == "" then
		arg_51_2()

		return
	end

	local var_51_0 = {}
	local var_51_1 = arg_51_0._tf:Find(arg_51_1 .. "(Clone)")

	if var_51_1 then
		arg_51_0[arg_51_1] = go(var_51_1)
	end

	if not arg_51_0[arg_51_1] then
		table.insert(var_51_0, function(arg_52_0)
			local var_52_0

			var_52_0 = arg_51_0._loader:GetPrefab("ui/" .. string.lower(arg_51_1), "", true, function(arg_53_0)
				if arg_51_0[arg_51_1] then
					arg_51_0._loader:CancelRequest(var_52_0)

					return
				end

				arg_53_0:SetActive(true)

				arg_51_0[arg_51_1] = arg_53_0

				arg_52_0()
			end)
		end)
	end

	seriesAsync(var_51_0, function()
		if arg_51_0.playing or not arg_51_0[arg_51_1] then
			return
		end

		arg_51_0.playing = true

		arg_51_0[arg_51_1]:SetActive(true)

		local var_54_0 = tf(arg_51_0[arg_51_1])

		var_54_0:SetParent(arg_51_0._tf:Find("adapt"), false)
		var_54_0:SetAsLastSibling()

		local var_54_1 = var_54_0:GetComponent("DftAniEvent")

		var_54_1:SetTriggerEvent(function(arg_55_0)
			arg_51_2()
		end)
		var_54_1:SetEndEvent(function(arg_56_0)
			if arg_51_0[arg_51_1] then
				SetActive(arg_51_0[arg_51_1], false)

				arg_51_0.playing = false
			end
		end)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_EQUIPMENT_OPEN)
	end)
end

function var_0_0.setEquipments(arg_57_0, arg_57_1)
	arg_57_0.equipmentVOs = arg_57_1
end

function var_0_0.setEquipment(arg_58_0, arg_58_1)
	local var_58_0 = #arg_58_0.equipmentVOs + 1

	for iter_58_0, iter_58_1 in ipairs(arg_58_0.equipmentVOs) do
		if not iter_58_1.shipId and iter_58_1.id == arg_58_1.id then
			var_58_0 = iter_58_0

			break
		end
	end

	if arg_58_1.count > 0 then
		arg_58_0.equipmentVOs[var_58_0] = arg_58_1
	else
		table.remove(arg_58_0.equipmentVOs, var_58_0)
	end

	if arg_58_0.contextData.pageNum == var_0_0.PAGE.Equipment then
		arg_58_0:filterEquipment()
	end
end

function var_0_0.initEquipments(arg_59_0)
	arg_59_0.isInitWeapons = true
	arg_59_0.equipmentRect = arg_59_0.equipmentView:GetComponent("LScrollRect")

	function arg_59_0.equipmentRect.onInitItem(arg_60_0)
		arg_59_0:initEquipment(arg_60_0)
	end

	function arg_59_0.equipmentRect.onUpdateItem(arg_61_0, arg_61_1)
		arg_59_0:updateEquipment(arg_61_0, arg_61_1)
	end

	function arg_59_0.equipmentRect.onReturnItem(arg_62_0, arg_62_1)
		arg_59_0:returnEquipment(arg_62_0, arg_62_1)
	end

	arg_59_0.equipmentRect.decelerationRate = 0.07
end

function var_0_0.initEquipment(arg_63_0, arg_63_1)
	local var_63_0 = EquipmentItem.New(arg_63_1)

	onButton(arg_63_0, var_63_0.go, function()
		if arg_63_0.equipmentRect.GetContentAnchoredPositionOriginal then
			arg_63_0.contextData.equipScrollPos = arg_63_0.equipmentRect:GetContentAnchoredPositionOriginal()
		end

		if var_63_0.equipmentVO == nil or var_63_0.equipmentVO.mask then
			return
		end

		local var_64_0 = arg_63_0.shipVO and {
			type = EquipmentInfoMediator.TYPE_REPLACE,
			equipmentId = var_63_0.equipmentVO.id,
			shipId = arg_63_0.contextData.shipId,
			pos = arg_63_0.contextData.pos,
			oldShipId = var_63_0.equipmentVO.shipId,
			oldPos = var_63_0.equipmentVO.shipPos
		} or var_63_0.equipmentVO.shipId and {
			type = EquipmentInfoMediator.TYPE_DISPLAY,
			equipmentId = var_63_0.equipmentVO.id,
			shipId = var_63_0.equipmentVO.shipId,
			pos = var_63_0.equipmentVO.shipPos
		} or {
			destroy = true,
			type = EquipmentInfoMediator.TYPE_DEFAULT,
			equipmentId = var_63_0.equipmentVO.id
		}

		arg_63_0:emit(var_0_0.ON_EQUIPMENT, var_64_0)
	end, SFX_PANEL)

	arg_63_0.equipmetItems[arg_63_1] = var_63_0
end

function var_0_0.updateEquipment(arg_65_0, arg_65_1, arg_65_2)
	local var_65_0 = arg_65_0.equipmetItems[arg_65_2]

	if not var_65_0 then
		arg_65_0:initEquipment(arg_65_2)

		var_65_0 = arg_65_0.equipmetItems[arg_65_2]
	end

	local var_65_1 = arg_65_0.loadEquipmentVOs[arg_65_1 + 1]

	var_65_0:update(var_65_1)
end

function var_0_0.returnEquipment(arg_66_0, arg_66_1, arg_66_2)
	if arg_66_0.exited then
		return
	end

	local var_66_0 = arg_66_0.equipmetItems[arg_66_2]

	if var_66_0 then
		var_66_0:clear()
	end
end

function var_0_0.filterEquipment(arg_67_0)
	local var_67_0 = arg_67_0.contextData.sortData

	arg_67_0.loadEquipmentVOs = arg_67_0.loadEquipmentVOs or {}

	table.clean(arg_67_0.loadEquipmentVOs)

	local var_67_1 = arg_67_0.loadEquipmentVOs
	local var_67_2 = {
		arg_67_0.contextData.indexDatas.equipPropertyIndex,
		arg_67_0.contextData.indexDatas.equipPropertyIndex2
	}

	for iter_67_0, iter_67_1 in pairs(arg_67_0.equipmentVOs) do
		if (not iter_67_1.shipId or arg_67_0:GetShowBusyFlag()) and not iter_67_1.isSkin and IndexConst.filterEquipByType(iter_67_1, arg_67_0.contextData.indexDatas.typeIndex) and IndexConst.filterEquipByProperty(iter_67_1, var_67_2) and IndexConst.filterEquipAmmo1(iter_67_1, arg_67_0.contextData.indexDatas.equipAmmoIndex1) and IndexConst.filterEquipAmmo2(iter_67_1, arg_67_0.contextData.indexDatas.equipAmmoIndex2) and IndexConst.filterEquipByCamp(iter_67_1, arg_67_0.contextData.indexDatas.equipCampIndex) and IndexConst.filterEquipByRarity(iter_67_1, arg_67_0.contextData.indexDatas.rarityIndex) and IndexConst.filterEquipByExtra(iter_67_1, arg_67_0.contextData.indexDatas.extraIndex) then
			table.insert(arg_67_0.loadEquipmentVOs, iter_67_1)
		end
	end

	if var_67_0 then
		local var_67_3 = arg_67_0.contextData.asc

		table.sort(var_67_1, CompareFuncs(var_0_1.sortFunc(var_67_0, var_67_3)))
	end

	arg_67_0:updateEquipmentCount()
	setImageSprite(arg_67_0.sortBtn:Find("Image"), LoadSprite("ui/equipmentui_atlas", var_67_0.spr), true)
	setActive(arg_67_0.downOrderTF, not arg_67_0.contextData.asc)
	setActive(arg_67_0.upOrderTF, arg_67_0.contextData.asc)
end

function var_0_0.updateEquipmentCount(arg_68_0, arg_68_1)
	arg_68_0.equipmentRect:SetTotalCount(arg_68_1 or #arg_68_0.loadEquipmentVOs, -1)
	Canvas.ForceUpdateCanvases()
end

function var_0_0.Scroll2Equip(arg_69_0, arg_69_1)
	if arg_69_0.contextData.pageNum ~= var_0_0.PAGE.Equipment then
		return
	end

	for iter_69_0, iter_69_1 in ipairs(arg_69_0.loadEquipmentVOs) do
		if EquipmentProxy.SameEquip(iter_69_1, arg_69_1) then
			local var_69_0 = arg_69_0.equipmentView:Find("Viewport/moudle_grid"):GetComponent(typeof(GridLayoutGroup))
			local var_69_1 = (var_69_0.cellSize.y + var_69_0.spacing.y) * math.floor((iter_69_0 - 1) / var_69_0.constraintCount) + arg_69_0.equipmentRect.paddingFront + arg_69_0.equipmentView.rect.height * 0.5

			arg_69_0:ScrollEquipPos(var_69_1 - arg_69_0.equipmentRect.paddingFront)

			break
		end
	end
end

function var_0_0.ScrollEquipPos(arg_70_0, arg_70_1)
	local var_70_0 = arg_70_0.equipmentView:Find("Viewport/moudle_grid"):GetComponent(typeof(GridLayoutGroup))
	local var_70_1 = (var_70_0.cellSize.y + var_70_0.spacing.y) * math.ceil(#arg_70_0.loadEquipmentVOs / var_70_0.constraintCount) - var_70_0.spacing.y + arg_70_0.equipmentRect.paddingFront + arg_70_0.equipmentRect.paddingEnd
	local var_70_2 = var_70_1 - arg_70_0.equipmentView.rect.height

	var_70_2 = var_70_2 > 0 and var_70_2 or var_70_1

	local var_70_3 = (arg_70_1 - arg_70_0.equipmentView.rect.height * 0.5) / var_70_2

	arg_70_0.equipmentRect:ScrollTo(var_70_3)
end

function var_0_0.SetMaterials(arg_71_0, arg_71_1)
	arg_71_0.materials = arg_71_1

	if arg_71_0.isInitMaterials and arg_71_0.contextData.pageNum == var_0_0.PAGE.Material then
		arg_71_0:SortMaterials()
	end
end

function var_0_0.InitMaterials(arg_72_0)
	arg_72_0.isInitMaterials = true
	arg_72_0.materialRect = arg_72_0.materialtView:GetComponent("LScrollRect")

	function arg_72_0.materialRect.onInitItem(arg_73_0)
		arg_72_0:InitMaterial(arg_73_0)
	end

	function arg_72_0.materialRect.onUpdateItem(arg_74_0, arg_74_1)
		arg_72_0:UpdateMaterial(arg_74_0, arg_74_1)
	end

	function arg_72_0.materialRect.onReturnItem(arg_75_0, arg_75_1)
		arg_72_0:ReturnMaterial(arg_75_0, arg_75_1)
	end

	arg_72_0.materialRect.decelerationRate = 0.07
end

function var_0_0.SortMaterials(arg_76_0)
	table.sort(arg_76_0.materials, CompareFuncs({
		function(arg_77_0)
			return -arg_77_0:getConfig("rarity")
		end,
		function(arg_78_0)
			return arg_78_0.id
		end
	}))
	arg_76_0.materialRect:SetTotalCount(#arg_76_0.materials, -1)
	Canvas.ForceUpdateCanvases()
end

function var_0_0.InitMaterial(arg_79_0, arg_79_1)
	local var_79_0 = ItemCard.New(arg_79_1)

	onButton(arg_79_0, var_79_0.go, function()
		if var_79_0.itemVO == nil then
			return
		end

		if var_79_0.itemVO:getConfig("type") == Item.INVITATION_TYPE then
			arg_79_0:emit(EquipmentMediator.ITEM_GO_SCENE, SCENE.INVITATION, {
				itemVO = var_79_0.itemVO
			})
		else
			arg_79_0:emit(var_0_0.ON_ITEM, var_79_0.itemVO.id)
		end
	end, SFX_PANEL)

	arg_79_0.materialCards[arg_79_1] = var_79_0
end

function var_0_0.UpdateMaterial(arg_81_0, arg_81_1, arg_81_2)
	local var_81_0 = arg_81_0.materialCards[arg_81_2]

	if not var_81_0 then
		arg_81_0:initItem(arg_81_2)

		var_81_0 = arg_81_0.materialCards[arg_81_2]
	end

	local var_81_1 = arg_81_0.materials[arg_81_1 + 1]

	var_81_0:update(var_81_1)
end

function var_0_0.ReturnMaterial(arg_82_0, arg_82_1, arg_82_2)
	if arg_82_0.exited then
		return
	end

	local var_82_0 = arg_82_0.materialCards[arg_82_2]

	if var_82_0 then
		var_82_0:clear()
	end
end

return var_0_0
