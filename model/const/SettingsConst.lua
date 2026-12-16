local var_0_0 = class("SettingsConst")

var_0_0.TypeLocal = 0
var_0_0.TypeServer = 1
var_0_0.TypeOther = 2
var_0_0.TypeGraphicApi = 3
var_0_0.DisplayCustomShipName = 1
var_0_0.VibrateOnAutoBattle = 2
var_0_0.VibrateOnNewShip = 3
var_0_0.ShowOnRepeatShip = 4
var_0_0.ShowTouchEffect = 5
var_0_0.LoadingBgAdapt = 6
var_0_0.HidePaintingBgInBattle = 7
var_0_0.ShowBattleExposeLine = 8
var_0_0.AutoFightBatterySaveMode = 9
var_0_0.AutoFightDownFrame = 10
var_0_0.AllowFriendVisitBackyard = 11
var_0_0.ShowFriendBackyardVisit = 12
var_0_0.ShowMyBackyardVisit = 13
var_0_0.ConfirmOnQuickChangeEquip = 14
var_0_0.EnableL2dGyro = 15
var_0_0.ShowProposeNameColor = 16
var_0_0.DisplayBattleResultPainting = 17
var_0_0.SaveL2dState = 18
var_0_0.UseNewMainUI = 19
var_0_0.NeverSleepInMainUI = 20
var_0_0.ShowL2dResetInMainScene = 21
var_0_0.AutoLockNewShip = 22
var_0_0.NotificationIslandVisiter = 23
var_0_0.SwitchGraphicApi = 24
var_0_0.FilterLowEnegyShipInFleet = 25

function var_0_0.GetConfigSettingsNameKey(arg_1_0)
	local var_1_0 = pg.settings_other_template[arg_1_0]

	if var_1_0.type == var_0_0.TypeServer then
		return tonumber(var_1_0.name)
	else
		return var_1_0.name
	end
end

function var_0_0.GetConfigSettingsEnable(arg_2_0)
	if pg.settings_other_template[arg_2_0].type == var_0_0.TypeGraphicApi and not PermissionHelper.IsAndroid() then
		return false
	end

	return switch(arg_2_0, {
		[var_0_0.AutoFightBatterySaveMode] = function()
			return not LOCK_BATTERY_SAVEMODE
		end,
		[var_0_0.AutoFightDownFrame] = function()
			return not LOCK_BATTERY_SAVEMODE
		end,
		[var_0_0.EnableL2dGyro] = function()
			return not LOCK_L2D_GYRO
		end
	}, function()
		return true
	end)
end

function var_0_0.GetConfigSettingsActivate(arg_7_0)
	if not var_0_0.GetConfigSettingsEnable(arg_7_0) then
		return false
	end

	local var_7_0 = pg.settings_other_template[arg_7_0]
	local var_7_1 = var_0_0.GetConfigSettingsNameKey(arg_7_0)
	local var_7_2
	local var_7_3 = defaultValue(var_7_2, switch(arg_7_0, {
		[var_0_0.SwitchGraphicApi] = function()
			return GraphApiHelper.IsUsingVulkan()
		end,
		[var_0_0.DisplayBattleResultPainting] = function()
			if PlayerPrefs.HasKey("BATTLERESULT_SKIP_DISPAY_PAINTING") then
				PlayerPrefs.SetInt(var_7_1, PlayerPrefs.GetInt("BATTLERESULT_SKIP_DISPAY_PAINTING"))
				PlayerPrefs.DeleteKey("BATTLERESULT_SKIP_DISPAY_PAINTING")
				PlayerPrefs.Save()
			end

			return nil
		end,
		[var_0_0.AutoFightBatterySaveMode] = function()
			if not pg.BrightnessMgr.GetInstance():IsPermissionGranted() then
				return false
			end

			return nil
		end,
		[var_0_0.UseNewMainUI] = function()
			local var_11_0 = getProxy(PlayerProxy):getRawData()

			if PlayerPrefs.HasKey("USAGE_NEW_MAINUI" .. var_11_0.id) then
				PlayerPrefs.SetInt("USAGE_NEW_MAINUI", PlayerPrefs.GetInt("USAGE_NEW_MAINUI" .. var_11_0.id))
				PlayerPrefs.DeleteKey("USAGE_NEW_MAINUI" .. var_11_0.id)
				PlayerPrefs.Save()
			end

			return nil
		end
	}))
	local var_7_4 = defaultValue(var_7_3, switch(var_7_0.type, {
		[var_0_0.TypeLocal] = function()
			return PlayerPrefs.GetInt(var_7_1, var_7_0.default) > 0
		end,
		[var_0_0.TypeServer] = function()
			local var_13_0 = var_7_0.default == 1

			if getProxy(PlayerProxy):getRawData():GetCommonFlag(var_7_1) then
				return not var_13_0
			else
				return var_13_0
			end
		end,
		[var_0_0.TypeOther] = function()
			return nil
		end,
		[var_0_0.TypeGraphicApi] = function()
			return nil
		end
	}))
	local var_7_5 = defaultValue(var_7_4, var_7_0.default)

	if type(var_7_5) == "number" then
		return var_7_5 > 0
	end

	return var_7_5 == true
end

function var_0_0.SetConfigSettingsActivate(arg_16_0, arg_16_1)
	local var_16_0 = pg.settings_other_template[arg_16_0]
	local var_16_1 = var_16_0.name

	switch(var_16_0.type, {
		[var_0_0.TypeLocal] = function()
			PlayerPrefs.SetInt(var_16_1, arg_16_1 and 1 or 0)
			PlayerPrefs.Save()
		end,
		[var_0_0.TypeServer] = function()
			local var_18_0 = var_16_0.default == 1

			if arg_16_1 == var_18_0 then
				pg.m02:sendNotification(GAME.CANCEL_COMMON_FLAG, {
					flagID = var_16_1
				})
			else
				pg.m02:sendNotification(GAME.COMMON_FLAG, {
					flagID = var_16_1
				})
			end
		end,
		[var_0_0.TypeOther] = function()
			return
		end,
		[var_0_0.TypeGraphicApi] = function()
			return
		end
	})
	switch(arg_16_0, {
		[var_0_0.ShowTouchEffect] = function()
			pg.ClickEffectMgr.GetInstance():UpdateTouchEffect()
		end,
		[var_0_0.SwitchGraphicApi] = function()
			GraphApiHelper.SetForceGraphApi(arg_16_1 and GraphApiHelper.Api.Force_Vulkan or GraphApiHelper.Api.Force_OpenGLES)
			Application.Quit()
		end
	})
end

var_0_0.OtherSettingsDefaultValue = {
	setFlagRandom = 0,
	collection_Help = 0,
	maxLevelHelp = 0,
	main_scene_word_toggle = 1,
	setFlagShipforskinatlas = 0,
	setFlagShip = 0,
	ShipSkinBGM = 1
}

function var_0_0.GetOtherSettingsActivate(arg_23_0)
	return PlayerPrefs.GetInt(arg_23_0, var_0_0.OtherSettingsDefaultValue[arg_23_0]) > 0
end

function var_0_0.SetOtherSettingsActivate(arg_24_0, arg_24_1)
	PlayerPrefs.SetInt(arg_24_0, arg_24_1 and 1 or 0)
	PlayerPrefs.Save()
end

return var_0_0
