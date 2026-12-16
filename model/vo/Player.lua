local var_0_0 = class("Player", import(".PlayerAttire"))
local var_0_1 = pg.player_resource
local var_0_2 = var_0_1.get_id_list_by_name
local var_0_3
local var_0_4

var_0_0.MAX_SHIP_BAG = 4000
var_0_0.MAX_EQUIP_BAG = 2000
var_0_0.MAX_COMMANDER_BAG = 400
var_0_0.ASSISTS_TYPE_SHAM = 0
var_0_0.ASSISTS_TYPE_GUILD = 1
var_0_0.CHANGE_NAME_KEY = 1

function id2res(arg_1_0)
	return var_0_1[arg_1_0].name
end

function res2id(arg_2_0)
	return var_0_1.get_id_list_by_name[arg_2_0][1]
end

function id2ItemId(arg_3_0)
	return var_0_1[arg_3_0].itemid
end

function itemId2Id(arg_4_0)
	assert(false)
end

function var_0_0.isMetaShipNeedToTrans(arg_5_0)
	local var_5_0 = MetaCharacterConst.GetMetaShipGroupIDByConfigID(arg_5_0)
	local var_5_1 = getProxy(BayProxy):getMetaShipByGroupId(var_5_0)
	local var_5_2 = getProxy(MetaCharacterProxy):getMetaIDMark(arg_5_0)
	local var_5_3 = var_5_2 and var_5_2 > 0

	return (var_5_1 or var_5_3) and true or false
end

function var_0_0.metaShip2Res(arg_6_0)
	local var_6_0 = MetaCharacterConst.GetMetaShipGroupIDByConfigID(arg_6_0)
	local var_6_1 = getProxy(BayProxy):getMetaShipByGroupId(var_6_0)
	local var_6_2
	local var_6_3

	if not var_6_1 then
		var_6_3 = false
	else
		local var_6_4 = var_6_1:getMetaCharacter():getSpecialMaterialInfoToMaxStar()
		local var_6_5 = var_6_4.itemID

		var_6_3 = var_6_4.count <= getProxy(BagProxy):getItemCountById(var_6_5)
	end

	local var_6_6

	if var_6_3 then
		var_6_6 = pg.ship_transform[var_6_0].common_item
	else
		var_6_6 = pg.ship_transform[var_6_0].exclusive_item
	end

	local var_6_7 = {}

	for iter_6_0, iter_6_1 in ipairs(var_6_6) do
		local var_6_8 = {
			type = iter_6_1[1],
			id = iter_6_1[2],
			count = iter_6_1[3]
		}

		table.insert(var_6_7, var_6_8)
	end

	return var_6_7
end

function var_0_0.getSkinTicket(arg_7_0)
	local var_7_0 = pg.gameset.skin_ticket.key_value

	return var_7_0 == 0 and 0 or arg_7_0:getResource(var_7_0)
end

function var_0_0.Ctor(arg_8_0, arg_8_1)
	var_0_0.super.Ctor(arg_8_0, arg_8_1)

	local var_8_0 = arg_8_0.character

	arg_8_0.educateCharacter = arg_8_1.child_display or 0
	arg_8_0.id = arg_8_1.id
	arg_8_0.name = arg_8_1.name
	arg_8_0.level = arg_8_1.level or arg_8_1.lv
	arg_8_0.configId = arg_8_0.level
	arg_8_0.exp = arg_8_1.exp or 0
	arg_8_0.attackCount = arg_8_1.attack_count or 0
	arg_8_0.winCount = arg_8_1.win_count or 0
	arg_8_0.manifesto = arg_8_1.adv or arg_8_1.manifesto
	arg_8_0.shipBagMax = arg_8_1.ship_bag_max
	arg_8_0.equipBagMax = arg_8_1.equip_bag_max
	arg_8_0.buff_list = arg_8_1.buffList or {}
	arg_8_0.rank = arg_8_1.rank or arg_8_1.title or 0
	arg_8_0.pvp_attack_count = arg_8_1.pvp_attack_count or 0
	arg_8_0.pvp_win_count = arg_8_1.pvp_win_count or 0
	arg_8_0.collect_attack_count = arg_8_1.collect_attack_count or 0
	arg_8_0.guideIndex = arg_8_1.guide_index
	arg_8_0.newGuideIndex = arg_8_1.new_guide_index
	arg_8_0.buyOilCount = arg_8_1.buy_oil_count
	arg_8_0.chatRoomId = arg_8_1.chat_room_id or 1
	arg_8_0.score = arg_8_1.score or 0
	arg_8_0.guildWaitTime = arg_8_1.guild_wait_time or 0
	arg_8_0.commanderBagMax = arg_8_1.commander_bag_max
	arg_8_0.displayTrophyList = arg_8_1.medal_id or {}
	arg_8_0.banBackyardUploadTime = arg_8_1.theme_upload_not_allowed_time or 0
	arg_8_0.identityFlag = arg_8_1.gm_flag
	arg_8_0.mailStoreLevel = arg_8_1.mail_storeroom_lv

	local var_8_1 = getProxy(AppreciateProxy)

	if arg_8_1.appreciation then
		for iter_8_0, iter_8_1 in ipairs(arg_8_1.appreciation.gallerys or {}) do
			var_8_1:addPicIDToUnlockList(iter_8_1)
		end

		for iter_8_2, iter_8_3 in ipairs(arg_8_1.appreciation.musics or {}) do
			var_8_1:addMusicIDToUnlockList(iter_8_3)
		end

		for iter_8_4, iter_8_5 in ipairs(arg_8_1.appreciation.favor_gallerys or {}) do
			var_8_1:addPicIDToLikeList(iter_8_5)
		end

		for iter_8_6, iter_8_7 in ipairs(arg_8_1.appreciation.favor_musics or {}) do
			var_8_1:addMusicIDToLikeList(iter_8_7)
		end

		var_8_1:setMainPlayMusicAlbum(arg_8_1.appreciation.music_no)
		var_8_1:setMusicPlayerLoopType(arg_8_1.appreciation.music_mode)

		local var_8_2 = getProxy(AppreciateProxy)
		local var_8_3 = var_8_2:getResultForVer()

		if var_8_3 then
			pg.ConnectionMgr.GetInstance():Send(15300, {
				type = 0,
				ver_str = var_8_3
			})
			var_8_2:clearVer()
		end
	end

	if arg_8_1.cartoon_read_mark then
		var_8_1:initMangaReadIDList(arg_8_1.cartoon_read_mark)
	end

	if arg_8_1.cartoon_collect_mark then
		var_8_1:initMangaLikeIDList(arg_8_1.cartoon_collect_mark)
	end

	arg_8_0.cdList = {}

	for iter_8_8, iter_8_9 in ipairs(arg_8_1.cd_list or {}) do
		arg_8_0.cdList[iter_8_9.key] = iter_8_9.timestamp
	end

	arg_8_0.commonFlagList = {}

	for iter_8_10, iter_8_11 in ipairs(arg_8_1.flag_list or {}) do
		arg_8_0.commonFlagList[iter_8_11] = true
	end

	arg_8_0.registerTime = arg_8_1.register_time
	arg_8_0.vipCards = {}

	for iter_8_12, iter_8_13 in ipairs(arg_8_1.card_list or {}) do
		local var_8_4 = VipCard.New(iter_8_13)

		arg_8_0.vipCards[var_8_4.id] = var_8_4
	end

	arg_8_0.cgCharacter = 0

	if arg_8_1.illus and arg_8_1.illus[1] and arg_8_1.illus[1].id then
		arg_8_0.cgCharacter = arg_8_1.illus[1].id
	end

	arg_8_0.cgList = {}

	if arg_8_1.illus and arg_8_1.illus[1] and arg_8_1.illus[1].illus_list then
		for iter_8_14, iter_8_15 in ipairs(arg_8_1.illus[1].illus_list) do
			table.insert(arg_8_0.cgList, iter_8_15)
		end
	end

	arg_8_0:updateResources(arg_8_1.resource_list)

	arg_8_0.maxRank = arg_8_1.max_rank or 0
	arg_8_0.shipCount = arg_8_1.ship_count or 0
	arg_8_0.chargeExp = arg_8_1.acc_pay_lv or 0
	arg_8_0.mingshiflag = 0
	arg_8_0.mingshiCount = 0
	arg_8_0.chatMsgBanTime = arg_8_1.chat_msg_ban_time or 0
	arg_8_0.randomShipMode = arg_8_1.random_ship_mode or 0
	arg_8_0.buildShipNotification = {}

	for iter_8_16, iter_8_17 in ipairs(arg_8_1.taking_ship_list or {}) do
		table.insert(arg_8_0.buildShipNotification, {
			uid = iter_8_17.uid,
			new = iter_8_17.isnew == 1
		})
	end

	arg_8_0.proposeShipId = arg_8_1.marry_ship
	arg_8_0.unlockCryptolaliaList = {}

	for iter_8_18, iter_8_19 in ipairs(arg_8_1.soundstory or {}) do
		table.insert(arg_8_0.unlockCryptolaliaList, iter_8_19)
	end

	arg_8_0.displayInfo = arg_8_1.display or {}
	arg_8_0.attireInfo = {}
	arg_8_0.attireInfo[AttireConst.TYPE_ICON_FRAME] = arg_8_0.iconFrame
	arg_8_0.attireInfo[AttireConst.TYPE_CHAT_FRAME] = arg_8_0.chatFrame
	arg_8_0.activityMedalGroupList = {}

	arg_8_0:updateMedalList(arg_8_1.activity_medals or {})
end

function var_0_0.updateAttireFrame(arg_9_0, arg_9_1, arg_9_2)
	arg_9_0.attireInfo[arg_9_1] = arg_9_2

	if arg_9_1 == AttireConst.TYPE_COMBAT_UI_STYLE then
		COMBAT_SKIN_KEY = pg.item_data_battleui[arg_9_2].key
	end
end

function var_0_0.getAttireByType(arg_10_0, arg_10_1)
	return arg_10_0.attireInfo[arg_10_1]
end

function var_0_0.getRandomSecretary(arg_11_0)
	return arg_11_0.characters[math.random(#arg_11_0.characters)]
end

function var_0_0.canModifyName(arg_12_0)
	local var_12_0 = pg.TimeMgr.GetInstance():GetServerTime()
	local var_12_1 = pg.gameset.player_name_change_lv_limit.key_value

	if var_12_1 > arg_12_0.level then
		return false, i18n("player_name_change_time_lv_tip", var_12_1)
	end

	local var_12_2 = arg_12_0:getModifyNameTimestamp()

	if var_12_0 < var_12_2 then
		local var_12_3, var_12_4, var_12_5, var_12_6 = pg.TimeMgr.GetInstance():parseTimeFrom(var_12_2 - var_12_0)
		local var_12_7

		if var_12_3 == 0 then
			if var_12_4 == 0 then
				var_12_7 = math.max(var_12_5, 1) .. i18n("word_minute")
			else
				var_12_7 = var_12_4 .. i18n("word_hour")
			end
		else
			var_12_7 = var_12_3 .. i18n("word_date")
		end

		return false, i18n("player_name_change_time_limit_tip", var_12_7)
	end

	return true
end

function var_0_0.getModifyNameComsume(arg_13_0)
	return pg.gameset.player_name_change_cost.description
end

function var_0_0.getModifyNameTimestamp(arg_14_0)
	return arg_14_0.cdList[var_0_0.CHANGE_NAME_KEY] or 0
end

function var_0_0.updateModifyNameColdTime(arg_15_0, arg_15_1)
	arg_15_0.cdList[var_0_0.CHANGE_NAME_KEY] = arg_15_1
end

function var_0_0.getMaxGold(arg_16_0)
	return pg.gameset.max_gold.key_value
end

function var_0_0.getMaxOil(arg_17_0)
	return pg.gameset.max_oil.key_value
end

function var_0_0.getLevelMaxGold(arg_18_0)
	local var_18_0 = arg_18_0:getConfig("max_gold")
	local var_18_1 = getProxy(GuildProxy):GetAdditionGuild()

	return var_18_1 and var_18_0 + var_18_1:getMaxGoldAddition() or var_18_0
end

function var_0_0.getLevelMaxOil(arg_19_0)
	local var_19_0 = arg_19_0:getConfig("max_oil")
	local var_19_1 = getProxy(GuildProxy):GetAdditionGuild()

	return var_19_1 and var_19_0 + var_19_1:getMaxOilAddition() or var_19_0
end

function var_0_0.getResource(arg_20_0, arg_20_1)
	return arg_20_0[id2res(arg_20_1)] or 0
end

function var_0_0.updateResources(arg_21_0, arg_21_1)
	for iter_21_0, iter_21_1 in pairs(var_0_2) do
		assert(#iter_21_1 == 1, "Multiple ID have the same name : " .. iter_21_0)

		local var_21_0 = iter_21_1[1]

		if iter_21_0 == "gem" then
			arg_21_0.chargeGem = 0
		elseif iter_21_0 == "freeGem" then
			arg_21_0.awardGem = 0
		else
			arg_21_0[iter_21_0] = 0
		end
	end

	for iter_21_2, iter_21_3 in ipairs(arg_21_1 or {}) do
		local var_21_1 = id2res(iter_21_3.type)

		assert(var_21_1, "resource type erro>>>>>" .. iter_21_3.type)

		if var_21_1 == "gem" then
			arg_21_0.chargeGem = iter_21_3.num
		elseif var_21_1 == "freeGem" then
			arg_21_0.awardGem = iter_21_3.num
		else
			arg_21_0[var_21_1] = iter_21_3.num
		end
	end
end

function var_0_0.getPainting(arg_22_0)
	local var_22_0 = pg.ship_skin_template[arg_22_0.skinId]

	if tobool(arg_22_0.character) and ShipSkin.GetChangeSkinData(arg_22_0.skinId) then
		local var_22_1 = ShipSkin.GetChangeSkinGroupId(arg_22_0.skinId)
		local var_22_2 = ShipSkin.GetStoreChangeSkinId(var_22_1, arg_22_0:GetFlagShipPhantomMark())

		if var_22_2 then
			var_22_0 = pg.ship_skin_template[var_22_2]
		end
	end

	return var_22_0 and var_22_0.painting or "unknown"
end

function var_0_0.inGuildCDTime(arg_23_0)
	return arg_23_0.guildWaitTime > 0 and arg_23_0.guildWaitTime > pg.TimeMgr.GetInstance():GetServerTime()
end

function var_0_0.setGuildWaitTime(arg_24_0, arg_24_1)
	arg_24_0.guildWaitTime = arg_24_1
end

function var_0_0.getChargeLevel(arg_25_0)
	local var_25_0 = pg.pay_level_award
	local var_25_1 = var_25_0.all[1]
	local var_25_2 = var_25_0.all[#var_25_0.all]

	for iter_25_0, iter_25_1 in ipairs(var_25_0.all) do
		if arg_25_0.chargeExp >= var_25_0[iter_25_1].exp then
			var_25_1 = math.min(iter_25_1 + 1, var_25_2)
		end
	end

	return var_25_1
end

function var_0_0.getCardById(arg_26_0, arg_26_1)
	return Clone(arg_26_0.vipCards[arg_26_1])
end

function var_0_0.addVipCard(arg_27_0, arg_27_1)
	arg_27_0.vipCards[arg_27_1.id] = arg_27_1
end

function var_0_0.addShipBagCount(arg_28_0, arg_28_1)
	arg_28_0.shipBagMax = arg_28_0.shipBagMax + arg_28_1
end

function var_0_0.addEquipmentBagCount(arg_29_0, arg_29_1)
	arg_29_0.equipBagMax = arg_29_0.equipBagMax + arg_29_1
end

function var_0_0.bindConfigTable(arg_30_0)
	return pg.user_level
end

function var_0_0.updateScoreAndRank(arg_31_0, arg_31_1, arg_31_2)
	arg_31_0.score = arg_31_1
	arg_31_0.rank = arg_31_2
end

function var_0_0.increasePvpCount(arg_32_0)
	arg_32_0.pvp_attack_count = arg_32_0.pvp_attack_count + 1
end

function var_0_0.increasePvpWinCount(arg_33_0)
	arg_33_0.pvp_win_count = arg_33_0.pvp_win_count + 1
end

function var_0_0.isEnough(arg_34_0, arg_34_1)
	for iter_34_0, iter_34_1 in pairs(arg_34_1) do
		if arg_34_0[iter_34_0] == nil or iter_34_1 > arg_34_0[iter_34_0] then
			return false, iter_34_0
		end
	end

	return true
end

function var_0_0.increaseBuyOilCount(arg_35_0)
	arg_35_0.buyOilCount = arg_35_0.buyOilCount + 1
end

function var_0_0.changeChatRoom(arg_36_0, arg_36_1)
	arg_36_0.chatRoomId = arg_36_1
end

function var_0_0.increaseAttackCount(arg_37_0)
	arg_37_0.attackCount = arg_37_0.attackCount + 1
end

function var_0_0.increaseAttackWinCount(arg_38_0)
	arg_38_0.winCount = arg_38_0.winCount + 1
end

function var_0_0.increaseShipCount(arg_39_0, arg_39_1)
	arg_39_0.shipCount = arg_39_0.shipCount + (arg_39_1 and arg_39_1 or 1)
end

function var_0_0.isFull(arg_40_0)
	for iter_40_0, iter_40_1 in pairs(var_0_2) do
		local var_40_0 = pg.user_level["max_" .. iter_40_0]

		if var_40_0 and var_40_0 > arg_40_0[iter_40_0] then
			return false
		end
	end

	return true
end

function var_0_0.getMaxEquipmentBag(arg_41_0)
	local var_41_0 = arg_41_0.equipBagMax
	local var_41_1 = 0
	local var_41_2 = getProxy(GuildProxy):GetAdditionGuild()

	if var_41_2 then
		var_41_1 = var_41_2:getEquipmentBagAddition()
	end

	return var_41_1 + var_41_0
end

function var_0_0.getMaxShipBag(arg_42_0)
	local var_42_0 = arg_42_0.shipBagMax
	local var_42_1 = 0
	local var_42_2 = getProxy(GuildProxy):GetAdditionGuild()

	if var_42_2 then
		var_42_1 = var_42_2:getShipBagAddition()
	end

	return var_42_1 + var_42_0
end

function var_0_0.getMaxEquipmentBagExcludeGuild(arg_43_0)
	return arg_43_0.equipBagMax
end

function var_0_0.getMaxShipBagExcludeGuild(arg_44_0)
	return arg_44_0.shipBagMax
end

function var_0_0.__index(arg_45_0, arg_45_1)
	if arg_45_1 == "gem" then
		return arg_45_0:getChargeGem()
	elseif arg_45_1 == "freeGem" then
		return arg_45_0:getTotalGem()
	elseif arg_45_1 == "equipBagMax" then
		return arg_45_0:getMaxEquipmentBag()
	elseif arg_45_1 == "shipBagMax" then
		return arg_45_0:getMaxShipBag()
	end

	local var_45_0 = rawget(arg_45_0, arg_45_1) or var_0_0[arg_45_1]

	var_45_0 = var_45_0 or var_0_0.super[arg_45_1]

	return var_45_0
end

function var_0_0.__newindex(arg_46_0, arg_46_1, arg_46_2)
	assert(arg_46_1 ~= "gem" and arg_46_1 ~= "freeGem", "Do not set gem directly.")
	rawset(arg_46_0, arg_46_1, arg_46_2)
end

function var_0_0.getFreeGem(arg_47_0)
	return arg_47_0.awardGem
end

function var_0_0.getChargeGem(arg_48_0)
	return arg_48_0.chargeGem
end

function var_0_0.getTotalGem(arg_49_0)
	return arg_49_0:getFreeGem() + arg_49_0:getChargeGem()
end

function var_0_0.getResById(arg_50_0, arg_50_1)
	if arg_50_1 == 4 then
		return arg_50_0:getTotalGem()
	else
		return arg_50_0[id2res(arg_50_1)]
	end
end

function var_0_0.consume(arg_51_0, arg_51_1)
	local var_51_0 = (arg_51_1.freeGem or 0) + (arg_51_1.gem or 0)

	arg_51_1.freeGem = nil
	arg_51_1.gem = nil

	if var_51_0 > 0 then
		local var_51_1 = arg_51_0:getFreeGem()
		local var_51_2 = math.min(var_51_0, var_51_1)

		arg_51_0.awardGem = var_51_1 - var_51_2
		arg_51_0.chargeGem = arg_51_0.chargeGem - (var_51_0 - var_51_2)
	end

	for iter_51_0, iter_51_1 in pairs(arg_51_1) do
		arg_51_0[iter_51_0] = arg_51_0[iter_51_0] - iter_51_1
	end
end

function var_0_0.addResources(arg_52_0, arg_52_1)
	for iter_52_0, iter_52_1 in pairs(arg_52_1) do
		if iter_52_0 == "gold" then
			local var_52_0 = arg_52_0:getMaxGold()

			arg_52_0[iter_52_0] = math.min(arg_52_0[iter_52_0] + iter_52_1, var_52_0)
		elseif iter_52_0 == "oil" then
			local var_52_1 = arg_52_0:getMaxOil()

			arg_52_0[iter_52_0] = math.min(arg_52_0[iter_52_0] + iter_52_1, var_52_1)
		elseif iter_52_0 == "gem" then
			arg_52_0.chargeGem = arg_52_0:getChargeGem() + iter_52_1
		elseif iter_52_0 == "freeGem" then
			arg_52_0.awardGem = arg_52_0:getFreeGem() + iter_52_1
		elseif iter_52_0 == id2res(WorldConst.ResourceID) then
			local var_52_2 = pg.gameset.world_resource_max.key_value

			arg_52_0[iter_52_0] = math.min(arg_52_0[iter_52_0] + iter_52_1, var_52_2)
		elseif iter_52_0 == "gameticket" then
			local var_52_3 = pg.gameset.game_room_remax.key_value

			arg_52_0[iter_52_0] = math.min(arg_52_0[iter_52_0] + iter_52_1, var_52_3)
		else
			arg_52_0[iter_52_0] = arg_52_0[iter_52_0] + iter_52_1
		end
	end
end

function var_0_0.resetBuyOilCount(arg_53_0)
	arg_53_0.buyOilCount = 0
end

function var_0_0.addExp(arg_54_0, arg_54_1)
	assert(arg_54_1 >= 0, "exp should greater than zero")

	arg_54_0.exp = arg_54_0.exp + arg_54_1

	while arg_54_0:canLevelUp() do
		arg_54_0.exp = arg_54_0.exp - arg_54_0:getLevelExpConfig().exp_interval
		arg_54_0.level = arg_54_0.level + 1

		pg.TrackerMgr.GetInstance():Tracking(TRACKING_USER_LEVELUP, arg_54_0.level)

		if arg_54_0.level == 30 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_USER_LEVEL_THIRTY)
		elseif arg_54_0.level == 40 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_USER_LEVEL_FORTY)
		end

		if arg_54_0.level == 10 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_EXP_LV_10)
		elseif arg_54_0.level == 20 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_EXP_LV_20)
		elseif arg_54_0.level == 30 then
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_EXP_LV_30)
		end
	end
end

function var_0_0.addExpToLevel(arg_55_0, arg_55_1)
	local var_55_0 = getConfigFromLevel1(pg.user_level, arg_55_1)
	local var_55_1 = arg_55_0:getLevelExpConfig()

	if var_55_1.exp_start + arg_55_0.exp >= var_55_0.exp_start then
		print("EXP Overflow, Return")

		return
	end

	arg_55_0:addExp(var_55_0.exp_start - var_55_1.exp_start - arg_55_0.exp)
end

function var_0_0.GetBuffs(arg_56_0)
	return arg_56_0.buff_list
end

function var_0_0.getLevelExpConfig(arg_57_0)
	return getConfigFromLevel1(pg.user_level, arg_57_0.level)
end

function var_0_0.getMaxLevel(arg_58_0)
	return pg.user_level.all[#pg.user_level.all]
end

function var_0_0.getTotalExp(arg_59_0)
	return arg_59_0:getLevelExpConfig().exp_start + arg_59_0.exp
end

function var_0_0.canLevelUp(arg_60_0)
	local var_60_0 = getConfigFromLevel1(pg.user_level, arg_60_0.level + 1)
	local var_60_1 = arg_60_0:getLevelExpConfig()

	return var_60_0 and var_60_1 ~= var_60_0 and var_60_1.exp_interval <= arg_60_0.exp
end

function var_0_0.isSelf(arg_61_0)
	return getProxy(PlayerProxy):isSelf(arg_61_0.id)
end

function var_0_0.isFriend(arg_62_0)
	return getProxy(FriendProxy):isFriend(arg_62_0.id)
end

function var_0_0.OilMax(arg_63_0, arg_63_1)
	arg_63_1 = arg_63_1 or 0

	return pg.gameset.max_oil.key_value < arg_63_0.oil + arg_63_1
end

function var_0_0.GoldMax(arg_64_0, arg_64_1)
	arg_64_1 = arg_64_1 or 0

	return pg.gameset.max_gold.key_value < arg_64_0.gold + arg_64_1
end

function var_0_0.ResLack(arg_65_0, arg_65_1, arg_65_2)
	local var_65_0 = pg.gameset["max_" .. arg_65_1].key_value

	if var_65_0 < arg_65_0[arg_65_1] then
		return 0
	else
		return math.min(arg_65_2, var_65_0 - arg_65_0[arg_65_1])
	end
end

function var_0_0.OverStore(arg_66_0, arg_66_1, arg_66_2)
	arg_66_2 = arg_66_2 or 0

	local var_66_0 = id2res(arg_66_1)
	local var_66_1 = pg.mail_storeroom[arg_66_0.mailStoreLevel]
	local var_66_2 = switch(arg_66_1, {
		[PlayerConst.ResStoreGold] = function()
			return var_66_1.gold_store
		end,
		[PlayerConst.ResStoreOil] = function()
			return var_66_1.oil_store
		end
	})

	return arg_66_0[var_66_0] + arg_66_2 - var_66_2
end

function var_0_0.UpdateCommonFlag(arg_69_0, arg_69_1, arg_69_2)
	if arg_69_2 then
		arg_69_0.commonFlagList[arg_69_1] = true
	else
		arg_69_0.commonFlagList[arg_69_1] = nil
	end
end

function var_0_0.GetCommonFlag(arg_70_0, arg_70_1)
	return arg_70_0.commonFlagList[arg_70_1]
end

function var_0_0.updateCommanderBagMax(arg_71_0, arg_71_1)
	arg_71_0.commanderBagMax = arg_71_0.commanderBagMax + arg_71_1
end

function var_0_0.GetDaysFromRegister(arg_72_0)
	local var_72_0 = pg.TimeMgr.GetInstance():GetServerTime()

	return pg.TimeMgr.GetInstance():DiffDay(arg_72_0.registerTime, var_72_0)
end

function var_0_0.CanUploadBackYardThemeTemplate(arg_73_0)
	return pg.TimeMgr.GetInstance():GetServerTime() >= arg_73_0.banBackyardUploadTime
end

function var_0_0.GetBanUploadBackYardThemeTemplateTime(arg_74_0)
	return pg.TimeMgr.GetInstance():STimeDescC(arg_74_0.banBackyardUploadTime or 0)
end

function var_0_0.CheckIdentityFlag(arg_75_0)
	return arg_75_0.identityFlag == 1
end

function var_0_0.GetRegisterTime(arg_76_0)
	return arg_76_0.registerTime
end

function var_0_0.GetFlagShipPhantomMark(arg_77_0)
	return ShipPhantom.PackMark(arg_77_0.character, arg_77_0.phantomId)
end

function var_0_0.GetShipPhantomMarks(arg_78_0)
	local var_78_0 = {}

	for iter_78_0, iter_78_1 in ipairs(arg_78_0.characters) do
		table.insert(var_78_0, ShipPhantom.PackMark(iter_78_1, arg_78_0.phantoms[iter_78_0]))
	end

	return var_78_0
end

function var_0_0.GetFlagShip(arg_79_0)
	local var_79_0 = getProxy(SettingsProxy)
	local var_79_1 = var_79_0:getCurrentSecretaryIndex()
	local var_79_2

	if var_79_0:IsOpenRandomFlagShip() then
		var_79_2 = arg_79_0:GetRandomFlagShip(var_79_1)
	else
		var_79_2 = arg_79_0:GetNativeFlagShip(var_79_1)
	end

	return var_79_2
end

function var_0_0.CollectionFlagShipList(arg_80_0, arg_80_1, arg_80_2)
	local var_80_0 = {}
	local var_80_1 = {}

	arg_80_0:updateCharSettings()
	arg_80_0:collectChar(var_80_1, arg_80_0:GetShipPhantomMarks(), var_80_0)
	arg_80_0:collectEduChar(var_80_1, arg_80_0:GetShipPhantomMarks(), var_80_0)
	arg_80_0:collectCgChar(var_80_1, arg_80_0:GetShipPhantomMarks(), var_80_0)

	return var_80_0, var_80_1
end

function var_0_0.GetNativeFlagShip(arg_81_0, arg_81_1)
	local var_81_0, var_81_1 = arg_81_0:CollectionFlagShipList(arg_81_0:GetShipPhantomMarks())

	return arg_81_0:fillterRawShip(var_81_0, var_81_1, arg_81_1)
end

function var_0_0.updateCharSettings(arg_82_0)
	local var_82_0 = getProxy(SettingsProxy):GetFlagShipDisplayMode()
	local var_82_1 = getProxy(PlayerProxy):getRawData():ExistEducateChar()

	if var_82_0 == FlAG_SHIP_DISPLAY_ONLY_EDUCATECHAR and not var_82_1 then
		local var_82_2 = FlAG_SHIP_DISPLAY_ALL

		getProxy(SettingsProxy):SetFlagShipDisplayMode(var_82_2)
	end

	local var_82_3 = getProxy(SettingsProxy):GetFlagCgShipDisplayMode()
	local var_82_4 = getProxy(PlayerProxy):getRawData():ExistCgChar()

	if var_82_3 == FlAG_SHIP_DISPLAY_ONLY_CG and not var_82_4 then
		local var_82_5 = FlAG_SHIP_DISPLAY_ALL_CG

		getProxy(SettingsProxy):SetFlagCgShipDisplayMode(var_82_5)
	end
end

function var_0_0.collectChar(arg_83_0, arg_83_1, arg_83_2, arg_83_3)
	local var_83_0 = getProxy(SettingsProxy):GetFlagShipDisplayMode()
	local var_83_1 = getProxy(SettingsProxy):GetFlagCgShipDisplayMode()

	if var_83_0 ~= FlAG_SHIP_DISPLAY_ONLY_EDUCATECHAR and var_83_1 ~= FlAG_SHIP_DISPLAY_ONLY_CG then
		local var_83_2 = getProxy(BayProxy)

		for iter_83_0, iter_83_1 in ipairs(arg_83_2) do
			arg_83_3[iter_83_0] = false

			local var_83_3 = var_83_2:GetShipPhantom(iter_83_1)

			if var_83_3 then
				arg_83_3[iter_83_0] = var_83_3
			end

			table.insert(arg_83_1, iter_83_0)
		end
	end
end

function var_0_0.collectEduChar(arg_84_0, arg_84_1, arg_84_2, arg_84_3)
	local var_84_0 = getProxy(SettingsProxy):GetFlagShipDisplayMode()

	if getProxy(PlayerProxy):getRawData():ExistEducateChar() and var_84_0 ~= FlAG_SHIP_DISPLAY_NO_EDUCATECHAR then
		table.insert(arg_84_1, PlayerVitaeShipsPage.EDUCATE_CHAR_SLOT_ID)

		local var_84_1 = getProxy(PlayerProxy):getRawData():GetEducateCharacter()
		local var_84_2 = VirtualEducateCharShip.New(var_84_1)

		arg_84_3[PlayerVitaeShipsPage.EDUCATE_CHAR_SLOT_ID] = var_84_2
	end
end

function var_0_0.collectCgChar(arg_85_0, arg_85_1, arg_85_2, arg_85_3)
	local var_85_0 = getProxy(PlayerProxy):getRawData():ExistCgChar()
	local var_85_1 = getProxy(SettingsProxy):GetFlagCgShipDisplayMode()

	if var_85_0 and var_85_1 ~= FlAG_SHIP_DISPLAY_NO_CG then
		table.insert(arg_85_1, PlayerVitaeShipsPage.CG_CHAR_SLOT_ID)

		local var_85_2 = getProxy(PlayerProxy):getRawData():GetCgCharacter()
		local var_85_3 = VirtualCgCharShip.New(var_85_2)

		arg_85_3[PlayerVitaeShipsPage.CG_CHAR_SLOT_ID] = var_85_3
	end
end

function var_0_0.fillterRawShip(arg_86_0, arg_86_1, arg_86_2, arg_86_3)
	local var_86_0 = getProxy(SettingsProxy)

	if getProxy(PlayerProxy):getFlag("random_skin") then
		local var_86_1 = math.random(#arg_86_2)

		arg_86_3 = arg_86_2[var_86_1]

		var_86_0:setCurrentSecretaryIndex(var_86_1)
		getProxy(PlayerProxy):setFlag("random_skin", false)
	end

	local var_86_2 = arg_86_1[arg_86_3]

	if not var_86_2 then
		local var_86_3 = PlayerVitaeShipsPage.GetSlotIndexList()
		local var_86_4 = table.indexof(var_86_3, arg_86_3)

		if var_86_4 and var_86_4 > 0 then
			for iter_86_0 = var_86_4 + 1 > #var_86_3 and 1 or var_86_4 + 1, #var_86_3 do
				arg_86_3 = var_86_3[iter_86_0]
				var_86_2 = arg_86_1[arg_86_3]

				if var_86_2 then
					var_86_0:setCurrentSecretaryIndex(iter_86_0)

					break
				end
			end
		end
	end

	if not var_86_2 then
		arg_86_3 = 1

		var_86_0:setCurrentSecretaryIndex(arg_86_3)

		var_86_2 = arg_86_1[arg_86_3]
	end

	return var_86_2
end

function var_0_0.GetSecretaryShip(arg_87_0, arg_87_1)
	arg_87_1 = arg_87_1 and arg_87_1 or 1

	local var_87_0 = arg_87_0:GetShipPhantomMarks()
	local var_87_1 = {}
	local var_87_2 = {}
	local var_87_3 = getProxy(BayProxy)

	for iter_87_0, iter_87_1 in ipairs(var_87_0) do
		var_87_1[iter_87_0] = false

		local var_87_4 = var_87_3:GetShipPhantom(iter_87_1)

		if var_87_4 then
			var_87_1[iter_87_0] = var_87_4
		end

		table.insert(var_87_2, iter_87_0)
	end

	if var_87_1[arg_87_1] then
		return var_87_1[arg_87_1]
	end

	local var_87_5

	for iter_87_2, iter_87_3 in ipairs(var_87_1) do
		if iter_87_3 then
			var_87_5 = iter_87_3

			break
		end
	end

	return var_87_5
end

function var_0_0.GetSecAndEduFlagShip(arg_88_0, arg_88_1)
	local var_88_0 = {}
	local var_88_1 = {}

	arg_88_0:collectChar(var_88_1, arg_88_0:GetShipPhantomMarks(), var_88_0)
	arg_88_0:collectEduChar(var_88_1, arg_88_0:GetShipPhantomMarks(), var_88_0)

	return arg_88_0:fillterRawShip(var_88_0, var_88_1, arg_88_1)
end

function var_0_0.GetRandomFlagShip(arg_89_0, arg_89_1)
	local var_89_0 = getProxy(SettingsProxy)
	local var_89_1, var_89_2 = arg_89_0:CollectionFlagShipList(var_89_0:GetRandomFlagShipList())

	if getProxy(PlayerProxy):getFlag("random_skin") then
		local var_89_3 = math.random(#var_89_2)

		arg_89_1 = var_89_2[var_89_3]

		var_89_0:setCurrentSecretaryIndex(var_89_3)
		getProxy(PlayerProxy):setFlag("random_skin", false)
	end

	local var_89_4 = var_89_1[arg_89_1]

	if not var_89_4 then
		local var_89_5 = PlayerVitaeShipsPage.GetSlotIndexList()
		local var_89_6 = table.indexof(var_89_5, arg_89_1)

		if var_89_6 and var_89_6 > 0 then
			for iter_89_0 = var_89_6 + 1, #var_89_5 do
				arg_89_1 = var_89_5[iter_89_0]
				var_89_4 = var_89_1[arg_89_1]

				if var_89_4 then
					var_89_0:setCurrentSecretaryIndex(iter_89_0)

					break
				end
			end
		end
	end

	if not var_89_4 then
		local var_89_7 = {}

		for iter_89_1, iter_89_2 in pairs(var_89_1) do
			if iter_89_2 then
				table.insert(var_89_7, iter_89_1)
			end
		end

		if #var_89_7 > 0 then
			arg_89_1 = var_89_7[math.random(1, #var_89_7)]
			var_89_4 = var_89_1[arg_89_1]

			local var_89_8 = table.indexof(var_89_2, arg_89_1)

			if var_89_8 then
				var_89_0:setCurrentSecretaryIndex(var_89_8)
			end
		end
	end

	if not var_89_4 then
		arg_89_1 = 1

		var_89_0:setCurrentSecretaryIndex(arg_89_1)

		var_89_4 = var_89_1[arg_89_1]
	end

	return var_89_4
end

function var_0_0.GetDisplayShipList(arg_90_0)
	local var_90_0 = getProxy(SettingsProxy)
	local var_90_1

	if var_90_0:IsOpenRandomFlagShip() then
		var_90_1 = var_90_0:GetRandomFlagShipList()
	else
		var_90_1 = arg_90_0:GetShipPhantomMarks()
	end

	local var_90_2, var_90_3 = arg_90_0:CollectionFlagShipList(var_90_1)

	return var_90_2
end

function var_0_0.GetNextFlagShip(arg_91_0)
	getProxy(SettingsProxy):rotateCurrentSecretaryIndex()

	return arg_91_0:GetFlagShip()
end

function var_0_0.IsOpenShipEvaluationImpeach(arg_92_0)
	return not LOCK_IMPEACH and arg_92_0.level >= pg.gameset.report_level_limit.key_value
end

function var_0_0.ShouldCheckCustomName(arg_93_0)
	return arg_93_0:GetCommonFlag(REVERT_CUSTOM_NAME)
end

function var_0_0.WhetherServerModifiesName(arg_94_0)
	return arg_94_0:GetCommonFlag(ILLEGALITY_PLAYER_NAME)
end

function var_0_0.GetManifesto(arg_95_0)
	return arg_95_0.manifesto or ""
end

function var_0_0.GetName(arg_96_0)
	return arg_96_0.name
end

function var_0_0.GetRandomFlagShipMode(arg_97_0)
	if arg_97_0.randomShipMode <= 0 then
		if arg_97_0:GetCommonFlag(RANDOM_FLAG_SHIP_MODE) then
			arg_97_0.randomShipMode = SettingsRandomFlagShipAndSkinPanel.SHIP_LOCKED
		else
			arg_97_0.randomShipMode = SettingsRandomFlagShipAndSkinPanel.SHIP_FREQUENTLYUSED
		end
	end

	return arg_97_0.randomShipMode
end

function var_0_0.UpdateRandomFlagShipMode(arg_98_0, arg_98_1)
	arg_98_0.randomShipMode = arg_98_1
end

function var_0_0.SetProposeShipId(arg_99_0, arg_99_1)
	arg_99_0.proposeShipId = arg_99_1
end

function var_0_0.GetProposeShipId(arg_100_0)
	return arg_100_0.proposeShipId
end

function var_0_0.GetCryptolaliaList(arg_101_0)
	local var_101_0 = {}
	local var_101_1 = {}
	local var_101_2 = arg_101_0.unlockCryptolaliaList

	for iter_101_0, iter_101_1 in ipairs(var_101_2) do
		var_101_1[iter_101_1] = true
	end

	for iter_101_2, iter_101_3 in ipairs(pg.soundstory_template.all) do
		local var_101_3 = Cryptolalia.New({
			id = iter_101_3
		})

		if var_101_1[iter_101_3] then
			var_101_3:Unlock()
		end

		table.insert(var_101_0, var_101_3)
	end

	return var_101_0
end

function var_0_0.UnlockCryptolalia(arg_102_0, arg_102_1)
	if not table.contains(arg_102_0.unlockCryptolaliaList) then
		table.insert(arg_102_0.unlockCryptolaliaList, arg_102_1)
	end
end

function var_0_0.ExistCryptolalia(arg_103_0, arg_103_1)
	local var_103_0 = arg_103_0:GetCryptolaliaList()

	for iter_103_0, iter_103_1 in ipairs(var_103_0) do
		if (iter_103_1:InTime() or not iter_103_1:IsLock()) and iter_103_1:IsSameGroup(arg_103_1) then
			return true
		end
	end

	return false
end

function var_0_0.ExistCgId(arg_104_0, arg_104_1)
	return table.contains(arg_104_0.cgList, arg_104_1)
end

function var_0_0.ExistEducateChar(arg_105_0)
	return arg_105_0.educateCharacter > 0
end

function var_0_0.ExistCgChar(arg_106_0)
	return arg_106_0.cgCharacter > 0
end

function var_0_0.GetEducateCharacter(arg_107_0)
	return arg_107_0.educateCharacter
end

function var_0_0.GetCgCharacter(arg_108_0)
	return arg_108_0.cgCharacter
end

function var_0_0.SetEducateCharacter(arg_109_0, arg_109_1)
	arg_109_0.educateCharacter = arg_109_1
end

function var_0_0.SetCgCharacter(arg_110_0, arg_110_1)
	arg_110_0.cgCharacter = arg_110_1
end

function var_0_0.CanGetResource(arg_111_0, arg_111_1)
	local var_111_0 = id2res(arg_111_1)
	local var_111_1

	if arg_111_1 == 1 then
		var_111_1 = arg_111_0:getLevelMaxGold()
	elseif arg_111_1 == 2 then
		var_111_1 = arg_111_0:getLevelMaxOil()
	else
		assert(false)
	end

	if var_111_1 <= arg_111_0[var_111_0] then
		return false
	end

	return true
end

function var_0_0.GetExtendStoreCost(arg_112_0)
	local var_112_0 = pg.mail_storeroom[arg_112_0.mailStoreLevel]
	local var_112_1 = {}

	if var_112_0.upgrade_gem > 0 then
		var_112_1.diamond = Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResDiamond,
			count = var_112_0.upgrade_gem
		})
	end

	if var_112_0.upgrade_gold > 0 then
		var_112_1.gold = Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResGold,
			count = var_112_0.upgrade_gold
		})
	end

	return var_112_1.diamond, var_112_1.gold
end

function var_0_0.IsStoreLevelMax(arg_113_0)
	return not pg.mail_storeroom[arg_113_0.mailStoreLevel + 1]
end

function var_0_0.updateMedalList(arg_114_0, arg_114_1)
	for iter_114_0, iter_114_1 in ipairs(arg_114_1) do
		local var_114_0 = iter_114_1.key
		local var_114_1 = iter_114_1.value
		local var_114_2 = pg.activity_medal_template[var_114_0].group

		arg_114_0.activityMedalGroupList[var_114_2] = arg_114_0.activityMedalGroupList[var_114_2] or ActivityMedalGroup.New(var_114_2)

		arg_114_0.activityMedalGroupList[var_114_2]:UpdateMedal(var_114_0, var_114_1)
	end
end

function var_0_0.getActivityMedalExist(arg_115_0, arg_115_1)
	local var_115_0 = pg.activity_medal_template[arg_115_1].group

	return arg_115_0.activityMedalGroupList[var_115_0] and arg_115_0.activityMedalGroupList[var_115_0]:OwnMedel(arg_115_1)
end

function var_0_0.getActivityMedalGroup(arg_116_0)
	return arg_116_0.activityMedalGroupList
end

function var_0_0.GetGuideIndex(arg_117_0, arg_117_1)
	if arg_117_1 then
		return arg_117_0.newGuideIndex
	else
		return arg_117_0.guideIndex
	end
end

function var_0_0.UpdateGuideIndex(arg_118_0, arg_118_1, arg_118_2)
	if arg_118_1 then
		arg_118_0.newGuideIndex = arg_118_2
	else
		arg_118_0.guideIndex = arg_118_2
	end
end

return var_0_0
