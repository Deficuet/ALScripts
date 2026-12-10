local var_0_0 = class("WorldStaminaManager", import("...BaseEntity"))

var_0_0.Fields = {
	staminaExchangeTimes = "number",
	stamina = "number",
	staminaExtra = "number",
	transform = "userdata",
	staminaLastRecoverTime = "number",
	preSelectIndex = "number",
	updateTimer = "table",
	requestUI = "table",
	UIMain = "userdata"
}
var_0_0.EventUpdateStamina = "WorldStaminaManager.EventUpdateStamina"

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("worldStamina", AutoLoader)
end

function var_0_0.Build(arg_2_0)
	pg.DelegateInfo.New(arg_2_0)

	arg_2_0.UIMain = pg.UIMgr.GetInstance().OverlayMain
	arg_2_0.requestUI = arg_2_0:GetLoader():GetPrefab("ui/WorldStaminaRecoverUI", "", true, function(arg_3_0)
		arg_2_0.transform = tf(arg_3_0)

		setParent(arg_2_0.transform, arg_2_0.UIMain, false)
		setActive(arg_2_0.transform, false)
		onButton(arg_2_0, arg_2_0.transform:Find("bg"), function()
			arg_2_0:Hide()
		end, SFX_CANCEL)
		onButton(arg_2_0, arg_2_0.transform:Find("window/top/btnBack"), function()
			arg_2_0:Hide()
		end, SFX_CANCEL)
		onButton(arg_2_0, arg_2_0.transform:Find("window/button_container/custom_button_2"), function()
			arg_2_0:Hide()
		end, SFX_CANCEL)
	end)
end

function var_0_0.Setup(arg_7_0, arg_7_1)
	arg_7_0.stamina = arg_7_1[1]
	arg_7_0.staminaExtra = arg_7_1[2]
	arg_7_0.staminaLastRecoverTime = arg_7_1[3]
	arg_7_0.staminaExchangeTimes = arg_7_1[4]

	if not arg_7_0.updateTimer then
		arg_7_0.updateTimer = Timer.New(function()
			arg_7_0:UpdateStamina()
		end, 1, -1)

		arg_7_0.updateTimer:Start()
		arg_7_0.updateTimer.func()
	end
end

function var_0_0.Dispose(arg_9_0)
	pg.DelegateInfo.Dispose(arg_9_0)

	if arg_9_0.updateTimer then
		arg_9_0.updateTimer:Stop()
	end

	if arg_9_0.requestUI then
		arg_9_0:GetLoader():CancelRequest(arg_9_0.requestUI)

		arg_9_0.requestUI = nil
	end

	arg_9_0:Clear()
end

function var_0_0.Reset(arg_10_0)
	arg_10_0.stamina = arg_10_0:GetMaxStamina()
end

function var_0_0.ChangeStamina(arg_11_0, arg_11_1, arg_11_2)
	arg_11_0.stamina = arg_11_1
	arg_11_0.staminaExtra = arg_11_2

	arg_11_0:DispatchEvent(var_0_0.EventUpdateStamina)
end

function var_0_0.UpdateStamina(arg_12_0, arg_12_1)
	local var_12_0 = pg.gameset.world_movepower_recovery_interval.key_value
	local var_12_1 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_12_2 = math.floor((var_12_1 - arg_12_0.staminaLastRecoverTime) / var_12_0)

	if var_12_2 > 0 then
		arg_12_0.staminaLastRecoverTime = arg_12_0.staminaLastRecoverTime + var_12_2 * var_12_0

		if arg_12_0.stamina < arg_12_0:GetMaxStamina() then
			arg_12_0.stamina = math.min(arg_12_0.stamina + var_12_2, arg_12_0:GetMaxStamina())

			arg_12_0:DispatchEvent(var_0_0.EventUpdateStamina)
		end
	end
end

function var_0_0.CheckUpdateShow(arg_13_0)
	if arg_13_0:IsShowing() then
		arg_13_0:Show()
	end
end

function var_0_0.Show(arg_14_0)
	local var_14_0 = arg_14_0.transform:Find("window/world_stamina_panel")
	local var_14_1 = pg.gameset.world_movepower_recovery_interval.key_value
	local var_14_2 = string.format("%.2d:%.2d:%.2d", math.floor(var_14_1 / 3600), math.floor(var_14_1 % 3600 / 60), var_14_1 % 60)

	setText(var_14_0:Find("content/tip_bg/tip"), i18n("world_stamina_recover", var_14_2))
	setText(var_14_0:Find("content/tip_bg/stamina/value"), arg_14_0:GetTotalStamina())

	local var_14_3 = var_14_0:Find("content/item_list")
	local var_14_4 = var_14_0:Find("item")

	setActive(var_14_4, false)

	local var_14_5 = arg_14_0.transform:Find("window/button_container/custom_button_1")

	removeAllChildren(var_14_3)

	local var_14_6 = arg_14_0:GetExchangeItems()

	for iter_14_0, iter_14_1 in ipairs(var_14_6) do
		local var_14_7 = cloneTplTo(var_14_4, var_14_3)

		updateDrop(var_14_7:Find("IconTpl"), iter_14_1.drop)
		setText(var_14_7:Find("IconTpl/icon_bg/count"), iter_14_1.drop.count and iter_14_1.drop.count or "")
		setText(var_14_7:Find("name/Text"), shortenString(getText(var_14_7:Find("IconTpl/name")), 5))
		onToggle(arg_14_0, var_14_7, function(arg_15_0)
			if arg_15_0 then
				arg_14_0.preSelectIndex = iter_14_0

				if iter_14_0 > 1 then
					setText(var_14_0:Find("content/Text"), i18n("world_stamina_text2", iter_14_1.name, iter_14_1.stamina))
					onButton(arg_14_0, var_14_5, function()
						if iter_14_1.drop.count == 0 then
							pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))
						else
							local var_16_0 = nowWorld()
							local var_16_1 = {}
							local var_16_2 = pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d")

							if var_16_0:CheckResetProgress() and PlayerPrefs.GetString("world_stamina_reset_tip", "") ~= var_16_2 and var_16_0:GetResetWaitingTime() < 259200 and arg_14_0:GetTotalStamina() + iter_14_1.stamina > arg_14_0:GetMaxStamina() then
								PlayerPrefs.SetString("world_stamina_reset_tip", var_16_2)
								table.insert(var_16_1, function(arg_17_0)
									pg.MsgboxMgr.GetInstance():ShowMsgBox({
										content = i18n("world_stamina_resetwarning", arg_14_0:GetMaxStamina()),
										onYes = arg_17_0
									})
								end)
							end

							seriesAsync(var_16_1, function()
								pg.m02:sendNotification(GAME.WORLD_ITEM_USE, {
									count = 1,
									itemID = iter_14_1.drop.id,
									args = {}
								})
							end)
						end
					end, SFX_CONFIRM)
				elseif iter_14_0 == 1 then
					setText(var_14_0:Find("content/Text"), i18n("world_stamina_text", iter_14_1.cost, iter_14_1.stamina, iter_14_1.times, iter_14_1.limit))
					onButton(arg_14_0, var_14_5, function()
						if iter_14_1.drop.count < iter_14_1.cost then
							pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_oil"))
						elseif iter_14_1.times == 0 then
							pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))
						else
							local var_19_0 = nowWorld()
							local var_19_1 = {}
							local var_19_2 = pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d")

							if var_19_0:CheckResetProgress() and PlayerPrefs.GetString("world_stamina_reset_tip", "") ~= var_19_2 and var_19_0:GetResetWaitingTime() < 259200 and arg_14_0:GetTotalStamina() + iter_14_1.stamina > arg_14_0:GetMaxStamina() then
								PlayerPrefs.SetString("world_stamina_reset_tip", var_19_2)
								table.insert(var_19_1, function(arg_20_0)
									pg.MsgboxMgr.GetInstance():ShowMsgBox({
										content = i18n("world_stamina_resetwarning", arg_14_0:GetMaxStamina()),
										onYes = arg_20_0
									})
								end)
							end

							seriesAsync(var_19_1, function()
								pg.m02:sendNotification(GAME.WORLD_STAMINA_EXCHANGE)
							end)
						end
					end, SFX_CONFIRM)
				end
			end
		end, SFX_PANEL)
	end

	if arg_14_0.preSelectIndex then
		triggerToggle(var_14_3:GetChild(arg_14_0.preSelectIndex - 1), true)
	else
		local var_14_8 = 1

		for iter_14_2 = 2, #var_14_6 do
			if var_14_6[iter_14_2].drop.count > 0 then
				var_14_8 = iter_14_2

				break
			end
		end

		triggerToggle(var_14_3:GetChild(var_14_8 - 1), true)
	end

	setActive(arg_14_0.transform, true)
	pg.UIMgr.GetInstance():BlurPanel(arg_14_0.transform)
end

function var_0_0.Hide(arg_22_0)
	arg_22_0.preSelectIndex = nil

	setActive(arg_22_0.transform, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_22_0.transform, arg_22_0.UIMain)
end

function var_0_0.IsShowing(arg_23_0)
	if IsNil(arg_23_0.transform) then
		return false
	end

	return isActive(arg_23_0.transform)
end

function var_0_0.GetStamina(arg_24_0)
	return arg_24_0.stamina
end

function var_0_0.GetMaxStamina(arg_25_0)
	return pg.gameset.world_movepower_maxvalue.key_value
end

function var_0_0.GetExtraStamina(arg_26_0)
	return arg_26_0.staminaExtra
end

function var_0_0.GetTotalStamina(arg_27_0)
	return arg_27_0:GetStamina() + arg_27_0:GetExtraStamina()
end

function var_0_0.GetStepStaminaCost(arg_28_0)
	return pg.gameset.world_cell_cost_movepower.key_value
end

function var_0_0.GetMaxMoveStep(arg_29_0)
	return math.floor(arg_29_0:GetTotalStamina() / arg_29_0:GetStepStaminaCost())
end

function var_0_0.ConsumeStamina(arg_30_0, arg_30_1)
	arg_30_0.staminaExtra = arg_30_0.staminaExtra - arg_30_1

	if arg_30_0.staminaExtra < 0 then
		arg_30_0.stamina = arg_30_0.stamina + arg_30_0.staminaExtra
		arg_30_0.staminaExtra = 0
	end

	assert(arg_30_0.stamina >= 0, "out of stamina.")
	arg_30_0:DispatchEvent(var_0_0.EventUpdateStamina)
end

function var_0_0.PlusStamina(arg_31_0, arg_31_1)
	arg_31_0.stamina = arg_31_0.stamina + arg_31_0.staminaExtra + arg_31_1
	arg_31_0.staminaExtra = math.max(arg_31_0.stamina - arg_31_0:GetMaxStamina(), 0)
	arg_31_0.stamina = math.min(arg_31_0.stamina, arg_31_0:GetMaxStamina())

	arg_31_0:DispatchEvent(var_0_0.EventUpdateStamina)
end

function var_0_0.GetExchangeData(arg_32_0)
	local var_32_0 = pg.gameset.world_supply_value.description
	local var_32_1 = pg.gameset.world_supply_price.description
	local var_32_2 = var_32_0[math.min(#var_32_0, arg_32_0.staminaExchangeTimes + 1)]
	local var_32_3 = var_32_1[math.min(#var_32_1, arg_32_0.staminaExchangeTimes + 1)]

	return var_32_2[1], var_32_3[3], #var_32_1 - arg_32_0.staminaExchangeTimes, #var_32_1
end

function var_0_0.GetExchangeItems(arg_33_0)
	local var_33_0 = nowWorld():GetInventoryProxy()
	local var_33_1, var_33_2, var_33_3, var_33_4 = arg_33_0:GetExchangeData()
	local var_33_5 = {
		{
			drop = Drop.New({
				id = PlayerConst.ResOil,
				type = DROP_TYPE_RESOURCE,
				count = getProxy(PlayerProxy):getRawData().oil
			}),
			cost = var_33_2,
			stamina = var_33_1,
			times = var_33_3,
			limit = var_33_4
		}
	}

	for iter_33_0, iter_33_1 in ipairs(pg.gameset.world_supply_itemlist.description) do
		local var_33_6 = Drop.New({
			type = DROP_TYPE_WORLD_ITEM,
			id = iter_33_1,
			count = var_33_0:GetItemCount(iter_33_1)
		})

		table.insert(var_33_5, {
			cost = 1,
			drop = var_33_6,
			name = var_33_6:getConfig("name"),
			stamina = var_33_6:getSubClass():getItemStaminaRecover()
		})
	end

	return var_33_5
end

function var_0_0.ExchangeStamina(arg_34_0, arg_34_1, arg_34_2)
	arg_34_0.stamina = arg_34_0.stamina + arg_34_1

	if arg_34_2 then
		arg_34_0.staminaExchangeTimes = arg_34_0.staminaExchangeTimes + 1
	end

	arg_34_0:DispatchEvent(var_0_0.EventUpdateStamina)
	arg_34_0:CheckUpdateShow()
end

function var_0_0.GetDisplayStanima(arg_35_0)
	return arg_35_0:GetTotalStamina()
end

return var_0_0
