local var_0_0 = class("WorldResource", import("view.base.BaseSubView"))

var_0_0.Listeners = {
	onUpdateInventory = "OnUpdateInventory",
	onUpdateActivate = "OnUpdateActivate",
	onUpdateStamina = "OnUpdateStamina",
	onBossProgressUpdate = "OnBossProgressUpdate"
}

function var_0_0.getUIName(arg_1_0)
	return "WorldResPanel"
end

function var_0_0.OnInit(arg_2_0)
	for iter_2_0, iter_2_1 in pairs(var_0_0.Listeners) do
		arg_2_0[iter_2_0] = function(...)
			var_0_0[iter_2_1](arg_2_0, ...)
		end
	end

	local var_2_0 = nowWorld()

	arg_2_0.stamina = arg_2_0._tf:Find("res/stamina")

	onButton(arg_2_0, arg_2_0.stamina, function()
		var_2_0.staminaMgr:Show()
	end, SFX_PANEL)

	arg_2_0.oil = arg_2_0._tf:Find("res/oil")

	onButton(arg_2_0, arg_2_0.oil, function()
		local var_5_0 = ShoppingStreet.getRiseShopId(ShopArgs.BuyOil, arg_2_0.player.buyOilCount)

		if not var_5_0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_today_buy_limit"))

			return
		end

		local var_5_1 = ShopConst.GetShopConfig(var_5_0)
		local var_5_2 = var_5_1.num

		if var_5_1.num == -1 and var_5_1.genre == ShopArgs.BuyOil then
			var_5_2 = ShopArgs.getOilByLevel(arg_2_0.player.level)
		end

		if pg.gameset.buy_oil_limit.key_value > arg_2_0.player.buyOilCount then
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				type = MSGBOX_TYPE_SINGLE_ITEM,
				content = i18n("oil_buy_tip", var_5_1.resource_num, var_5_2, arg_2_0.player.buyOilCount),
				drop = {
					id = 2,
					type = DROP_TYPE_RESOURCE,
					count = var_5_2
				},
				onYes = function()
					pg.m02:sendNotification(GAME.SHOPPING, {
						isQuickShopping = true,
						count = 1,
						id = var_5_0
					})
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
	end, SFX_PANEL)

	arg_2_0.Whuobi = arg_2_0._tf:Find("res/Whuobi")

	onButton(arg_2_0, arg_2_0.Whuobi, function()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_SINGLE_ITEM,
			drop = Drop.New({
				type = DROP_TYPE_WORLD_ITEM,
				id = WorldItem.MoneyId
			})
		})
	end, SFX_PANEL)

	arg_2_0.bossProgress = arg_2_0._tf:Find("res/boss_progress")

	onButton(arg_2_0, arg_2_0.bossProgress, function()
		local var_8_0 = WorldBossConst.GetCurrBossItemInfo()
		local var_8_1 = WorldBossConst.CanUnlockCurrBoss()

		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			hideNo = true,
			type = MSGBOX_TYPE_DROP_ITEM,
			name = var_8_0.name,
			content = var_8_0.display,
			iconPath = var_8_0.icon,
			frame = var_8_0.rarity,
			yesText = i18n("common_go_to_analyze"),
			yesGray = not var_8_1,
			onYes = function()
				if var_8_1 and var_2_0:GetBossProxy():IsOpen() then
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLDBOSS)
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_progress_no_enough"))
					pg.MsgboxMgr.GetInstance():hide()
				end
			end
		})
	end, SFX_PANEL)

	if var_2_0:GetActiveMap() then
		arg_2_0:setStaminaMgr(var_2_0.staminaMgr)
	else
		arg_2_0.atlas = var_2_0:GetAtlas()

		arg_2_0.atlas:AddListener(WorldAtlas.EventUpdateActiveMap, arg_2_0.onUpdateActivate)
		setActive(arg_2_0.stamina, false)
	end

	arg_2_0:setWorldInventory(var_2_0:GetInventoryProxy())
	arg_2_0:SetWorldBossRes(var_2_0:GetBossProxy())
end

function var_0_0.setPlayer(arg_10_0, arg_10_1)
	assert(isa(arg_10_1, Player), "should be an instance of Player")

	arg_10_0.player = arg_10_1

	setText(arg_10_0.oil:Find("max_value"), "MAX:" .. pg.user_level[arg_10_1.level].max_oil)
	setText(arg_10_0.oil:Find("value"), arg_10_1.oil)
end

function var_0_0.OnUpdateActivate(arg_11_0)
	arg_11_0:setStaminaMgr(nowWorld().staminaMgr)
	arg_11_0.atlas:RemoveListener(WorldAtlas.EventUpdateActiveMap, arg_11_0.onUpdateActivate)
end

function var_0_0.setStaminaMgr(arg_12_0, arg_12_1)
	arg_12_0.staminaMgr = arg_12_1

	setText(arg_12_0.stamina:Find("max_value"), "MAX:" .. arg_12_1:GetMaxStamina())
	arg_12_0.staminaMgr:AddListener(WorldStaminaManager.EventUpdateStamina, arg_12_0.onUpdateStamina)
	arg_12_0:OnUpdateStamina()
	setActive(arg_12_0.stamina, true)
end

function var_0_0.setWorldInventory(arg_13_0, arg_13_1)
	arg_13_0.inventoryProxy = arg_13_1

	arg_13_0.inventoryProxy:AddListener(WorldInventoryProxy.EventUpdateItem, arg_13_0.onUpdateInventory)
	arg_13_0:OnUpdateInventory()
end

function var_0_0.OnUpdateStamina(arg_14_0)
	setText(arg_14_0.stamina:Find("value"), arg_14_0.staminaMgr:GetDisplayStanima())
end

function var_0_0.OnUpdateInventory(arg_15_0, arg_15_1, arg_15_2, arg_15_3)
	if not arg_15_1 or arg_15_1 == WorldInventoryProxy.EventUpdateItem and arg_15_3.id == WorldItem.MoneyId then
		setText(arg_15_0.Whuobi:Find("value"), arg_15_0.inventoryProxy:GetItemCount(WorldItem.MoneyId))
	end
end

function var_0_0.SetWorldBossRes(arg_16_0, arg_16_1)
	arg_16_0.worldBossProxy = arg_16_1

	arg_16_0.worldBossProxy:AddListener(WorldBossProxy.EventUnlockProgressUpdated, arg_16_0.onBossProgressUpdate)
	arg_16_0:OnBossProgressUpdate()
end

function var_0_0.OnBossProgressUpdate(arg_17_0)
	local var_17_0 = WorldBossConst.GetCurrBossItemProgress()
	local var_17_1, var_17_2, var_17_3 = WorldBossConst.GetCurrBossItemCapacity()
	local var_17_4, var_17_5 = WorldBossConst.GetCurrBossConsume()
	local var_17_6 = arg_17_0.bossProgress:Find("value")
	local var_17_7 = arg_17_0.bossProgress:Find("max_value")
	local var_17_8 = var_17_3 <= var_17_2 and COLOR_GREY or COLOR_WHITE

	setText(var_17_6, "<color=" .. var_17_8 .. ">" .. var_17_0 .. "/" .. var_17_5 .. "</color>")
	setText(var_17_7, "<color=" .. var_17_8 .. ">DAILY:" .. var_17_2 .. "/" .. var_17_3 .. "</color>")
	setActive(arg_17_0.bossProgress, nowWorld():IsSystemOpen(WorldConst.SystemWorldBoss))
end

function var_0_0.OnDestroy(arg_18_0)
	if arg_18_0.staminaMgr then
		arg_18_0.staminaMgr:RemoveListener(WorldStaminaManager.EventUpdateStamina, arg_18_0.onUpdateStamina)
	else
		arg_18_0.atlas:RemoveListener(WorldAtlas.EventUpdateActiveMap, arg_18_0.onUpdateActivate)
	end

	arg_18_0.inventoryProxy:RemoveListener(WorldInventoryProxy.EventUpdateItem, arg_18_0.onUpdateInventory)
	arg_18_0.worldBossProxy:RemoveListener(WorldBossProxy.EventUnlockProgressUpdated, arg_18_0.onBossProgressUpdate)

	if arg_18_0.requestUI then
		arg_18_0._loader:Cancel(arg_18_0.requestUI)

		arg_18_0.requestUI = nil
	end
end

return var_0_0
