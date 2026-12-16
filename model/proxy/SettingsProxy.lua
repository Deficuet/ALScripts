local var_0_0 = class("SettingsProxy", pm.Proxy)

function var_0_0.onRegister(arg_1_0)
	arg_1_0._screenRatio = PlayerPrefs.GetFloat("SetScreenRatio", ADAPT_TARGET)
	NotchAdapt.CheckNotchRatio = arg_1_0._screenRatio
	arg_1_0._nextTipActBossTime = PlayerPrefs.GetInt("ActBossTipLastTime", 0)

	if GetZeroTime() <= arg_1_0._nextTipActBossTime then
		arg_1_0.nextTipActBossExchangeTicket = PlayerPrefs.GetInt("ActBossTip", 0)
	end

	arg_1_0:resetEquipSceneIndex()

	arg_1_0.lastRequestVersionTime = nil
	arg_1_0.newVersionKickFlag = nil
	arg_1_0.worldBossFlag = {}
	arg_1_0.worldFlag = {}
end

function var_0_0.SetWorldBossFlag(arg_2_0, arg_2_1, arg_2_2)
	if arg_2_0.worldBossFlag[arg_2_1] ~= arg_2_2 then
		arg_2_0.worldBossFlag[arg_2_1] = arg_2_2

		PlayerPrefs.SetInt("worldBossFlag" .. arg_2_1, arg_2_2 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetWorldBossFlag(arg_3_0, arg_3_1)
	if not arg_3_0.worldBossFlag[arg_3_1] then
		arg_3_0.worldBossFlag[arg_3_1] = PlayerPrefs.GetInt("worldBossFlag" .. arg_3_1, 1) > 0
	end

	return arg_3_0.worldBossFlag[arg_3_1]
end

function var_0_0.SetWorldFlag(arg_4_0, arg_4_1, arg_4_2)
	if arg_4_0.worldFlag[arg_4_1] ~= arg_4_2 then
		arg_4_0.worldFlag[arg_4_1] = arg_4_2

		PlayerPrefs.SetInt("world_flag_" .. arg_4_1, arg_4_2 and 1 or 0)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetWorldFlag(arg_5_0, arg_5_1)
	if not arg_5_0.worldFlag[arg_5_1] then
		arg_5_0.worldFlag[arg_5_1] = PlayerPrefs.GetInt("world_flag_" .. arg_5_1, 0) > 0
	end

	return arg_5_0.worldFlag[arg_5_1]
end

function var_0_0.GetDockYardLockBtnFlag(arg_6_0)
	if not arg_6_0.dockYardLockFlag then
		local var_6_0 = getProxy(PlayerProxy):getRawData().id

		arg_6_0.dockYardLockFlag = PlayerPrefs.GetInt("DockYardLockFlag" .. var_6_0, 0) > 0
	end

	return arg_6_0.dockYardLockFlag
end

function var_0_0.SetDockYardLockBtnFlag(arg_7_0, arg_7_1)
	if arg_7_0.dockYardLockFlag ~= arg_7_1 then
		local var_7_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("DockYardLockFlag" .. var_7_0, arg_7_1 and 1 or 0)
		PlayerPrefs.Save()

		arg_7_0.dockYardLockFlag = arg_7_1
	end
end

function var_0_0.GetDockYardLevelBtnFlag(arg_8_0)
	if not arg_8_0.dockYardLevelFlag then
		local var_8_0 = getProxy(PlayerProxy):getRawData().id

		arg_8_0.dockYardLevelFlag = PlayerPrefs.GetInt("DockYardLevelFlag" .. var_8_0, 0) > 0
	end

	return arg_8_0.dockYardLevelFlag
end

function var_0_0.SetDockYardLevelBtnFlag(arg_9_0, arg_9_1)
	if arg_9_0.dockYardLevelFlag ~= arg_9_1 then
		local var_9_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("DockYardLevelFlag" .. var_9_0, arg_9_1 and 1 or 0)
		PlayerPrefs.Save()

		arg_9_0.dockYardLevelFlag = arg_9_1
	end
end

function var_0_0.IsShowCollectionHelp(arg_10_0)
	return SettingsConst.GetOtherSettingsActivate("collection_Help")
end

function var_0_0.SetCollectionHelpFlag(arg_11_0, arg_11_1)
	if arg_11_0:IsShowCollectionHelp() ~= arg_11_1 then
		SettingsConst.SetOtherSettingsActivate("collection_Help", arg_11_1)
	end
end

function var_0_0.IsBGMEnable(arg_12_0)
	return SettingsConst.GetOtherSettingsActivate("ShipSkinBGM")
end

function var_0_0.SetBgmFlag(arg_13_0, arg_13_1)
	if arg_13_0:IsBGMEnable() ~= arg_13_1 then
		SettingsConst.SetOtherSettingsActivate("ShipSkinBGM", arg_13_1)
	end
end

function var_0_0.IsEnableMainMusicPlayer(arg_14_0)
	return true
end

function var_0_0.getSkinPosSetting(arg_15_0, arg_15_1)
	local var_15_0 = arg_15_1:GetRecordPosKey()
	local var_15_1 = arg_15_0:GetCurrMainUIStyleKeyForSkinShop()

	if PlayerPrefs.HasKey(var_15_1 .. tostring(var_15_0) .. "_scale") then
		local var_15_2 = PlayerPrefs.GetFloat(var_15_1 .. tostring(var_15_0) .. "_x", 0)
		local var_15_3 = PlayerPrefs.GetFloat(var_15_1 .. tostring(var_15_0) .. "_y", 0)
		local var_15_4 = PlayerPrefs.GetFloat(var_15_1 .. tostring(var_15_0) .. "_scale", 1)

		return var_15_2, var_15_3, var_15_4
	else
		return nil
	end
end

function var_0_0.setSkinPosSetting(arg_16_0, arg_16_1, arg_16_2, arg_16_3, arg_16_4)
	local var_16_0 = arg_16_1:GetRecordPosKey()
	local var_16_1 = arg_16_0:GetCurrMainUIStyleKeyForSkinShop()

	PlayerPrefs.SetFloat(var_16_1 .. tostring(var_16_0) .. "_x", arg_16_2)
	PlayerPrefs.SetFloat(var_16_1 .. tostring(var_16_0) .. "_y", arg_16_3)
	PlayerPrefs.SetFloat(var_16_1 .. tostring(var_16_0) .. "_scale", arg_16_4)
	PlayerPrefs.Save()
end

function var_0_0.setSkinScaleSetting(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4)
	local var_17_0 = arg_17_1:GetRecordPosKey()
	local var_17_1 = tostring(var_17_0) .. arg_17_2 .. "_" .. arg_17_3 .. "_part_scale"

	PlayerPrefs.SetFloat(tostring(var_17_0) .. arg_17_2 .. "_" .. arg_17_3 .. "_part_scale", arg_17_4)
end

function var_0_0.getSkinScaleSetting(arg_18_0, arg_18_1, arg_18_2, arg_18_3)
	local var_18_0
	local var_18_1 = arg_18_1:GetRecordPosKey()
	local var_18_2 = tostring(var_18_1) .. arg_18_2 .. "_" .. arg_18_3 .. "_part_scale"

	if PlayerPrefs.HasKey(var_18_2) then
		var_18_0 = PlayerPrefs.GetFloat(var_18_2, 1)
	else
		return 1
	end

	return var_18_0
end

function var_0_0.GetCurrMainUIStyleKeyForSkinShop(arg_19_0)
	local var_19_0 = arg_19_0:GetMainSceneThemeStyle()

	if var_19_0 == NewMainScene.THEME_CLASSIC then
		return ""
	else
		return var_19_0
	end
end

function var_0_0.resetSkinPosSetting(arg_20_0, arg_20_1)
	local var_20_0 = arg_20_1:GetRecordPosKey()

	PlayerPrefs.DeleteKey(tostring(var_20_0) .. "_x")
	PlayerPrefs.DeleteKey(tostring(var_20_0) .. "_y")
	PlayerPrefs.DeleteKey(tostring(var_20_0) .. "_scale")
	PlayerPrefs.Save()
end

function var_0_0.getCharacterSetting(arg_21_0, arg_21_1, arg_21_2)
	return PlayerPrefs.GetInt(tostring(arg_21_1) .. "_" .. arg_21_2, 1) > 0
end

function var_0_0.setCharacterSetting(arg_22_0, arg_22_1, arg_22_2, arg_22_3)
	PlayerPrefs.SetInt(tostring(arg_22_1) .. "_" .. arg_22_2, arg_22_3 and 1 or 0)
	PlayerPrefs.Save()
end

function var_0_0.getCurrentSecretaryIndex(arg_23_0)
	local var_23_0 = PlayerPrefs.GetInt("currentSecretaryIndex", 1)

	if var_23_0 > PlayerVitaeShipsPage.GetAllUnlockSlotCnt() then
		arg_23_0:setCurrentSecretaryIndex(1)

		return 1
	else
		return PlayerVitaeShipsPage.GetSlotIndexList()[var_23_0]
	end
end

function var_0_0.rotateCurrentSecretaryIndex(arg_24_0)
	local function var_24_0()
		return getProxy(PlayerProxy):getRawData():ExistEducateChar() and getProxy(SettingsProxy):GetFlagShipDisplayMode() ~= FlAG_SHIP_DISPLAY_NO_EDUCATECHAR
	end

	local function var_24_1()
		return getProxy(PlayerProxy):getRawData():ExistCgChar() and getProxy(SettingsProxy):GetFlagCgShipDisplayMode() ~= FlAG_SHIP_DISPLAY_NO_CG
	end

	local var_24_2 = PlayerPrefs.GetInt("currentSecretaryIndex", 1)
	local var_24_3, var_24_4 = PlayerVitaeShipsPage.GetSlotMaxCnt()
	local var_24_5 = var_24_4 + (var_24_0() and 1 or 0) + (var_24_1() and 1 or 0)
	local var_24_6 = var_24_2 + 1

	if var_24_5 < var_24_6 then
		var_24_6 = 1
	end

	arg_24_0:setCurrentSecretaryIndex(var_24_6)
	pg.m02:sendNotification(GAME.ROTATE_PAINTING_INDEX)
end

function var_0_0.setCurrentSecretaryIndex(arg_27_0, arg_27_1)
	PlayerPrefs.SetInt("currentSecretaryIndex", arg_27_1)
	PlayerPrefs.Save()
end

function var_0_0.SetFlagShip(arg_28_0, arg_28_1)
	if arg_28_0:GetSetFlagShip() ~= arg_28_1 then
		SettingsConst.SetOtherSettingsActivate("setFlagShip", arg_28_1)
	end
end

function var_0_0.GetSetFlagShip(arg_29_0)
	return SettingsConst.GetOtherSettingsActivate("setFlagShip")
end

function var_0_0.SetFlagShipForSkinAtlas(arg_30_0, arg_30_1)
	if arg_30_0:GetSetFlagShipForSkinAtlas() ~= arg_30_1 then
		SettingsConst.SetOtherSettingsActivate("setFlagShipforskinatlas", arg_30_1)
	end
end

function var_0_0.GetSetFlagShipForSkinAtlas(arg_31_0)
	return SettingsConst.GetOtherSettingsActivate("setFlagShipforskinatlas")
end

function var_0_0.SetFlagRandom(arg_32_0, arg_32_1)
	if arg_32_0:GetFlagRandom() ~= arg_32_1 then
		SettingsConst.SetOtherSettingsActivate("setFlagRandom", arg_32_1)
	end
end

function var_0_0.GetFlagRandom(arg_33_0)
	return SettingsConst.GetOtherSettingsActivate("setFlagRandom")
end

function var_0_0.CheckNeedUserAgreement(arg_34_0)
	if PLATFORM_CODE == PLATFORM_KR then
		return false
	elseif PLATFORM_CODE == PLATFORM_CH then
		return false
	elseif PLATFORM_CODE == PLATFORM_JP then
		return false
	else
		return arg_34_0:GetUserAgreementFlag() > PlayerPrefs.GetInt("userAgreement", 0)
	end
end

function var_0_0.GetUserAgreementFlag(arg_35_0)
	local var_35_0 = USER_AGREEMENT_FLAG_DEFAULT

	if PLATFORM_CODE == PLATFORM_CHT then
		var_35_0 = USER_AGREEMENT_FLAG_TW
	end

	return var_35_0
end

function var_0_0.SetUserAgreement(arg_36_0)
	if arg_36_0:CheckNeedUserAgreement() then
		local var_36_0 = arg_36_0:GetUserAgreementFlag()

		PlayerPrefs.SetInt("userAgreement", var_36_0)
		PlayerPrefs.Save()
	end
end

function var_0_0.setEquipSceneIndex(arg_37_0, arg_37_1)
	arg_37_0._equipSceneIndex = arg_37_1
end

function var_0_0.getEquipSceneIndex(arg_38_0)
	return arg_38_0._equipSceneIndex
end

function var_0_0.resetEquipSceneIndex(arg_39_0)
	arg_39_0._equipSceneIndex = StoreHouseConst.WARP_TO_MATERIAL
end

function var_0_0.setActivityLayerIndex(arg_40_0, arg_40_1)
	arg_40_0._activityLayerIndex = arg_40_1
end

function var_0_0.getActivityLayerIndex(arg_41_0)
	return arg_41_0._activityLayerIndex
end

function var_0_0.resetActivityLayerIndex(arg_42_0)
	arg_42_0._activityLayerIndex = 1
end

function var_0_0.setBackyardRemind(arg_43_0)
	local var_43_0 = tostring(GetZeroTime())

	if PlayerPrefs.GetString("backyardRemind", "") ~= var_43_0 then
		PlayerPrefs.SetString("backyardRemind", var_43_0)
		PlayerPrefs.Save()
	end
end

function var_0_0.getBackyardRemind(arg_44_0)
	local var_44_0 = PlayerPrefs.GetString("backyardRemind", "")

	if noEmptyStr(var_44_0) then
		return tonumber(var_44_0)
	else
		return 0
	end
end

function var_0_0.getMaxLevelHelp(arg_45_0)
	return SettingsConst.GetOtherSettingsActivate("maxLevelHelp")
end

function var_0_0.setMaxLevelHelp(arg_46_0, arg_46_1)
	if arg_46_0:getMaxLevelHelp() ~= arg_46_1 then
		SettingsConst.SetOtherSettingsActivate("maxLevelHelp", arg_46_1)
	end
end

function var_0_0.setStopBuildSpeedupRemind(arg_47_0)
	arg_47_0.isStopBuildSpeedupReamind = true
end

function var_0_0.getStopBuildSpeedupRemind(arg_48_0)
	return arg_48_0.isStopBuildSpeedupReamind
end

function var_0_0.checkReadHelp(arg_49_0, arg_49_1)
	if not getProxy(PlayerProxy):getData() then
		return true
	end

	if arg_49_1 == "help_backyard" then
		return true
	elseif pg.SeriesGuideMgr.GetInstance():isEnd() then
		local var_49_0 = PlayerPrefs.GetInt(arg_49_1, 0)

		return PlayerPrefs.GetInt(arg_49_1, 0) > 0
	end

	return true
end

function var_0_0.recordReadHelp(arg_50_0, arg_50_1)
	PlayerPrefs.SetInt(arg_50_1, 1)
	PlayerPrefs.Save()
end

function var_0_0.clearAllReadHelp(arg_51_0)
	PlayerPrefs.DeleteKey("tactics_lesson_system_introduce")
	PlayerPrefs.DeleteKey("help_shipinfo_equip")
	PlayerPrefs.DeleteKey("help_shipinfo_detail")
	PlayerPrefs.DeleteKey("help_shipinfo_intensify")
	PlayerPrefs.DeleteKey("help_shipinfo_upgrate")
	PlayerPrefs.DeleteKey("help_backyard")
	PlayerPrefs.DeleteKey("has_entered_class")
	PlayerPrefs.DeleteKey("help_commander_info")
	PlayerPrefs.DeleteKey("help_commander_play")
	PlayerPrefs.DeleteKey("help_commander_ability")
	PlayerPrefs.DeleteKey("loveactivity_help_tips")
end

function var_0_0.setAutoBattleTip(arg_52_0)
	local var_52_0 = GetZeroTime()

	PlayerPrefs.SetInt("AutoBattleTip", var_52_0)
	PlayerPrefs.Save()
end

function var_0_0.IsShowStickInCombat(arg_53_0)
	return PlayerPrefs.GetInt("combat_ui_always_show_stick", 0) > 0
end

function var_0_0.SetShowStickInCombat(arg_54_0, arg_54_1)
	PlayerPrefs.SetInt("combat_ui_always_show_stick", arg_54_1 and 1 or 0)
	PlayerPrefs.Save()
end

function var_0_0.isTipAutoBattle(arg_55_0)
	return pg.TimeMgr.GetInstance():GetServerTime() > PlayerPrefs.GetInt("AutoBattleTip", 0)
end

function var_0_0.setActBossExchangeTicketTip(arg_56_0, arg_56_1)
	if arg_56_0.nextTipActBossExchangeTicket == arg_56_1 then
		return
	end

	arg_56_0.nextTipActBossExchangeTicket = arg_56_1

	local var_56_0 = GetZeroTime()

	if var_56_0 > arg_56_0._nextTipActBossTime then
		arg_56_0._nextTipActBossTime = var_56_0

		PlayerPrefs.SetInt("ActBossTipLastTime", var_56_0)
	end

	PlayerPrefs.SetInt("ActBossTip", arg_56_1)
	PlayerPrefs.Save()
end

function var_0_0.isTipActBossExchangeTicket(arg_57_0)
	if pg.TimeMgr.GetInstance():GetServerTime() > arg_57_0._nextTipActBossTime then
		return nil
	end

	return arg_57_0.nextTipActBossExchangeTicket
end

function var_0_0.SetScreenRatio(arg_58_0, arg_58_1)
	if arg_58_0._screenRatio ~= arg_58_1 then
		arg_58_0._screenRatio = arg_58_1

		PlayerPrefs.SetFloat("SetScreenRatio", arg_58_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetScreenRatio(arg_59_0)
	return arg_59_0._screenRatio
end

function var_0_0.CheckLargeScreen(arg_60_0)
	return Screen.width / Screen.height > 2
end

function var_0_0.IsShowBeatMonseterNianCurtain(arg_61_0)
	local var_61_0 = getProxy(PlayerProxy):getRawData()

	return pg.TimeMgr.GetInstance():GetServerTime() > tonumber(PlayerPrefs.GetString("HitMonsterNianLayer2020" .. var_61_0.id, "0"))
end

function var_0_0.SetBeatMonseterNianFlag(arg_62_0)
	local var_62_0 = getProxy(PlayerProxy):getRawData()

	PlayerPrefs.SetString("HitMonsterNianLayer2020" .. var_62_0.id, GetZeroTime())
	PlayerPrefs.Save()
end

function var_0_0.ShouldShowEventActHelp(arg_63_0)
	if not arg_63_0.actEventFlag then
		local var_63_0 = getProxy(PlayerProxy):getRawData().id

		arg_63_0.actEventFlag = PlayerPrefs.GetInt("event_act_help1" .. var_63_0, 0) > 0
	end

	return not arg_63_0.actEventFlag
end

function var_0_0.MarkEventActHelpFlag(arg_64_0)
	if not arg_64_0.actEventFlag then
		arg_64_0.actEventFlag = true

		local var_64_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("event_act_help1" .. var_64_0, 1)
		PlayerPrefs.Save()
	end
end

function var_0_0.SetStorySpeed(arg_65_0, arg_65_1)
	arg_65_0.storySpeed = arg_65_1

	local var_65_0

	if getProxy(PlayerProxy) then
		var_65_0 = getProxy(PlayerProxy):getRawData().id
	else
		var_65_0 = 1
	end

	PlayerPrefs.SetInt("story_speed_flag" .. var_65_0, arg_65_1)
	PlayerPrefs.Save()
end

function var_0_0.GetStorySpeed(arg_66_0)
	if not arg_66_0.storySpeed then
		local var_66_0

		if getProxy(PlayerProxy) then
			var_66_0 = getProxy(PlayerProxy):getRawData().id
		else
			var_66_0 = 1
		end

		arg_66_0.storySpeed = PlayerPrefs.GetInt("story_speed_flag" .. var_66_0, 0)
	end

	return arg_66_0.storySpeed
end

function var_0_0.GetStoryAutoPlayFlag(arg_67_0)
	return PlayerPrefs.GetInt("story_autoplay_flag", 0) > 0
end

function var_0_0.SetStoryAutoPlayFlag(arg_68_0, arg_68_1)
	if arg_68_0:GetStoryAutoPlayFlag() ~= arg_68_1 then
		PlayerPrefs.SetInt("story_autoplay_flag", arg_68_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetPaintingDownloadPrefs(arg_69_0)
	return PlayerPrefs.GetInt("Painting_Download_Prefs", 0)
end

function var_0_0.SetPaintingDownloadPrefs(arg_70_0, arg_70_1)
	PlayerPrefs.SetInt("Painting_Download_Prefs", arg_70_1)
end

function var_0_0.ShouldShipMainSceneWord(arg_71_0)
	return SettingsConst.GetOtherSettingsActivate("main_scene_word_toggle")
end

function var_0_0.SaveMainSceneWordFlag(arg_72_0, arg_72_1)
	if arg_72_0:ShouldShipMainSceneWord() ~= arg_72_1 then
		SettingsConst.SetOtherSettingsActivate("main_scene_word_toggle", arg_72_1)
	end
end

function var_0_0.RecordFrameRate(arg_73_0)
	if not arg_73_0.originalFrameRate then
		arg_73_0.originalFrameRate = Application.targetFrameRate
	end
end

function var_0_0.RestoreFrameRate(arg_74_0)
	if arg_74_0.originalFrameRate then
		Application.targetFrameRate = arg_74_0.originalFrameRate
		arg_74_0.originalFrameRate = nil
	end
end

function var_0_0.ResetTimeLimitSkinShopTip(arg_75_0)
	arg_75_0.isTipLimitSkinShop = PlayerPrefs.GetInt("tipLimitSkinShopTime_", 0) <= pg.TimeMgr.GetInstance():GetServerTime()

	if arg_75_0.isTipLimitSkinShop then
		arg_75_0.nextTipLimitSkinShopTime = GetZeroTime()
	end
end

function var_0_0.ShouldTipTimeLimitSkinShop(arg_76_0)
	return arg_76_0.isTipLimitSkinShop
end

function var_0_0.SetNextTipTimeLimitSkinShop(arg_77_0)
	if arg_77_0.isTipLimitSkinShop and arg_77_0.nextTipLimitSkinShopTime then
		PlayerPrefs.SetInt("tipLimitSkinShopTime_", arg_77_0.nextTipLimitSkinShopTime)
		PlayerPrefs.Save()

		arg_77_0.nextTipLimitSkinShopTime = nil
		arg_77_0.isTipLimitSkinShop = false
	end
end

function var_0_0.WorldBossProgressTipFlag(arg_78_0, arg_78_1)
	if arg_78_0.WorldBossProgressTipValue ~= arg_78_1 then
		arg_78_0.WorldBossProgressTipValue = arg_78_1

		PlayerPrefs.SetString("_WorldBossProgressTipFlag_", arg_78_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetWorldBossProgressTipFlag(arg_79_0)
	if not arg_79_0.WorldBossProgressTipValue then
		local var_79_0 = pg.gameset.joint_boss_ticket.description
		local var_79_1 = var_79_0[1] + var_79_0[2]
		local var_79_2 = var_79_0[1] .. "&" .. var_79_1
		local var_79_3 = PlayerPrefs.GetString("_WorldBossProgressTipFlag_", var_79_2)

		arg_79_0.WorldBossProgressTipValue = var_79_3

		return var_79_3
	else
		return arg_79_0.WorldBossProgressTipValue
	end
end

function var_0_0.GetWorldBossProgressTipTable(arg_80_0)
	local var_80_0 = arg_80_0:GetWorldBossProgressTipFlag()

	if not var_80_0 or var_80_0 == "" then
		return {}
	end

	return string.split(var_80_0, "&")
end

function var_0_0.GetChatFlag(arg_81_0)
	if not arg_81_0.chatFlag then
		local var_81_0 = {
			ChatConst.ChannelWorld,
			ChatConst.ChannelPublic,
			ChatConst.ChannelFriend
		}

		if getProxy(GuildProxy):getRawData() then
			table.insert(var_81_0, ChatConst.ChannelGuild)
		end

		arg_81_0.chatFlag = PlayerPrefs.GetInt("chat__setting", IndexConst.Flags2Bits(var_81_0))
	end

	return arg_81_0.chatFlag
end

function var_0_0.SetChatFlag(arg_82_0, arg_82_1)
	if arg_82_0.chatFlag ~= arg_82_1 then
		arg_82_0.chatFlag = arg_82_1

		PlayerPrefs.SetInt("chat__setting", arg_82_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.IsShowActivityMapSPTip()
	local var_83_0 = getProxy(PlayerProxy):getRawData()

	return pg.TimeMgr.GetInstance():GetServerTime() > PlayerPrefs.GetInt("ActivityMapSPTip" .. var_83_0.id, 0)
end

function var_0_0.SetActivityMapSPTip()
	local var_84_0 = getProxy(PlayerProxy):getRawData()

	PlayerPrefs.SetInt("ActivityMapSPTip" .. var_84_0.id, GetZeroTime())
	PlayerPrefs.Save()
end

function var_0_0.IsTipNewTheme(arg_85_0)
	local var_85_0 = pg.backyard_theme_template
	local var_85_1 = var_85_0.all[#var_85_0.all]
	local var_85_2 = var_85_0[var_85_1].ids[1]
	local var_85_3 = pg.furniture_shop_template[var_85_2]
	local var_85_4 = getProxy(PlayerProxy):getRawData().id
	local var_85_5 = PlayerPrefs.GetInt(var_85_4 .. "IsTipNewTheme" .. var_85_1, 0) == 0

	if var_85_3 and var_85_3.new == 1 and pg.TimeMgr.GetInstance():inTime(var_85_3.time) and var_85_5 then
		arg_85_0.lastThemeId = var_85_1
	else
		arg_85_0.lastThemeId = nil
	end

	return arg_85_0.lastThemeId ~= nil
end

function var_0_0.UpdateNewThemeValue(arg_86_0)
	if arg_86_0.lastThemeId then
		local var_86_0 = arg_86_0.lastThemeId
		local var_86_1 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt(var_86_1 .. "IsTipNewTheme" .. var_86_0, 1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetNewGemFurnitureLocalCache(arg_87_0)
	if not arg_87_0.cacheGemFuruitures then
		arg_87_0.cacheGemFuruitures = {}

		local var_87_0 = getProxy(PlayerProxy):getRawData().id
		local var_87_1 = PlayerPrefs.GetString(var_87_0 .. "IsTipNewGenFurniture")

		if var_87_1 ~= "" then
			local var_87_2 = string.split(var_87_1, "#")

			for iter_87_0, iter_87_1 in ipairs(var_87_2) do
				arg_87_0.cacheGemFuruitures[tonumber(iter_87_1)] = true
			end
		end
	end

	return arg_87_0.cacheGemFuruitures
end

function var_0_0.IsTipNewGemFurniture(arg_88_0)
	local var_88_0 = arg_88_0:GetNewGemFurnitureLocalCache()
	local var_88_1 = getProxy(DormProxy):GetTag7Furnitures()

	if _.any(var_88_1, function(arg_89_0)
		return pg.furniture_shop_template[arg_89_0].new == 1 and not var_88_0[arg_89_0]
	end) then
		arg_88_0.newGemFurniture = var_88_1
	else
		arg_88_0.newGemFurniture = nil
	end

	return arg_88_0.newGemFurniture ~= nil
end

function var_0_0.UpdateNewGemFurnitureValue(arg_90_0)
	if arg_90_0.newGemFurniture then
		for iter_90_0, iter_90_1 in pairs(arg_90_0.newGemFurniture) do
			arg_90_0.cacheGemFuruitures[iter_90_1] = true
		end

		local var_90_0 = table.concat(arg_90_0.newGemFurniture, "#")
		local var_90_1 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetString(var_90_1 .. "IsTipNewGenFurniture", var_90_0)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetRandomFlagShipList(arg_91_0)
	if arg_91_0.randomFlagShipList then
		return arg_91_0.randomFlagShipList
	end

	local var_91_0 = getProxy(PlayerProxy):getRawData().id
	local var_91_1 = PlayerPrefs.GetString("RandomFlagShipList" .. var_91_0, "")

	if var_91_1 == "" then
		arg_91_0.randomFlagShipList = {}
	else
		arg_91_0.randomFlagShipList = string.split(var_91_1, "#")
	end

	return arg_91_0.randomFlagShipList
end

function var_0_0.IsRandomFlagShip(arg_92_0, arg_92_1)
	if not arg_92_0.randomFlagShipMap then
		arg_92_0.randomFlagShipMap = {}

		for iter_92_0, iter_92_1 in ipairs(arg_92_0:GetRandomFlagShipList()) do
			arg_92_0.randomFlagShipMap[iter_92_1] = true
		end
	end

	return arg_92_0.randomFlagShipMap[arg_92_1] == true
end

function var_0_0.IsOpenRandomFlagShip(arg_93_0)
	local var_93_0 = arg_93_0:GetRandomFlagShipList()
	local var_93_1 = getProxy(BayProxy)

	return #var_93_0 > 0 and _.any(var_93_0, function(arg_94_0)
		local var_94_0, var_94_1 = ShipPhantom.UnpackMark(arg_94_0)

		return var_93_1:RawGetShipById(var_94_0) ~= nil
	end)
end

function var_0_0.UpdateRandomFlagShipList(arg_95_0, arg_95_1)
	arg_95_0.randomFlagShipMap = nil
	arg_95_0.randomFlagShipList = arg_95_1

	for iter_95_0, iter_95_1 in ipairs(arg_95_1) do
		local var_95_0 = getProxy(BayProxy):GetShipPhantom(iter_95_1)

		if var_95_0 and var_95_0.phantomId > 0 then
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildPhantom(var_95_0:getSkinId()))
		end
	end

	local var_95_1 = table.concat(arg_95_1, "#")
	local var_95_2 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetString("RandomFlagShipList" .. var_95_2, var_95_1)
	PlayerPrefs.Save()
end

function var_0_0.GetPrevRandomFlagShipTime(arg_96_0)
	if arg_96_0.prevRandomFlagShipTime then
		return arg_96_0.prevRandomFlagShipTime
	end

	local var_96_0 = getProxy(PlayerProxy):getRawData().id

	arg_96_0.prevRandomFlagShipTime = PlayerPrefs.GetInt("RandomFlagShipTime" .. var_96_0, 0)

	return arg_96_0.prevRandomFlagShipTime
end

function var_0_0.SetPrevRandomFlagShipTime(arg_97_0, arg_97_1)
	if arg_97_0.prevRandomFlagShipTime == arg_97_1 then
		return
	end

	arg_97_0.prevRandomFlagShipTime = arg_97_1

	local var_97_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("RandomFlagShipTime" .. var_97_0, arg_97_1)
	PlayerPrefs.Save()
end

function var_0_0.GetFlagShipDisplayMode(arg_98_0)
	if not arg_98_0.flagShipDisplayMode then
		local var_98_0 = getProxy(PlayerProxy):getRawData().id

		arg_98_0.flagShipDisplayMode = PlayerPrefs.GetInt("flag-ship-display-mode" .. var_98_0, FlAG_SHIP_DISPLAY_ALL)
	end

	return arg_98_0.flagShipDisplayMode
end

function var_0_0.SetFlagShipDisplayMode(arg_99_0, arg_99_1)
	if arg_99_0.flagShipDisplayMode ~= arg_99_1 then
		arg_99_0.flagShipDisplayMode = arg_99_1

		local var_99_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("flag-ship-display-mode" .. var_99_0, arg_99_1)
		PlayerPrefs.Save()

		if arg_99_1 == FlAG_SHIP_DISPLAY_ONLY_EDUCATECHAR then
			arg_99_0:SetFlagCgShipDisplayMode(FlAG_SHIP_DISPLAY_NO_CG)
		end

		if arg_99_1 == FlAG_SHIP_DISPLAY_ALL and arg_99_0:GetFlagCgShipDisplayMode() == FlAG_SHIP_DISPLAY_ONLY_CG then
			arg_99_0:SetFlagCgShipDisplayMode(FlAG_SHIP_DISPLAY_ALL_CG)
		end
	end
end

function var_0_0.SetFlagCgShipDisplayMode(arg_100_0, arg_100_1)
	if arg_100_0.flagCgShipDisplayMode ~= arg_100_1 then
		arg_100_0.flagCgShipDisplayMode = arg_100_1

		local var_100_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("flag-cg-ship-display-mode" .. var_100_0, arg_100_1)
		PlayerPrefs.Save()

		if arg_100_1 == FlAG_SHIP_DISPLAY_ONLY_CG then
			arg_100_0:SetFlagShipDisplayMode(FlAG_SHIP_DISPLAY_NO_EDUCATECHAR)
		end

		if arg_100_1 == FlAG_SHIP_DISPLAY_ALL_CG and arg_100_0:GetFlagShipDisplayMode() == FlAG_SHIP_DISPLAY_ONLY_EDUCATECHAR then
			arg_100_0:SetFlagShipDisplayMode(FlAG_SHIP_DISPLAY_ALL)
		end
	end
end

function var_0_0.GetFlagCgShipDisplayMode(arg_101_0)
	if not arg_101_0.flagCgShipDisplayMode then
		local var_101_0 = getProxy(PlayerProxy):getRawData().id

		arg_101_0.flagCgShipDisplayMode = PlayerPrefs.GetInt("flag-cg-ship-display-mode" .. var_101_0, FlAG_SHIP_DISPLAY_ALL_CG)
	end

	return arg_101_0.flagCgShipDisplayMode
end

function var_0_0.RecordContinuousOperationAutoSubStatus(arg_102_0, arg_102_1)
	if arg_102_1 then
		return
	end

	local var_102_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("AutoBotCOFlag" .. var_102_0, 1)
	PlayerPrefs.Save()
end

function var_0_0.ResetContinuousOperationAutoSub(arg_103_0)
	local var_103_0 = getProxy(PlayerProxy):getRawData().id

	if PlayerPrefs.GetInt("AutoBotCOFlag" .. var_103_0, 0) == 0 then
		return
	end

	pg.m02:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = true,
		system = SYSTEM_ACT_BOSS
	})
	PlayerPrefs.SetInt("AutoBotCOFlag" .. var_103_0, 0)
	PlayerPrefs.Save()
end

function var_0_0.SetWorkbenchDailyTip(arg_104_0)
	local var_104_0 = getProxy(PlayerProxy):getRawData().id
	local var_104_1 = GetZeroTime()

	PlayerPrefs.SetInt("WorkbenchDailyTip" .. var_104_0, var_104_1)
	PlayerPrefs.Save()
end

function var_0_0.IsTipWorkbenchDaily(arg_105_0)
	local var_105_0 = getProxy(PlayerProxy):getRawData().id

	return pg.TimeMgr.GetInstance():GetServerTime() > PlayerPrefs.GetInt("WorkbenchDailyTip" .. var_105_0, 0)
end

function var_0_0.IsDisplayCommanderCatCustomName(arg_106_0)
	if not arg_106_0.customFlag then
		local var_106_0 = getProxy(PlayerProxy):getRawData().id

		arg_106_0.customFlag = PlayerPrefs.GetInt("DisplayCommanderCatCustomName" .. var_106_0, 0) == 0
	end

	return arg_106_0.customFlag
end

function var_0_0.SetDisplayCommanderCatCustomName(arg_107_0, arg_107_1)
	if arg_107_1 == arg_107_0.customFlag then
		return
	end

	arg_107_0.customFlag = arg_107_1

	local var_107_0 = arg_107_0.customFlag and 0 or 1
	local var_107_1 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("DisplayCommanderCatCustomName" .. var_107_1, var_107_0)
	PlayerPrefs.Save()
end

function var_0_0.GetCommanderQuicklyToolRarityConfig(arg_108_0)
	if not arg_108_0.quicklyToolRarityConfig then
		local var_108_0 = getProxy(PlayerProxy):getRawData().id
		local var_108_1 = PlayerPrefs.GetString("CommanderQuicklyToolRarityConfig" .. var_108_0, "1#1#1")
		local var_108_2 = string.split(var_108_1, "#")

		arg_108_0.quicklyToolRarityConfig = _.map(var_108_2, function(arg_109_0)
			return tonumber(arg_109_0) == 1
		end)
	end

	return arg_108_0.quicklyToolRarityConfig
end

function var_0_0.SaveCommanderQuicklyToolRarityConfig(arg_110_0, arg_110_1)
	local var_110_0 = false

	for iter_110_0, iter_110_1 in ipairs(arg_110_0.quicklyToolRarityConfig) do
		if arg_110_1[iter_110_0] ~= iter_110_1 then
			var_110_0 = true

			break
		end
	end

	if var_110_0 then
		arg_110_0.quicklyToolRarityConfig = arg_110_1

		local var_110_1 = _.map(arg_110_0.quicklyToolRarityConfig, function(arg_111_0)
			return arg_111_0 and "1" or "0"
		end)
		local var_110_2 = table.concat(var_110_1, "#")
		local var_110_3 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetString("CommanderQuicklyToolRarityConfig" .. var_110_3, var_110_2)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetCommanderLockFlagRarityConfig(arg_112_0)
	if not arg_112_0.lockFlagRarityConfig then
		local var_112_0 = getProxy(PlayerProxy):getRawData().id
		local var_112_1 = PlayerPrefs.GetString("CommanderLockFlagRarityConfig_" .. var_112_0, "1#0#0")
		local var_112_2 = string.split(var_112_1, "#")

		arg_112_0.lockFlagRarityConfig = _.map(var_112_2, function(arg_113_0)
			return tonumber(arg_113_0) == 1
		end)
	end

	return arg_112_0.lockFlagRarityConfig
end

function var_0_0.SaveCommanderLockFlagRarityConfig(arg_114_0, arg_114_1)
	local var_114_0 = false

	for iter_114_0, iter_114_1 in ipairs(arg_114_0.lockFlagRarityConfig) do
		if arg_114_1[iter_114_0] ~= iter_114_1 then
			var_114_0 = true

			break
		end
	end

	if var_114_0 then
		arg_114_0.lockFlagRarityConfig = arg_114_1

		local var_114_1 = _.map(arg_114_0.lockFlagRarityConfig, function(arg_115_0)
			return arg_115_0 and "1" or "0"
		end)
		local var_114_2 = table.concat(var_114_1, "#")
		local var_114_3 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetString("CommanderLockFlagRarityConfig_" .. var_114_3, var_114_2)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetCommanderLockFlagTalentConfig(arg_116_0)
	if not arg_116_0.lockFlagTalentConfig then
		local var_116_0 = getProxy(PlayerProxy):getRawData().id
		local var_116_1 = PlayerPrefs.GetString("CommanderLockFlagTalentConfig" .. var_116_0, "")
		local var_116_2 = {}

		if var_116_1 == "" then
			for iter_116_0, iter_116_1 in ipairs(CommanderCatUtil.GetAllTalentNames()) do
				var_116_2[iter_116_1.id] = true
			end
		else
			for iter_116_2, iter_116_3 in ipairs(string.split(var_116_1, "#")) do
				local var_116_3 = string.split(iter_116_3, "*")

				if #var_116_3 == 2 then
					var_116_2[tonumber(var_116_3[1])] = tonumber(var_116_3[2]) == 1
				end
			end
		end

		arg_116_0.lockFlagTalentConfig = var_116_2
	end

	return arg_116_0.lockFlagTalentConfig
end

function var_0_0.SaveCommanderLockFlagTalentConfig(arg_117_0, arg_117_1)
	arg_117_0.lockFlagTalentConfig = arg_117_1

	local var_117_0 = {}

	for iter_117_0, iter_117_1 in pairs(arg_117_1) do
		table.insert(var_117_0, iter_117_0 .. "*" .. (iter_117_1 and "1" or "0"))
	end

	local var_117_1 = table.concat(var_117_0, "#")
	local var_117_2 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetString("CommanderLockFlagTalentConfig" .. var_117_2, var_117_1)
	PlayerPrefs.Save()
end

function var_0_0.GetMainPaintingVariantFlag(arg_118_0, arg_118_1)
	if not arg_118_0.mainPaintingVariantFlag then
		arg_118_0.mainPaintingVariantFlag = {}
	end

	if not arg_118_0.mainPaintingVariantFlag[arg_118_1] then
		local var_118_0 = getProxy(PlayerProxy):getRawData().id
		local var_118_1 = PlayerPrefs.GetInt(arg_118_1 .. "_mainMeshImagePainting_ex_" .. var_118_0, 0)

		arg_118_0.mainPaintingVariantFlag[arg_118_1] = var_118_1
	end

	return arg_118_0.mainPaintingVariantFlag[arg_118_1]
end

function var_0_0.SwitchMainPaintingVariantFlag(arg_119_0, arg_119_1)
	local var_119_0 = 1 - arg_119_0:GetMainPaintingVariantFlag(arg_119_1)

	arg_119_0.mainPaintingVariantFlag[arg_119_1] = var_119_0

	local var_119_1 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt(arg_119_1 .. "_mainMeshImagePainting_ex_" .. var_119_1, var_119_0)
	PlayerPrefs.Save()
end

function var_0_0.IsTipDay(arg_120_0, arg_120_1, arg_120_2, arg_120_3)
	local var_120_0 = getProxy(PlayerProxy):getRawData().id

	return PlayerPrefs.GetInt(var_120_0 .. "educate_char_" .. arg_120_1 .. arg_120_2 .. arg_120_3, 0) == 1
end

function var_0_0.RecordTipDay(arg_121_0, arg_121_1, arg_121_2, arg_121_3)
	local var_121_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt(var_121_0 .. "educate_char_" .. arg_121_1 .. arg_121_2 .. arg_121_3, 1)
	PlayerPrefs.Save()
end

function var_0_0.UpdateEducateCharTip(arg_122_0, arg_122_1)
	local var_122_0 = getProxy(PlayerProxy):getRawData().id
	local var_122_1 = NewEducateHelper.GetAllUnlockSecretaryIds()
	local var_122_2 = {}

	for iter_122_0, iter_122_1 in ipairs(arg_122_1 or {}) do
		var_122_2[iter_122_1] = true
	end

	for iter_122_2, iter_122_3 in ipairs(var_122_1 or {}) do
		local var_122_3 = var_122_0 .. "educate_char_tip" .. iter_122_3

		if var_122_2[iter_122_3] ~= true then
			PlayerPrefs.SetInt(var_122_3, 1)
			PlayerPrefs.Save()
		end
	end

	arg_122_0:RefillEducateCharTipList()
end

function var_0_0.RefillEducateCharTipList(arg_123_0)
	local var_123_0 = getProxy(PlayerProxy):getRawData().id

	arg_123_0.educateCharTipList = {}

	if LOCK_EDUCATE_SYSTEM then
		return
	end

	local var_123_1 = NewEducateHelper.GetAllUnlockSecretaryIds()

	for iter_123_0, iter_123_1 in ipairs(var_123_1 or {}) do
		if PlayerPrefs.GetInt(var_123_0 .. "educate_char_tip" .. iter_123_1, 0) == 1 then
			table.insert(arg_123_0.educateCharTipList, iter_123_1)
		end
	end
end

function var_0_0.ShouldEducateCharTip(arg_124_0)
	if NewEducateHelper.GetEducateCharSlotMaxCnt() == 0 then
		return false
	end

	if not arg_124_0.educateCharTipList or #arg_124_0.educateCharTipList == 0 then
		arg_124_0:RefillEducateCharTipList()
	end

	return _.any(arg_124_0.educateCharTipList, function(arg_125_0)
		return NewEducateHelper.IsUnlockDefaultShip(arg_125_0)
	end)
end

function var_0_0._ShouldEducateCharTip(arg_126_0, arg_126_1)
	if not arg_126_0.educateCharTipList or #arg_126_0.educateCharTipList == 0 then
		arg_126_0:RefillEducateCharTipList()
	end

	if table.contains(arg_126_0.educateCharTipList, arg_126_1) and NewEducateHelper.IsUnlockDefaultShip(arg_126_1) then
		return true
	end

	return false
end

function var_0_0.ClearEducateCharTip(arg_127_0, arg_127_1)
	if not arg_127_0:_ShouldEducateCharTip(arg_127_1) then
		return false
	end

	table.removebyvalue(arg_127_0.educateCharTipList, arg_127_1)

	local var_127_0 = getProxy(PlayerProxy):getRawData().id .. "educate_char_tip" .. arg_127_1

	if PlayerPrefs.HasKey(var_127_0) then
		PlayerPrefs.DeleteKey(var_127_0)
		PlayerPrefs.Save()
	end

	pg.m02:sendNotification(GAME.CLEAR_EDUCATE_TIP, {
		id = arg_127_1
	})

	return true
end

function var_0_0.GetMainSceneThemeStyle(arg_128_0)
	if SettingsConst.GetConfigSettingsActivate(SettingsConst.UseNewMainUI) then
		return NewMainScene.THEME_MELLOW
	else
		return NewMainScene.THEME_CLASSIC
	end
end

function var_0_0.IsMellowStyle(arg_129_0)
	local var_129_0 = arg_129_0:GetMainSceneThemeStyle()

	return NewMainScene.THEME_MELLOW == var_129_0
end

function var_0_0.GetMainSceneScreenSleepTime(arg_130_0)
	if pg.NewGuideMgr.GetInstance():IsBusy() then
		return SleepTimeout.SystemSetting
	end

	if SettingsConst.GetConfigSettingsActivate(SettingsConst.NeverSleepInMainUI) then
		return SleepTimeout.NeverSleep
	else
		return SleepTimeout.SystemSetting
	end
end

local var_0_1 = "ISLAND_REST_EVENT"

function var_0_0.ShouldTipIslandRestEvet(arg_131_0)
	local var_131_0 = getProxy(PlayerProxy):getRawData().id

	return PlayerPrefs.GetInt(var_0_1 .. var_131_0, 0) < pg.TimeMgr.GetInstance():GetServerTime()
end

function var_0_0.RecordIslandRestEvet(arg_132_0)
	local var_132_0 = GetZeroTime()
	local var_132_1 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt(var_0_1 .. var_132_1, var_132_0)
	PlayerPrefs.Save()
end

local var_0_2 = "NPC_FLAG_SHIP_EVENT"

function var_0_0.SetNpcFlagShipRecord(arg_133_0, arg_133_1)
	local var_133_0 = _.select(arg_133_1, function(arg_134_0)
		local var_134_0 = getProxy(BayProxy):RawGetShipById(arg_134_0)

		return var_134_0 and var_134_0:isActivityNpc()
	end)
	local var_133_1 = _.map(var_133_0, function(arg_135_0)
		local var_135_0 = getProxy(BayProxy):RawGetShipById(arg_135_0)

		return arg_135_0 .. "@" .. var_135_0.configId
	end)
	local var_133_2 = ""

	if #var_133_1 > 0 then
		var_133_2 = table.concat(var_133_1, "#")
	end

	local var_133_3 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetString(var_0_2 .. var_133_3, var_133_2)
	PlayerPrefs.SetInt("_" .. var_0_2 .. var_133_3, #arg_133_1)
	PlayerPrefs.Save()
end

function var_0_0.GetNpcFlagShipRecord(arg_136_0)
	local var_136_0 = getProxy(PlayerProxy):getRawData().id
	local var_136_1 = PlayerPrefs.GetString(var_0_2 .. var_136_0, "")
	local var_136_2 = PlayerPrefs.GetInt("_" .. var_0_2 .. var_136_0, 0)
	local var_136_3 = string.split(var_136_1, "#")
	local var_136_4 = {}

	for iter_136_0, iter_136_1 in ipairs(var_136_3) do
		if iter_136_1 and iter_136_1 ~= "" then
			local var_136_5 = string.split(iter_136_1, "@")

			if #var_136_5 == 2 and tonumber(var_136_5[1]) and tonumber(var_136_5[2]) then
				table.insert(var_136_4, {
					tonumber(var_136_5[1]),
					tonumber(var_136_5[2])
				})
			end
		end
	end

	return var_136_4, var_136_2
end

function var_0_0.Reset(arg_137_0)
	arg_137_0:resetEquipSceneIndex()
	arg_137_0:resetActivityLayerIndex()

	arg_137_0.isStopBuildSpeedupReamind = false

	arg_137_0:RestoreFrameRate()

	arg_137_0.randomFlagShipList = nil
	arg_137_0.prevRandomFlagShipTime = nil
	arg_137_0.randomFlagShipMap = nil
	arg_137_0.educateCharTipList = {}
end

function var_0_0.IsExchangeCodeActive()
	return getGameset("exchangecode_ios_on")[1] == 1
end

return var_0_0
