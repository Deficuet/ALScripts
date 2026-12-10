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
		return getProxy(PlayerProxy):getRawData():ExistEducateChar() and getProxy(SettingsProxy):GetFlagShipDisplayMode() ~= FlAG_SHIP_DISPLAY_ONLY_SHIP
	end

	local var_24_1 = PlayerPrefs.GetInt("currentSecretaryIndex", 1)
	local var_24_2 = PlayerVitaeShipsPage.GetAllUnlockSlotCnt()
	local var_24_3 = var_24_1 + 1

	if var_24_2 < var_24_3 or var_24_3 == PlayerVitaeShipsPage.EDUCATE_CHAR_SLOT_ID and not var_24_0() then
		var_24_3 = 1
	end

	arg_24_0:setCurrentSecretaryIndex(var_24_3)
	pg.m02:sendNotification(GAME.ROTATE_PAINTING_INDEX)
end

function var_0_0.setCurrentSecretaryIndex(arg_26_0, arg_26_1)
	PlayerPrefs.SetInt("currentSecretaryIndex", arg_26_1)
	PlayerPrefs.Save()
end

function var_0_0.SetFlagShip(arg_27_0, arg_27_1)
	if arg_27_0:GetSetFlagShip() ~= arg_27_1 then
		SettingsConst.SetOtherSettingsActivate("setFlagShip", arg_27_1)
	end
end

function var_0_0.GetSetFlagShip(arg_28_0)
	return SettingsConst.GetOtherSettingsActivate("setFlagShip")
end

function var_0_0.SetFlagShipForSkinAtlas(arg_29_0, arg_29_1)
	if arg_29_0:GetSetFlagShipForSkinAtlas() ~= arg_29_1 then
		SettingsConst.SetOtherSettingsActivate("setFlagShipforskinatlas", arg_29_1)
	end
end

function var_0_0.GetSetFlagShipForSkinAtlas(arg_30_0)
	return SettingsConst.GetOtherSettingsActivate("setFlagShipforskinatlas")
end

function var_0_0.SetFlagRandom(arg_31_0, arg_31_1)
	if arg_31_0:GetFlagRandom() ~= arg_31_1 then
		SettingsConst.SetOtherSettingsActivate("setFlagRandom", arg_31_1)
	end
end

function var_0_0.GetFlagRandom(arg_32_0)
	return SettingsConst.GetOtherSettingsActivate("setFlagRandom")
end

function var_0_0.CheckNeedUserAgreement(arg_33_0)
	if PLATFORM_CODE == PLATFORM_KR then
		return false
	elseif PLATFORM_CODE == PLATFORM_CH then
		return false
	elseif PLATFORM_CODE == PLATFORM_JP then
		return false
	else
		return arg_33_0:GetUserAgreementFlag() > PlayerPrefs.GetInt("userAgreement", 0)
	end
end

function var_0_0.GetUserAgreementFlag(arg_34_0)
	local var_34_0 = USER_AGREEMENT_FLAG_DEFAULT

	if PLATFORM_CODE == PLATFORM_CHT then
		var_34_0 = USER_AGREEMENT_FLAG_TW
	end

	return var_34_0
end

function var_0_0.SetUserAgreement(arg_35_0)
	if arg_35_0:CheckNeedUserAgreement() then
		local var_35_0 = arg_35_0:GetUserAgreementFlag()

		PlayerPrefs.SetInt("userAgreement", var_35_0)
		PlayerPrefs.Save()
	end
end

function var_0_0.setEquipSceneIndex(arg_36_0, arg_36_1)
	arg_36_0._equipSceneIndex = arg_36_1
end

function var_0_0.getEquipSceneIndex(arg_37_0)
	return arg_37_0._equipSceneIndex
end

function var_0_0.resetEquipSceneIndex(arg_38_0)
	arg_38_0._equipSceneIndex = StoreHouseConst.WARP_TO_MATERIAL
end

function var_0_0.setActivityLayerIndex(arg_39_0, arg_39_1)
	arg_39_0._activityLayerIndex = arg_39_1
end

function var_0_0.getActivityLayerIndex(arg_40_0)
	return arg_40_0._activityLayerIndex
end

function var_0_0.resetActivityLayerIndex(arg_41_0)
	arg_41_0._activityLayerIndex = 1
end

function var_0_0.setBackyardRemind(arg_42_0)
	local var_42_0 = tostring(GetZeroTime())

	if PlayerPrefs.GetString("backyardRemind", "") ~= var_42_0 then
		PlayerPrefs.SetString("backyardRemind", var_42_0)
		PlayerPrefs.Save()
	end
end

function var_0_0.getBackyardRemind(arg_43_0)
	local var_43_0 = PlayerPrefs.GetString("backyardRemind", "")

	if noEmptyStr(var_43_0) then
		return tonumber(var_43_0)
	else
		return 0
	end
end

function var_0_0.getMaxLevelHelp(arg_44_0)
	return SettingsConst.GetOtherSettingsActivate("maxLevelHelp")
end

function var_0_0.setMaxLevelHelp(arg_45_0, arg_45_1)
	if arg_45_0:getMaxLevelHelp() ~= arg_45_1 then
		SettingsConst.SetOtherSettingsActivate("maxLevelHelp", arg_45_1)
	end
end

function var_0_0.setStopBuildSpeedupRemind(arg_46_0)
	arg_46_0.isStopBuildSpeedupReamind = true
end

function var_0_0.getStopBuildSpeedupRemind(arg_47_0)
	return arg_47_0.isStopBuildSpeedupReamind
end

function var_0_0.checkReadHelp(arg_48_0, arg_48_1)
	if not getProxy(PlayerProxy):getData() then
		return true
	end

	if arg_48_1 == "help_backyard" then
		return true
	elseif pg.SeriesGuideMgr.GetInstance():isEnd() then
		local var_48_0 = PlayerPrefs.GetInt(arg_48_1, 0)

		return PlayerPrefs.GetInt(arg_48_1, 0) > 0
	end

	return true
end

function var_0_0.recordReadHelp(arg_49_0, arg_49_1)
	PlayerPrefs.SetInt(arg_49_1, 1)
	PlayerPrefs.Save()
end

function var_0_0.clearAllReadHelp(arg_50_0)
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

function var_0_0.setAutoBattleTip(arg_51_0)
	local var_51_0 = GetZeroTime()

	PlayerPrefs.SetInt("AutoBattleTip", var_51_0)
	PlayerPrefs.Save()
end

function var_0_0.IsShowStickInCombat(arg_52_0)
	return PlayerPrefs.GetInt("combat_ui_always_show_stick", 0) > 0
end

function var_0_0.SetShowStickInCombat(arg_53_0, arg_53_1)
	PlayerPrefs.SetInt("combat_ui_always_show_stick", arg_53_1 and 1 or 0)
	PlayerPrefs.Save()
end

function var_0_0.isTipAutoBattle(arg_54_0)
	return pg.TimeMgr.GetInstance():GetServerTime() > PlayerPrefs.GetInt("AutoBattleTip", 0)
end

function var_0_0.setActBossExchangeTicketTip(arg_55_0, arg_55_1)
	if arg_55_0.nextTipActBossExchangeTicket == arg_55_1 then
		return
	end

	arg_55_0.nextTipActBossExchangeTicket = arg_55_1

	local var_55_0 = GetZeroTime()

	if var_55_0 > arg_55_0._nextTipActBossTime then
		arg_55_0._nextTipActBossTime = var_55_0

		PlayerPrefs.SetInt("ActBossTipLastTime", var_55_0)
	end

	PlayerPrefs.SetInt("ActBossTip", arg_55_1)
	PlayerPrefs.Save()
end

function var_0_0.isTipActBossExchangeTicket(arg_56_0)
	if pg.TimeMgr.GetInstance():GetServerTime() > arg_56_0._nextTipActBossTime then
		return nil
	end

	return arg_56_0.nextTipActBossExchangeTicket
end

function var_0_0.SetScreenRatio(arg_57_0, arg_57_1)
	if arg_57_0._screenRatio ~= arg_57_1 then
		arg_57_0._screenRatio = arg_57_1

		PlayerPrefs.SetFloat("SetScreenRatio", arg_57_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetScreenRatio(arg_58_0)
	return arg_58_0._screenRatio
end

function var_0_0.CheckLargeScreen(arg_59_0)
	return Screen.width / Screen.height > 2
end

function var_0_0.IsShowBeatMonseterNianCurtain(arg_60_0)
	local var_60_0 = getProxy(PlayerProxy):getRawData()

	return pg.TimeMgr.GetInstance():GetServerTime() > tonumber(PlayerPrefs.GetString("HitMonsterNianLayer2020" .. var_60_0.id, "0"))
end

function var_0_0.SetBeatMonseterNianFlag(arg_61_0)
	local var_61_0 = getProxy(PlayerProxy):getRawData()

	PlayerPrefs.SetString("HitMonsterNianLayer2020" .. var_61_0.id, GetZeroTime())
	PlayerPrefs.Save()
end

function var_0_0.ShouldShowEventActHelp(arg_62_0)
	if not arg_62_0.actEventFlag then
		local var_62_0 = getProxy(PlayerProxy):getRawData().id

		arg_62_0.actEventFlag = PlayerPrefs.GetInt("event_act_help1" .. var_62_0, 0) > 0
	end

	return not arg_62_0.actEventFlag
end

function var_0_0.MarkEventActHelpFlag(arg_63_0)
	if not arg_63_0.actEventFlag then
		arg_63_0.actEventFlag = true

		local var_63_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("event_act_help1" .. var_63_0, 1)
		PlayerPrefs.Save()
	end
end

function var_0_0.SetStorySpeed(arg_64_0, arg_64_1)
	arg_64_0.storySpeed = arg_64_1

	local var_64_0

	if getProxy(PlayerProxy) then
		var_64_0 = getProxy(PlayerProxy):getRawData().id
	else
		var_64_0 = 1
	end

	PlayerPrefs.SetInt("story_speed_flag" .. var_64_0, arg_64_1)
	PlayerPrefs.Save()
end

function var_0_0.GetStorySpeed(arg_65_0)
	if not arg_65_0.storySpeed then
		local var_65_0

		if getProxy(PlayerProxy) then
			var_65_0 = getProxy(PlayerProxy):getRawData().id
		else
			var_65_0 = 1
		end

		arg_65_0.storySpeed = PlayerPrefs.GetInt("story_speed_flag" .. var_65_0, 0)
	end

	return arg_65_0.storySpeed
end

function var_0_0.GetStoryAutoPlayFlag(arg_66_0)
	return PlayerPrefs.GetInt("story_autoplay_flag", 0)
end

function var_0_0.SetStoryAutoPlayFlag(arg_67_0, arg_67_1)
	if arg_67_0:GetStoryAutoPlayFlag() ~= arg_67_1 then
		PlayerPrefs.SetInt("story_autoplay_flag", arg_67_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetPaintingDownloadPrefs(arg_68_0)
	return PlayerPrefs.GetInt("Painting_Download_Prefs", 0)
end

function var_0_0.SetPaintingDownloadPrefs(arg_69_0, arg_69_1)
	PlayerPrefs.SetInt("Painting_Download_Prefs", arg_69_1)
end

function var_0_0.ShouldShipMainSceneWord(arg_70_0)
	return SettingsConst.GetOtherSettingsActivate("main_scene_word_toggle")
end

function var_0_0.SaveMainSceneWordFlag(arg_71_0, arg_71_1)
	if arg_71_0:ShouldShipMainSceneWord() ~= arg_71_1 then
		SettingsConst.SetOtherSettingsActivate("main_scene_word_toggle", arg_71_1)
	end
end

function var_0_0.RecordFrameRate(arg_72_0)
	if not arg_72_0.originalFrameRate then
		arg_72_0.originalFrameRate = Application.targetFrameRate
	end
end

function var_0_0.RestoreFrameRate(arg_73_0)
	if arg_73_0.originalFrameRate then
		Application.targetFrameRate = arg_73_0.originalFrameRate
		arg_73_0.originalFrameRate = nil
	end
end

function var_0_0.ResetTimeLimitSkinShopTip(arg_74_0)
	arg_74_0.isTipLimitSkinShop = PlayerPrefs.GetInt("tipLimitSkinShopTime_", 0) <= pg.TimeMgr.GetInstance():GetServerTime()

	if arg_74_0.isTipLimitSkinShop then
		arg_74_0.nextTipLimitSkinShopTime = GetZeroTime()
	end
end

function var_0_0.ShouldTipTimeLimitSkinShop(arg_75_0)
	return arg_75_0.isTipLimitSkinShop
end

function var_0_0.SetNextTipTimeLimitSkinShop(arg_76_0)
	if arg_76_0.isTipLimitSkinShop and arg_76_0.nextTipLimitSkinShopTime then
		PlayerPrefs.SetInt("tipLimitSkinShopTime_", arg_76_0.nextTipLimitSkinShopTime)
		PlayerPrefs.Save()

		arg_76_0.nextTipLimitSkinShopTime = nil
		arg_76_0.isTipLimitSkinShop = false
	end
end

function var_0_0.WorldBossProgressTipFlag(arg_77_0, arg_77_1)
	if arg_77_0.WorldBossProgressTipValue ~= arg_77_1 then
		arg_77_0.WorldBossProgressTipValue = arg_77_1

		PlayerPrefs.SetString("_WorldBossProgressTipFlag_", arg_77_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetWorldBossProgressTipFlag(arg_78_0)
	if not arg_78_0.WorldBossProgressTipValue then
		local var_78_0 = pg.gameset.joint_boss_ticket.description
		local var_78_1 = var_78_0[1] + var_78_0[2]
		local var_78_2 = var_78_0[1] .. "&" .. var_78_1
		local var_78_3 = PlayerPrefs.GetString("_WorldBossProgressTipFlag_", var_78_2)

		arg_78_0.WorldBossProgressTipValue = var_78_3

		return var_78_3
	else
		return arg_78_0.WorldBossProgressTipValue
	end
end

function var_0_0.GetWorldBossProgressTipTable(arg_79_0)
	local var_79_0 = arg_79_0:GetWorldBossProgressTipFlag()

	if not var_79_0 or var_79_0 == "" then
		return {}
	end

	return string.split(var_79_0, "&")
end

function var_0_0.GetChatFlag(arg_80_0)
	if not arg_80_0.chatFlag then
		local var_80_0 = {
			ChatConst.ChannelWorld,
			ChatConst.ChannelPublic,
			ChatConst.ChannelFriend
		}

		if getProxy(GuildProxy):getRawData() then
			table.insert(var_80_0, ChatConst.ChannelGuild)
		end

		arg_80_0.chatFlag = PlayerPrefs.GetInt("chat__setting", IndexConst.Flags2Bits(var_80_0))
	end

	return arg_80_0.chatFlag
end

function var_0_0.SetChatFlag(arg_81_0, arg_81_1)
	if arg_81_0.chatFlag ~= arg_81_1 then
		arg_81_0.chatFlag = arg_81_1

		PlayerPrefs.SetInt("chat__setting", arg_81_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.IsShowActivityMapSPTip()
	local var_82_0 = getProxy(PlayerProxy):getRawData()

	return pg.TimeMgr.GetInstance():GetServerTime() > PlayerPrefs.GetInt("ActivityMapSPTip" .. var_82_0.id, 0)
end

function var_0_0.SetActivityMapSPTip()
	local var_83_0 = getProxy(PlayerProxy):getRawData()

	PlayerPrefs.SetInt("ActivityMapSPTip" .. var_83_0.id, GetZeroTime())
	PlayerPrefs.Save()
end

function var_0_0.IsTipNewTheme(arg_84_0)
	local var_84_0 = pg.backyard_theme_template
	local var_84_1 = var_84_0.all[#var_84_0.all]
	local var_84_2 = var_84_0[var_84_1].ids[1]
	local var_84_3 = pg.furniture_shop_template[var_84_2]
	local var_84_4 = getProxy(PlayerProxy):getRawData().id
	local var_84_5 = PlayerPrefs.GetInt(var_84_4 .. "IsTipNewTheme" .. var_84_1, 0) == 0

	if var_84_3 and var_84_3.new == 1 and pg.TimeMgr.GetInstance():inTime(var_84_3.time) and var_84_5 then
		arg_84_0.lastThemeId = var_84_1
	else
		arg_84_0.lastThemeId = nil
	end

	return arg_84_0.lastThemeId ~= nil
end

function var_0_0.UpdateNewThemeValue(arg_85_0)
	if arg_85_0.lastThemeId then
		local var_85_0 = arg_85_0.lastThemeId
		local var_85_1 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt(var_85_1 .. "IsTipNewTheme" .. var_85_0, 1)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetNewGemFurnitureLocalCache(arg_86_0)
	if not arg_86_0.cacheGemFuruitures then
		arg_86_0.cacheGemFuruitures = {}

		local var_86_0 = getProxy(PlayerProxy):getRawData().id
		local var_86_1 = PlayerPrefs.GetString(var_86_0 .. "IsTipNewGenFurniture")

		if var_86_1 ~= "" then
			local var_86_2 = string.split(var_86_1, "#")

			for iter_86_0, iter_86_1 in ipairs(var_86_2) do
				arg_86_0.cacheGemFuruitures[tonumber(iter_86_1)] = true
			end
		end
	end

	return arg_86_0.cacheGemFuruitures
end

function var_0_0.IsTipNewGemFurniture(arg_87_0)
	local var_87_0 = arg_87_0:GetNewGemFurnitureLocalCache()
	local var_87_1 = getProxy(DormProxy):GetTag7Furnitures()

	if _.any(var_87_1, function(arg_88_0)
		return pg.furniture_shop_template[arg_88_0].new == 1 and not var_87_0[arg_88_0]
	end) then
		arg_87_0.newGemFurniture = var_87_1
	else
		arg_87_0.newGemFurniture = nil
	end

	return arg_87_0.newGemFurniture ~= nil
end

function var_0_0.UpdateNewGemFurnitureValue(arg_89_0)
	if arg_89_0.newGemFurniture then
		for iter_89_0, iter_89_1 in pairs(arg_89_0.newGemFurniture) do
			arg_89_0.cacheGemFuruitures[iter_89_1] = true
		end

		local var_89_0 = table.concat(arg_89_0.newGemFurniture, "#")
		local var_89_1 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetString(var_89_1 .. "IsTipNewGenFurniture", var_89_0)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetRandomFlagShipList(arg_90_0)
	if arg_90_0.randomFlagShipList then
		return arg_90_0.randomFlagShipList
	end

	local var_90_0 = getProxy(PlayerProxy):getRawData().id
	local var_90_1 = PlayerPrefs.GetString("RandomFlagShipList" .. var_90_0, "")

	if var_90_1 == "" then
		arg_90_0.randomFlagShipList = {}
	else
		arg_90_0.randomFlagShipList = string.split(var_90_1, "#")
	end

	return arg_90_0.randomFlagShipList
end

function var_0_0.IsRandomFlagShip(arg_91_0, arg_91_1)
	if not arg_91_0.randomFlagShipMap then
		arg_91_0.randomFlagShipMap = {}

		for iter_91_0, iter_91_1 in ipairs(arg_91_0:GetRandomFlagShipList()) do
			arg_91_0.randomFlagShipMap[iter_91_1] = true
		end
	end

	return arg_91_0.randomFlagShipMap[arg_91_1] == true
end

function var_0_0.IsOpenRandomFlagShip(arg_92_0)
	local var_92_0 = arg_92_0:GetRandomFlagShipList()
	local var_92_1 = getProxy(BayProxy)

	return #var_92_0 > 0 and _.any(var_92_0, function(arg_93_0)
		local var_93_0, var_93_1 = ShipPhantom.UnpackMark(arg_93_0)

		return var_92_1:RawGetShipById(var_93_0) ~= nil
	end)
end

function var_0_0.UpdateRandomFlagShipList(arg_94_0, arg_94_1)
	arg_94_0.randomFlagShipMap = nil
	arg_94_0.randomFlagShipList = arg_94_1

	for iter_94_0, iter_94_1 in ipairs(arg_94_1) do
		local var_94_0 = getProxy(BayProxy):GetShipPhantom(iter_94_1)

		if var_94_0 and var_94_0.phantomId > 0 then
			pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildPhantom(var_94_0:getSkinId()))
		end
	end

	local var_94_1 = table.concat(arg_94_1, "#")
	local var_94_2 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetString("RandomFlagShipList" .. var_94_2, var_94_1)
	PlayerPrefs.Save()
end

function var_0_0.GetPrevRandomFlagShipTime(arg_95_0)
	if arg_95_0.prevRandomFlagShipTime then
		return arg_95_0.prevRandomFlagShipTime
	end

	local var_95_0 = getProxy(PlayerProxy):getRawData().id

	arg_95_0.prevRandomFlagShipTime = PlayerPrefs.GetInt("RandomFlagShipTime" .. var_95_0, 0)

	return arg_95_0.prevRandomFlagShipTime
end

function var_0_0.SetPrevRandomFlagShipTime(arg_96_0, arg_96_1)
	if arg_96_0.prevRandomFlagShipTime == arg_96_1 then
		return
	end

	arg_96_0.prevRandomFlagShipTime = arg_96_1

	local var_96_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("RandomFlagShipTime" .. var_96_0, arg_96_1)
	PlayerPrefs.Save()
end

function var_0_0.GetFlagShipDisplayMode(arg_97_0)
	if not arg_97_0.flagShipDisplayMode then
		local var_97_0 = getProxy(PlayerProxy):getRawData().id

		arg_97_0.flagShipDisplayMode = PlayerPrefs.GetInt("flag-ship-display-mode" .. var_97_0, FlAG_SHIP_DISPLAY_ALL)
	end

	return arg_97_0.flagShipDisplayMode
end

function var_0_0.SetFlagShipDisplayMode(arg_98_0, arg_98_1)
	if arg_98_0.flagShipDisplayMode ~= arg_98_1 then
		arg_98_0.flagShipDisplayMode = arg_98_1

		local var_98_0 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetInt("flag-ship-display-mode" .. var_98_0, arg_98_1)
		PlayerPrefs.Save()
	end
end

function var_0_0.RecordContinuousOperationAutoSubStatus(arg_99_0, arg_99_1)
	if arg_99_1 then
		return
	end

	local var_99_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("AutoBotCOFlag" .. var_99_0, 1)
	PlayerPrefs.Save()
end

function var_0_0.ResetContinuousOperationAutoSub(arg_100_0)
	local var_100_0 = getProxy(PlayerProxy):getRawData().id

	if PlayerPrefs.GetInt("AutoBotCOFlag" .. var_100_0, 0) == 0 then
		return
	end

	pg.m02:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = true,
		system = SYSTEM_ACT_BOSS
	})
	PlayerPrefs.SetInt("AutoBotCOFlag" .. var_100_0, 0)
	PlayerPrefs.Save()
end

function var_0_0.SetWorkbenchDailyTip(arg_101_0)
	local var_101_0 = getProxy(PlayerProxy):getRawData().id
	local var_101_1 = GetZeroTime()

	PlayerPrefs.SetInt("WorkbenchDailyTip" .. var_101_0, var_101_1)
	PlayerPrefs.Save()
end

function var_0_0.IsTipWorkbenchDaily(arg_102_0)
	local var_102_0 = getProxy(PlayerProxy):getRawData().id

	return pg.TimeMgr.GetInstance():GetServerTime() > PlayerPrefs.GetInt("WorkbenchDailyTip" .. var_102_0, 0)
end

function var_0_0.IsDisplayCommanderCatCustomName(arg_103_0)
	if not arg_103_0.customFlag then
		local var_103_0 = getProxy(PlayerProxy):getRawData().id

		arg_103_0.customFlag = PlayerPrefs.GetInt("DisplayCommanderCatCustomName" .. var_103_0, 0) == 0
	end

	return arg_103_0.customFlag
end

function var_0_0.SetDisplayCommanderCatCustomName(arg_104_0, arg_104_1)
	if arg_104_1 == arg_104_0.customFlag then
		return
	end

	arg_104_0.customFlag = arg_104_1

	local var_104_0 = arg_104_0.customFlag and 0 or 1
	local var_104_1 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt("DisplayCommanderCatCustomName" .. var_104_1, var_104_0)
	PlayerPrefs.Save()
end

function var_0_0.GetCommanderQuicklyToolRarityConfig(arg_105_0)
	if not arg_105_0.quicklyToolRarityConfig then
		local var_105_0 = getProxy(PlayerProxy):getRawData().id
		local var_105_1 = PlayerPrefs.GetString("CommanderQuicklyToolRarityConfig" .. var_105_0, "1#1#1")
		local var_105_2 = string.split(var_105_1, "#")

		arg_105_0.quicklyToolRarityConfig = _.map(var_105_2, function(arg_106_0)
			return tonumber(arg_106_0) == 1
		end)
	end

	return arg_105_0.quicklyToolRarityConfig
end

function var_0_0.SaveCommanderQuicklyToolRarityConfig(arg_107_0, arg_107_1)
	local var_107_0 = false

	for iter_107_0, iter_107_1 in ipairs(arg_107_0.quicklyToolRarityConfig) do
		if arg_107_1[iter_107_0] ~= iter_107_1 then
			var_107_0 = true

			break
		end
	end

	if var_107_0 then
		arg_107_0.quicklyToolRarityConfig = arg_107_1

		local var_107_1 = _.map(arg_107_0.quicklyToolRarityConfig, function(arg_108_0)
			return arg_108_0 and "1" or "0"
		end)
		local var_107_2 = table.concat(var_107_1, "#")
		local var_107_3 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetString("CommanderQuicklyToolRarityConfig" .. var_107_3, var_107_2)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetCommanderLockFlagRarityConfig(arg_109_0)
	if not arg_109_0.lockFlagRarityConfig then
		local var_109_0 = getProxy(PlayerProxy):getRawData().id
		local var_109_1 = PlayerPrefs.GetString("CommanderLockFlagRarityConfig_" .. var_109_0, "1#0#0")
		local var_109_2 = string.split(var_109_1, "#")

		arg_109_0.lockFlagRarityConfig = _.map(var_109_2, function(arg_110_0)
			return tonumber(arg_110_0) == 1
		end)
	end

	return arg_109_0.lockFlagRarityConfig
end

function var_0_0.SaveCommanderLockFlagRarityConfig(arg_111_0, arg_111_1)
	local var_111_0 = false

	for iter_111_0, iter_111_1 in ipairs(arg_111_0.lockFlagRarityConfig) do
		if arg_111_1[iter_111_0] ~= iter_111_1 then
			var_111_0 = true

			break
		end
	end

	if var_111_0 then
		arg_111_0.lockFlagRarityConfig = arg_111_1

		local var_111_1 = _.map(arg_111_0.lockFlagRarityConfig, function(arg_112_0)
			return arg_112_0 and "1" or "0"
		end)
		local var_111_2 = table.concat(var_111_1, "#")
		local var_111_3 = getProxy(PlayerProxy):getRawData().id

		PlayerPrefs.SetString("CommanderLockFlagRarityConfig_" .. var_111_3, var_111_2)
		PlayerPrefs.Save()
	end
end

function var_0_0.GetCommanderLockFlagTalentConfig(arg_113_0)
	if not arg_113_0.lockFlagTalentConfig then
		local var_113_0 = getProxy(PlayerProxy):getRawData().id
		local var_113_1 = PlayerPrefs.GetString("CommanderLockFlagTalentConfig" .. var_113_0, "")
		local var_113_2 = {}

		if var_113_1 == "" then
			for iter_113_0, iter_113_1 in ipairs(CommanderCatUtil.GetAllTalentNames()) do
				var_113_2[iter_113_1.id] = true
			end
		else
			for iter_113_2, iter_113_3 in ipairs(string.split(var_113_1, "#")) do
				local var_113_3 = string.split(iter_113_3, "*")

				if #var_113_3 == 2 then
					var_113_2[tonumber(var_113_3[1])] = tonumber(var_113_3[2]) == 1
				end
			end
		end

		arg_113_0.lockFlagTalentConfig = var_113_2
	end

	return arg_113_0.lockFlagTalentConfig
end

function var_0_0.SaveCommanderLockFlagTalentConfig(arg_114_0, arg_114_1)
	arg_114_0.lockFlagTalentConfig = arg_114_1

	local var_114_0 = {}

	for iter_114_0, iter_114_1 in pairs(arg_114_1) do
		table.insert(var_114_0, iter_114_0 .. "*" .. (iter_114_1 and "1" or "0"))
	end

	local var_114_1 = table.concat(var_114_0, "#")
	local var_114_2 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetString("CommanderLockFlagTalentConfig" .. var_114_2, var_114_1)
	PlayerPrefs.Save()
end

function var_0_0.GetMainPaintingVariantFlag(arg_115_0, arg_115_1)
	if not arg_115_0.mainPaintingVariantFlag then
		arg_115_0.mainPaintingVariantFlag = {}
	end

	if not arg_115_0.mainPaintingVariantFlag[arg_115_1] then
		local var_115_0 = getProxy(PlayerProxy):getRawData().id
		local var_115_1 = PlayerPrefs.GetInt(arg_115_1 .. "_mainMeshImagePainting_ex_" .. var_115_0, 0)

		arg_115_0.mainPaintingVariantFlag[arg_115_1] = var_115_1
	end

	return arg_115_0.mainPaintingVariantFlag[arg_115_1]
end

function var_0_0.SwitchMainPaintingVariantFlag(arg_116_0, arg_116_1)
	local var_116_0 = 1 - arg_116_0:GetMainPaintingVariantFlag(arg_116_1)

	arg_116_0.mainPaintingVariantFlag[arg_116_1] = var_116_0

	local var_116_1 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt(arg_116_1 .. "_mainMeshImagePainting_ex_" .. var_116_1, var_116_0)
	PlayerPrefs.Save()
end

function var_0_0.IsTipDay(arg_117_0, arg_117_1, arg_117_2, arg_117_3)
	local var_117_0 = getProxy(PlayerProxy):getRawData().id

	return PlayerPrefs.GetInt(var_117_0 .. "educate_char_" .. arg_117_1 .. arg_117_2 .. arg_117_3, 0) == 1
end

function var_0_0.RecordTipDay(arg_118_0, arg_118_1, arg_118_2, arg_118_3)
	local var_118_0 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt(var_118_0 .. "educate_char_" .. arg_118_1 .. arg_118_2 .. arg_118_3, 1)
	PlayerPrefs.Save()
end

function var_0_0.UpdateEducateCharTip(arg_119_0, arg_119_1)
	local var_119_0 = getProxy(PlayerProxy):getRawData().id
	local var_119_1 = NewEducateHelper.GetAllUnlockSecretaryIds()
	local var_119_2 = {}

	for iter_119_0, iter_119_1 in ipairs(arg_119_1 or {}) do
		var_119_2[iter_119_1] = true
	end

	for iter_119_2, iter_119_3 in ipairs(var_119_1 or {}) do
		local var_119_3 = var_119_0 .. "educate_char_tip" .. iter_119_3

		if var_119_2[iter_119_3] ~= true then
			PlayerPrefs.SetInt(var_119_3, 1)
			PlayerPrefs.Save()
		end
	end

	arg_119_0:RefillEducateCharTipList()
end

function var_0_0.RefillEducateCharTipList(arg_120_0)
	local var_120_0 = getProxy(PlayerProxy):getRawData().id

	arg_120_0.educateCharTipList = {}

	if LOCK_EDUCATE_SYSTEM then
		return
	end

	local var_120_1 = NewEducateHelper.GetAllUnlockSecretaryIds()

	for iter_120_0, iter_120_1 in ipairs(var_120_1 or {}) do
		if PlayerPrefs.GetInt(var_120_0 .. "educate_char_tip" .. iter_120_1, 0) == 1 then
			table.insert(arg_120_0.educateCharTipList, iter_120_1)
		end
	end
end

function var_0_0.ShouldEducateCharTip(arg_121_0)
	if NewEducateHelper.GetEducateCharSlotMaxCnt() == 0 then
		return false
	end

	if not arg_121_0.educateCharTipList or #arg_121_0.educateCharTipList == 0 then
		arg_121_0:RefillEducateCharTipList()
	end

	return _.any(arg_121_0.educateCharTipList, function(arg_122_0)
		return NewEducateHelper.IsUnlockDefaultShip(arg_122_0)
	end)
end

function var_0_0._ShouldEducateCharTip(arg_123_0, arg_123_1)
	if not arg_123_0.educateCharTipList or #arg_123_0.educateCharTipList == 0 then
		arg_123_0:RefillEducateCharTipList()
	end

	if table.contains(arg_123_0.educateCharTipList, arg_123_1) and NewEducateHelper.IsUnlockDefaultShip(arg_123_1) then
		return true
	end

	return false
end

function var_0_0.ClearEducateCharTip(arg_124_0, arg_124_1)
	if not arg_124_0:_ShouldEducateCharTip(arg_124_1) then
		return false
	end

	table.removebyvalue(arg_124_0.educateCharTipList, arg_124_1)

	local var_124_0 = getProxy(PlayerProxy):getRawData().id .. "educate_char_tip" .. arg_124_1

	if PlayerPrefs.HasKey(var_124_0) then
		PlayerPrefs.DeleteKey(var_124_0)
		PlayerPrefs.Save()
	end

	pg.m02:sendNotification(GAME.CLEAR_EDUCATE_TIP, {
		id = arg_124_1
	})

	return true
end

function var_0_0.GetMainSceneThemeStyle(arg_125_0)
	if SettingsConst.GetConfigSettingsActivate(SettingsConst.UseNewMainUI) then
		return NewMainScene.THEME_MELLOW
	else
		return NewMainScene.THEME_CLASSIC
	end
end

function var_0_0.IsMellowStyle(arg_126_0)
	local var_126_0 = arg_126_0:GetMainSceneThemeStyle()

	return NewMainScene.THEME_MELLOW == var_126_0
end

function var_0_0.GetMainSceneScreenSleepTime(arg_127_0)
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

function var_0_0.ShouldTipIslandRestEvet(arg_128_0)
	local var_128_0 = getProxy(PlayerProxy):getRawData().id

	return PlayerPrefs.GetInt(var_0_1 .. var_128_0, 0) < pg.TimeMgr.GetInstance():GetServerTime()
end

function var_0_0.RecordIslandRestEvet(arg_129_0)
	local var_129_0 = GetZeroTime()
	local var_129_1 = getProxy(PlayerProxy):getRawData().id

	PlayerPrefs.SetInt(var_0_1 .. var_129_1, var_129_0)
	PlayerPrefs.Save()
end

function var_0_0.Reset(arg_130_0)
	arg_130_0:resetEquipSceneIndex()
	arg_130_0:resetActivityLayerIndex()

	arg_130_0.isStopBuildSpeedupReamind = false

	arg_130_0:RestoreFrameRate()

	arg_130_0.randomFlagShipList = nil
	arg_130_0.prevRandomFlagShipTime = nil
	arg_130_0.randomFlagShipMap = nil
	arg_130_0.educateCharTipList = {}
end

function var_0_0.IsExchangeCodeActive()
	return getGameset("exchangecode_ios_on")[1] == 1
end

return var_0_0
