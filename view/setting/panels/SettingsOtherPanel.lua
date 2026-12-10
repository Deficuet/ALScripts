local var_0_0 = class("SettingsOtherPanel", import(".SettingsBasePanel"))

function var_0_0.GetUIName(arg_1_0)
	return "SettingsOther"
end

function var_0_0.GetTitle(arg_2_0)
	return i18n("Settings_title_Other")
end

function var_0_0.GetTitleEn(arg_3_0)
	return "  / OTHER SETTINGS"
end

function var_0_0.OnInit(arg_4_0, ...)
	arg_4_0.uilist = UIItemList.New(arg_4_0._tf:Find("options"), arg_4_0._tf:Find("options/notify_tpl"))

	arg_4_0.uilist:make(function(arg_5_0, arg_5_1, arg_5_2)
		if arg_5_0 == UIItemList.EventUpdate then
			arg_4_0:UpdateItem(arg_5_1 + 1, arg_5_2)
		end
	end)
end

function var_0_0.OnUpdate(arg_6_0)
	arg_6_0.list = arg_6_0:GetList()

	arg_6_0.uilist:align(#arg_6_0.list)
end

function var_0_0.UpdateItem(arg_7_0, arg_7_1, arg_7_2)
	local var_7_0 = arg_7_0.list[arg_7_1]

	arg_7_2:Find("mask/Text"):GetComponent("ScrollText"):SetText(var_7_0.title)
	onButton(arg_7_0, arg_7_2:Find("mask/Text"), function()
		pg.m02:sendNotification(NewSettingsMediator.SHOW_DESC, var_7_0)
	end, SFX_PANEL)
	onToggle(arg_7_0, arg_7_2:Find("on"), function(arg_9_0)
		arg_7_0:OnItemSwitch(var_7_0, arg_9_0)
		arg_7_0:OnUpdateItem(var_7_0)
	end, SFX_UI_TAG, SFX_UI_CANCEL)

	if SettingsConst.GetConfigSettingsActivate(var_7_0.id) then
		triggerToggle(arg_7_2:Find("on"), true)
	else
		triggerToggle(arg_7_2:Find("off"), true)
	end

	arg_7_0:OnUpdateItemWithTr(var_7_0, arg_7_2)
end

function var_0_0.OnItemSwitch(arg_10_0, arg_10_1, arg_10_2)
	if arg_10_2 == SettingsConst.GetConfigSettingsActivate(arg_10_1.id) then
		return
	end

	local var_10_0 = {}

	switch(arg_10_1.id, {
		[SettingsConst.AutoFightBatterySaveMode] = function()
			if arg_10_2 and not pg.BrightnessMgr.GetInstance():IsPermissionGranted() then
				table.insert(var_10_0, function(arg_12_0)
					pg.MsgboxMgr.GetInstance():ShowMsgBox({
						content = i18n("words_autoFight_right"),
						onYes = function()
							pg.BrightnessMgr.GetInstance():RequestPremission(function(arg_14_0)
								if arg_14_0 then
									arg_12_0()
								else
									local var_14_0 = table.indexof(arg_10_0.list, arg_10_1)

									triggerToggle(arg_10_0.uilist.container:GetChild(var_14_0 - 1):Find("off"), true)
								end
							end)
						end,
						onNo = function()
							local var_15_0 = table.indexof(arg_10_0.list, arg_10_1)

							triggerToggle(arg_10_0.uilist.container:GetChild(var_15_0 - 1):Find("off"), true)
						end
					})
				end)
			end
		end,
		[SettingsConst.AutoFightDownFrame] = function()
			table.insert(var_10_0, function(arg_17_0)
				if arg_10_2 and not SettingsConst.GetConfigSettingsActivate(SettingsConst.AutoFightBatterySaveMode) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("words_autoFight_tips"))

					local var_17_0 = table.indexof(arg_10_0.list, arg_10_1)

					triggerToggle(arg_10_0.uilist.container:GetChild(var_17_0 - 1):Find("off"), true)

					return
				end

				arg_17_0()
			end)
		end,
		[SettingsConst.SwitchGraphicApi] = function()
			table.insert(var_10_0, function(arg_19_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					content = i18n(arg_10_2 and "graphi_api_switch_vulkan" or "graphi_api_switch_opengl"),
					onYes = arg_19_0
				})
			end)
		end
	})
	seriesAsync(var_10_0, function()
		if arg_10_1.id == SettingsConst.UseNewMainUI then
			local var_20_0 = arg_10_2 and 1 or 0

			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildNewMainUI({
				isLogin = 0,
				isNewMainUI = var_20_0
			}))
		end

		SettingsConst.SetConfigSettingsActivate(arg_10_1.id, arg_10_2)
	end)
end

function var_0_0.SetGrayOption(arg_21_0, arg_21_1)
	setGray(arg_21_0:Find("on"), not arg_21_1)
	setGray(arg_21_0:Find("off"), not arg_21_1)
end

function var_0_0.OnUpdateItem(arg_22_0, arg_22_1)
	if arg_22_1.id == SettingsConst.AutoFightBatterySaveMode then
		local var_22_0 = table.getIndex(arg_22_0.list, function(arg_23_0)
			return arg_23_0.id == SettingsConst.AutoFightDownFrame
		end)
		local var_22_1 = arg_22_0.uilist.container:GetChild(var_22_0 - 1)

		var_0_0.SetGrayOption(var_22_1, SettingsConst.GetConfigSettingsActivate(SettingsConst.AutoFightBatterySaveMode))
	end
end

function var_0_0.OnUpdateItemWithTr(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = findTF(arg_24_2, "mask/tip")

	onButton(arg_24_0, var_24_0, function()
		assert(arg_24_1.id == SettingsConst.SaveL2dState, "helpTip only support SaveL2dState")
		pg.m02:sendNotification(NewSettingsMediator.SHOW_DESC, arg_24_1)
	end, SFX_PANEL)
	setActive(var_24_0, arg_24_1.id == SettingsConst.SaveL2dState)
end

function var_0_0.GetList(arg_26_0)
	local var_26_0 = {}

	for iter_26_0, iter_26_1 in ipairs(pg.settings_other_template.all) do
		if SettingsConst.GetConfigSettingsEnable(iter_26_1) then
			table.insert(var_26_0, pg.settings_other_template[iter_26_1])
		end
	end

	table.sort(var_26_0, CompareFuncs({
		function(arg_27_0)
			return arg_27_0.type == SettingsConst.TypeGraphicApi and 1 or 0
		end,
		function(arg_28_0)
			return arg_28_0.id
		end
	}))

	return var_26_0
end

return var_0_0
