local var_0_0 = class("MainFixSettingDefaultValue")

function var_0_0.Ctor(arg_1_0)
	arg_1_0.isExecute = false
end

function var_0_0.Execute(arg_2_0, arg_2_1)
	if arg_2_0.isExecute then
		arg_2_1()

		return
	end

	arg_2_0.isExecute = true

	arg_2_0:FixMainSceneSettings()
	PlayerPrefs.Save()

	local var_2_0 = SettingsConst.GetConfigSettingsActivate(SettingsConst.UseNewMainUI) and 1 or 0

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildNewMainUI({
		isLogin = 1,
		isNewMainUI = var_2_0
	}))
	arg_2_1()
end

function var_0_0.FixMainSceneSettings(arg_3_0)
	local var_3_0 = {
		SettingsMainScenePanel.STANDBY_MODE_KEY,
		SettingsMainScenePanel.FLAGSHIP_INTERACTION_KEY
	}

	for iter_3_0, iter_3_1 in ipairs(var_3_0) do
		local var_3_1 = iter_3_1 .. "_" .. getProxy(PlayerProxy):getRawData().id

		if not PlayerPrefs.HasKey(var_3_1) then
			PlayerPrefs.SetInt(var_3_1, 1)
		end
	end
end

function var_0_0.Dispose(arg_4_0)
	arg_4_0.isExecute = false
end

return var_0_0
