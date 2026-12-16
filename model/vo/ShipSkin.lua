local var_0_0 = class("ShipSkin", import(".BaseVO"))

var_0_0.SKIN_TYPE_DEFAULT = -1
var_0_0.SKIN_TYPE_COMMON_FASHION = 0
var_0_0.SKIN_TYPE_PROPOSE = 1
var_0_0.SKIN_TYPE_REMAKE = 2
var_0_0.SKIN_TYPE_OLD = 3
var_0_0.SKIN_TYPE_NOT_HAVE_HIDE = 4
var_0_0.SKIN_TYPE_SHOW_IN_TIME = 5
var_0_0.SKIN_TYPE_TB = 6
var_0_0.WITH_LIVE2D = 1
var_0_0.WITH_BG = 2
var_0_0.WITH_EFFECT = 3
var_0_0.WITH_DYNAMIC_BG = 4
var_0_0.WITH_BGM = 5
var_0_0.WITH_SPINE = 6
var_0_0.WITH_SPINE_PLUS = 7
var_0_0.WITH_CHANGE = 8
var_0_0.WITH_LIVE2D_PLUS = 9
var_0_0.WITH_DOUBLE_VIOCE = 10
var_0_0.WITH_ASMR = 11
var_0_0.WITH_LIGHT = 12
var_0_0.VOICE_LANG_JP = 1
var_0_0.VOICE_LANG_CN = 2

function var_0_0.Tag2Name(arg_1_0)
	if not var_0_0.Tag2NameTab then
		var_0_0.Tag2NameTab = {
			[var_0_0.WITH_BG] = "bg",
			[var_0_0.WITH_BGM] = "bgm",
			[var_0_0.WITH_DYNAMIC_BG] = "dtbg",
			[var_0_0.WITH_EFFECT] = "effect",
			[var_0_0.WITH_LIVE2D] = "live2d",
			[var_0_0.WITH_SPINE] = "spine",
			[var_0_0.WITH_SPINE_PLUS] = "spine_plus",
			[var_0_0.WITH_CHANGE] = "change",
			[var_0_0.WITH_LIVE2D_PLUS] = "live2d_plus",
			[var_0_0.WITH_DOUBLE_VIOCE] = "double_voice",
			[var_0_0.WITH_ASMR] = "asmr_skin",
			[var_0_0.WITH_LIGHT] = "light_skin"
		}
	end

	return var_0_0.Tag2NameTab[arg_1_0]
end

function var_0_0.GetShopTypeIdBySkinId(arg_2_0, arg_2_1)
	local var_2_0 = pg.ship_skin_template.get_id_list_by_shop_type_id

	if arg_2_1[arg_2_0] then
		return arg_2_1[arg_2_0]
	end

	for iter_2_0, iter_2_1 in pairs(var_2_0) do
		for iter_2_2, iter_2_3 in ipairs(iter_2_1) do
			arg_2_1[iter_2_3] = iter_2_0

			if iter_2_3 == arg_2_0 then
				return iter_2_0
			end
		end
	end
end

local var_0_1 = pg.ship_skin_template.get_id_list_by_ship_group

function var_0_0.GetSkinByType(arg_3_0, arg_3_1)
	local var_3_0 = var_0_1[arg_3_0] or {}

	for iter_3_0, iter_3_1 in ipairs(var_3_0) do
		local var_3_1 = pg.ship_skin_template[iter_3_1]

		if var_3_1.skin_type == arg_3_1 then
			return var_3_1
		end
	end
end

function var_0_0.GetAllSkinByGroup(arg_4_0)
	local var_4_0 = {}
	local var_4_1 = var_0_1[arg_4_0] or {}

	for iter_4_0, iter_4_1 in ipairs(var_4_1) do
		local var_4_2 = pg.ship_skin_template[iter_4_1]

		if var_4_2.no_showing ~= "1" then
			table.insert(var_4_0, var_4_2)
		end
	end

	return var_4_0
end

function var_0_0.GetShareSkinsByGroupId(arg_5_0)
	local function var_5_0(arg_6_0)
		local var_6_0 = arg_6_0:getConfig("skin_type")

		return not (var_6_0 == var_0_0.SKIN_TYPE_DEFAULT or var_6_0 == var_0_0.SKIN_TYPE_REMAKE or var_6_0 == var_0_0.SKIN_TYPE_OLD)
	end

	local var_5_1 = pg.ship_data_group.get_id_list_by_group_type[arg_5_0][1]
	local var_5_2 = pg.ship_data_group[var_5_1]

	if not var_5_2.share_group_id or #var_5_2.share_group_id <= 0 then
		return {}
	end

	local var_5_3 = {}

	for iter_5_0, iter_5_1 in ipairs(var_5_2.share_group_id) do
		local var_5_4 = pg.ship_skin_template.get_id_list_by_ship_group[iter_5_1]

		for iter_5_2, iter_5_3 in ipairs(var_5_4) do
			local var_5_5 = ShipSkin.New({
				id = iter_5_3
			})

			if var_5_0(var_5_5) then
				table.insert(var_5_3, var_5_5)
			end
		end
	end

	return var_5_3
end

function var_0_0.Ctor(arg_7_0, arg_7_1)
	arg_7_0.id = arg_7_1.id
	arg_7_0.configId = arg_7_1.id
	arg_7_0.endTime = arg_7_1.end_time or arg_7_1.time or 0

	if arg_7_0:getConfig("skin_type") == var_0_0.SKIN_TYPE_TB then
		arg_7_0.shipName = NewEducateHelper.GetShipNameBySecId(NewEducateHelper.GetSecIdBySkinId(arg_7_0.id))
	else
		local var_7_0 = arg_7_0:getConfig("ship_group")
		local var_7_1 = ShipGroup.getDefaultShipConfig(var_7_0)

		arg_7_0.shipName = var_7_1 and var_7_1.name or ""
	end

	arg_7_0.skinName = arg_7_0:getConfig("name")
end

function var_0_0.bindConfigTable(arg_8_0)
	return pg.ship_skin_template
end

function var_0_0.AvailableForNpc(arg_9_0)
	local var_9_0 = arg_9_0:getConfig("ship_group")
	local var_9_1 = getProxy(BayProxy):findShipsByGroup(var_9_0)

	for iter_9_0, iter_9_1 in ipairs(var_9_1) do
		if iter_9_1:isActivityNpc() then
			return true, iter_9_1
		end
	end

	return false
end

function var_0_0.isExpireType(arg_10_0)
	return arg_10_0.endTime > 0
end

function var_0_0.getExpireTime(arg_11_0)
	return arg_11_0.endTime
end

function var_0_0.isExpired(arg_12_0)
	return pg.TimeMgr.GetInstance():GetServerTime() >= arg_12_0.endTime
end

function var_0_0.getRemainTime(arg_13_0)
	return arg_13_0:getExpireTime() - pg.TimeMgr.GetInstance():GetServerTime()
end

function var_0_0.getIcon(arg_14_0)
	return arg_14_0:getConfig("painting")
end

function var_0_0.InShowTime(arg_15_0)
	return getProxy(ShipSkinProxy):InShowTime(arg_15_0.id)
end

function var_0_0.IsDefault(arg_16_0)
	return arg_16_0:getConfig("skin_type") == var_0_0.SKIN_TYPE_DEFAULT
end

function var_0_0.IsType(arg_17_0, arg_17_1)
	return arg_17_0:getConfig("shop_type_id") == arg_17_1
end

function var_0_0.IsMatchKey(arg_18_0, arg_18_1)
	if not arg_18_1 or arg_18_1 == "" then
		return true
	end

	arg_18_1 = string.lower(string.gsub(arg_18_1, "%.", "%%."))
	arg_18_1 = string.lower(string.gsub(arg_18_1, "%-", "%%-"))

	return string.find(string.lower(arg_18_0.shipName), arg_18_1) or string.find(string.lower(arg_18_0.skinName), arg_18_1)
end

function var_0_0.ToShip(arg_19_0)
	local var_19_0 = arg_19_0:getConfig("ship_group")
	local var_19_1 = ShipGroup.getDefaultShipConfig(var_19_0)

	if var_19_1 then
		return Ship.New({
			id = 1,
			intimacy = 10000,
			template_id = var_19_1.id,
			skin_id = arg_19_0.id
		})
	else
		return nil
	end
end

function var_0_0.GetDefaultShipConfig(arg_20_0)
	local var_20_0 = arg_20_0:getConfig("ship_group")

	return (ShipGroup.getDefaultShipConfig(var_20_0))
end

function var_0_0.IsLive2d(arg_21_0)
	if not arg_21_0.isLive2dTag then
		arg_21_0.isLive2dTag = table.contains(arg_21_0:getConfig("tag"), var_0_0.WITH_LIVE2D)
	end

	return arg_21_0.isLive2dTag
end

function var_0_0.IsDbg(arg_22_0)
	if not arg_22_0.isDGBTag then
		arg_22_0.isDGBTag = table.contains(arg_22_0:getConfig("tag"), var_0_0.WITH_DYNAMIC_BG)
	end

	return arg_22_0.isDGBTag
end

function var_0_0.IsBG(arg_23_0)
	if not arg_23_0.isBGTag then
		arg_23_0.isBGTag = table.contains(arg_23_0:getConfig("tag"), var_0_0.WITH_BG)
	end

	return arg_23_0.isBGTag
end

function var_0_0.IsEffect(arg_24_0)
	if not arg_24_0.isEffectTag then
		arg_24_0.isEffectTag = table.contains(arg_24_0:getConfig("tag"), var_0_0.WITH_EFFECT)
	end

	return arg_24_0.isEffectTag
end

function var_0_0.isBgm(arg_25_0)
	if not arg_25_0.isBgmTag then
		arg_25_0.isBgmTag = table.contains(arg_25_0:getConfig("tag"), var_0_0.WITH_BGM)
	end

	return arg_25_0.isBgmTag
end

function var_0_0.IsSpine(arg_26_0)
	if not arg_26_0.isSpine then
		arg_26_0.isSpine = table.contains(arg_26_0:getConfig("tag"), var_0_0.WITH_SPINE)
	end

	return arg_26_0.isSpine
end

function var_0_0.IsSpinePlus(arg_27_0)
	if not arg_27_0.isSpinePlus then
		arg_27_0.isSpinePlus = table.contains(arg_27_0:getConfig("tag"), var_0_0.WITH_SPINE_PLUS)
	end

	return arg_27_0.isSpinePlus
end

function var_0_0.IsLive2dPlus(arg_28_0)
	if not arg_28_0.isLive2dPlusTag then
		arg_28_0.isLive2dPlusTag = table.contains(arg_28_0:getConfig("tag"), var_0_0.WITH_LIVE2D_PLUS)
	end

	return arg_28_0.isLive2dPlusTag
end

function var_0_0.CantUse(arg_29_0)
	if arg_29_0:AvailableForNpc() then
		return false
	end

	local var_29_0 = arg_29_0:IsTransSkin()
	local var_29_1 = arg_29_0:IsProposeSkin()
	local var_29_2 = arg_29_0:getConfig("ship_group")
	local var_29_3 = getProxy(BayProxy):_ExistGroupShip(var_29_2, var_29_0, var_29_1)
	local var_29_4 = getProxy(CollectionProxy).shipGroups[var_29_2] == nil

	return not var_29_3 or var_29_4
end

function var_0_0.OwnShip(arg_30_0)
	local var_30_0 = arg_30_0:IsTransSkin()
	local var_30_1 = arg_30_0:IsProposeSkin()
	local var_30_2 = arg_30_0:getConfig("ship_group")

	return (getProxy(BayProxy):_ExistGroupShip(var_30_2, var_30_0, var_30_1))
end

function var_0_0.WithoutUse(arg_31_0)
	local var_31_0 = getProxy(BayProxy):CanUseShareSkinPhantoms(arg_31_0.id)

	return #var_31_0 > 0 and underscore.all(var_31_0, function(arg_32_0)
		return arg_32_0:getSkinId() ~= arg_31_0.id and not var_0_0.IsSameChangeSkinGroup(arg_32_0:getSkinId(), arg_31_0.id)
	end)
end

function var_0_0.NoUse(arg_33_0)
	local var_33_0 = getProxy(BayProxy):CanUseShareSkinPhantoms(arg_33_0.id)

	return #var_33_0 == 0 or #var_33_0 > 0 and underscore.all(var_33_0, function(arg_34_0)
		return arg_34_0:getSkinId() ~= arg_33_0.id and not var_0_0.IsSameChangeSkinGroup(arg_34_0:getSkinId(), arg_33_0.id)
	end)
end

function var_0_0.ExistShip(arg_35_0)
	local var_35_0 = arg_35_0:getConfig("ship_group")

	return pg.ship_data_statistics[tonumber(var_35_0 .. 1)] ~= nil
end

function var_0_0.IsTransSkin(arg_36_0)
	return arg_36_0:getConfig("skin_type") == var_0_0.SKIN_TYPE_REMAKE
end

function var_0_0.LockCv1(arg_37_0)
	local var_37_0 = pg.gameset.profile_cv1_button_block.description

	return table.contains(var_37_0, arg_37_0)
end

function var_0_0.IsProposeSkin(arg_38_0)
	return arg_38_0:getConfig("skin_type") == var_0_0.SKIN_TYPE_PROPOSE
end

function var_0_0.IsHxDynamicPreview(arg_39_0)
	if HXSet.isHx() then
		return arg_39_0:getConfig("shop_dynamic_hx") == 1
	end

	return false
end

function var_0_0.IsChangeSkinMainIndex(arg_40_0)
	if var_0_0.IsChangeSkin(arg_40_0.id) then
		return arg_40_0:getConfig("change_skin").index == 1
	end

	return false
end

function var_0_0.MatchChangeSkinMain(arg_41_0)
	if var_0_0.IsChangeSkin(arg_41_0.id) and not arg_41_0:IsChangeSkinMainIndex() then
		return false
	end

	return true
end

function var_0_0.CanShare(arg_42_0)
	local var_42_0 = getProxy(ShipSkinProxy):hasSkin(arg_42_0.configId)

	local function var_42_1()
		if var_42_0 then
			return true
		end

		return arg_42_0:InShowTime()
	end

	local function var_42_2()
		local var_44_0 = arg_42_0:getConfig("ship_group")
		local var_44_1 = getProxy(BayProxy):getRawData()

		for iter_44_0, iter_44_1 in pairs(var_44_1) do
			if iter_44_1.groupId == var_44_0 and iter_44_1.propose then
				return true
			end
		end

		return false
	end

	local var_42_3 = arg_42_0:getConfig("skin_type")

	return not (var_42_3 == var_0_0.SKIN_TYPE_DEFAULT or var_42_3 == var_0_0.SKIN_TYPE_REMAKE or var_42_3 == var_0_0.SKIN_TYPE_OLD or var_42_3 == var_0_0.SKIN_TYPE_NOT_HAVE_HIDE and not var_42_0 or var_42_3 == var_0_0.SKIN_TYPE_SHOW_IN_TIME and not var_42_1())
end

function var_0_0.CanShareInJuus(arg_45_0)
	local var_45_0 = getProxy(ShipSkinProxy):hasSkin(arg_45_0.configId)
	local var_45_1 = arg_45_0:getConfig("skin_type")

	return not (var_45_1 == var_0_0.SKIN_TYPE_REMAKE or var_45_1 == var_0_0.SKIN_TYPE_OLD or var_45_1 == var_0_0.SKIN_TYPE_NOT_HAVE_HIDE and not var_45_0 or var_45_1 == var_0_0.SKIN_TYPE_SHOW_IN_TIME and not var_45_0)
end

function var_0_0.IsShareSkin(arg_46_0, arg_46_1)
	local var_46_0 = pg.ship_skin_template[arg_46_1]
	local var_46_1 = pg.ship_data_group
	local var_46_2 = var_46_1[var_46_1.get_id_list_by_group_type[arg_46_0.groupId][1]].share_group_id

	return table.contains(var_46_2, var_46_0.ship_group)
end

function var_0_0.CanUseShareSkinForShip(arg_47_0, arg_47_1)
	local var_47_0 = var_0_0.IsShareSkin(arg_47_0, arg_47_1)
	local var_47_1 = ShipSkin.New({
		id = arg_47_1
	})
	local var_47_2 = false
	local var_47_3 = var_47_1:CanShare()
	local var_47_4 = var_47_1:IsProposeSkin()

	if var_47_3 and var_47_4 and arg_47_0.propose then
		var_47_2 = true
	elseif var_47_3 and not var_47_4 then
		var_47_2 = math.floor(arg_47_0:getIntimacy() / 100) >= arg_47_0:GetNoProposeIntimacyMax()
	end

	return var_47_0 and var_47_2
end

function var_0_0.ExistReward(arg_48_0)
	local var_48_0 = pg.ship_skin_reward[arg_48_0.configId]

	return var_48_0 ~= nil and #var_48_0.reward > 0
end

function var_0_0.GetRewardList(arg_49_0)
	if not arg_49_0:ExistReward() then
		return {}
	end

	local var_49_0 = pg.ship_skin_reward[arg_49_0.configId]
	local var_49_1 = {}

	for iter_49_0, iter_49_1 in pairs(var_49_0.reward) do
		table.insert(var_49_1, {
			type = iter_49_1[1],
			id = iter_49_1[2],
			count = iter_49_1[3]
		})
	end

	return var_49_1
end

function var_0_0.GetRewardListDesc(arg_50_0)
	local var_50_0 = arg_50_0:GetRewardList()

	if #var_50_0 <= 0 then
		return ""
	end

	local var_50_1 = _.map(var_50_0, function(arg_51_0)
		return {
			arg_51_0.type,
			arg_51_0.id,
			arg_51_0.count
		}
	end)

	return getDropInfo(var_50_1)
end

function var_0_0.GetShareGroupIds(arg_52_0)
	local var_52_0 = arg_52_0:getConfig("ship_group")
	local var_52_1 = pg.ship_data_group.get_id_list_by_group_type[var_52_0]
	local var_52_2 = var_52_1 and var_52_1[1] or nil

	return var_52_0, underscore.to_array(var_52_2 and pg.ship_data_group[var_52_2].share_group_id or {})
end

function var_0_0.GetAllChangeSkinIds(arg_53_0)
	if not var_0_0.GetChangeSkinMainId(arg_53_0) then
		return {
			arg_53_0
		}
	end

	local var_53_0 = var_0_0.GetChangeSkinMainId(arg_53_0)
	local var_53_1 = {
		var_53_0
	}
	local var_53_2 = arg_53_0

	for iter_53_0 = 1, 10 do
		local var_53_3 = var_0_0.GetChangeSkinNextId(var_53_2)

		if not table.contains(var_53_1, var_53_3) then
			table.insert(var_53_1, var_53_3)
		end

		var_53_2 = var_53_3

		if var_0_0.GetChangeSkinIndex(var_53_2) == 1 then
			return var_53_1
		end
	end

	return var_53_1
end

function var_0_0.IsChangeSkin(arg_54_0)
	local var_54_0 = pg.ship_skin_template[arg_54_0]

	if not var_54_0 then
		warning("skin not exist " .. arg_54_0)
	end

	if type(var_54_0.tag) ~= "table" then
		return false
	end

	return table.contains(var_54_0.tag, var_0_0.WITH_CHANGE) or table.contains(var_54_0.tag, var_0_0.WITH_DOUBLE_VIOCE) or table.contains(var_54_0.tag, var_0_0.WITH_ASMR)
end

function var_0_0.GetChangeSkinMainId(arg_55_0)
	if not var_0_0.IsChangeSkin(arg_55_0) then
		return arg_55_0
	end

	while var_0_0.GetChangeSkinIndex(arg_55_0) ~= 1 do
		arg_55_0 = var_0_0.GetChangeSkinNextId(arg_55_0)
	end

	return arg_55_0
end

function var_0_0.GetChangeSkinData(arg_56_0)
	if not var_0_0.IsChangeSkin(arg_56_0) then
		return nil
	end

	local var_56_0 = pg.ship_skin_template[arg_56_0]

	if var_56_0 and var_56_0.change_skin and var_56_0.change_skin ~= "" then
		return var_56_0.change_skin
	end

	return nil
end

function var_0_0.IsLightSkin(arg_57_0)
	local var_57_0 = pg.ship_skin_template[arg_57_0]

	if not var_57_0 then
		warning("skin not exist " .. arg_57_0)
	end

	return table.contains(var_57_0.tag, var_0_0.WITH_LIGHT)
end

function var_0_0.IsSameChangeSkinGroup(arg_58_0, arg_58_1)
	if not var_0_0.IsChangeSkin(arg_58_0) or not var_0_0.IsChangeSkin(arg_58_1) then
		return false
	end

	return var_0_0.GetChangeSkinGroupId(arg_58_0) == var_0_0.GetChangeSkinGroupId(arg_58_1)
end

function var_0_0.GetChangeSkinGroupId(arg_59_0)
	local var_59_0 = var_0_0.GetChangeSkinData(arg_59_0)

	return var_59_0 and var_59_0.group or nil
end

function var_0_0.GetChangeSkinNextId(arg_60_0)
	local var_60_0 = var_0_0.GetChangeSkinData(arg_60_0)

	return var_60_0 and var_60_0.next or nil
end

function var_0_0.GetChangeSkinIndex(arg_61_0)
	local var_61_0 = var_0_0.GetChangeSkinData(arg_61_0)

	return var_61_0 and var_61_0.index or nil
end

function var_0_0.GetChangeSkinState(arg_62_0)
	local var_62_0 = var_0_0.GetChangeSkinData(arg_62_0)

	return var_62_0 and var_62_0.state or nil
end

function var_0_0.GetChangeSkinAction(arg_63_0)
	local var_63_0 = var_0_0.GetChangeSkinData(arg_63_0)

	return var_63_0 and var_63_0.action or nil
end

function var_0_0.GetChangeSkinCustomDataId(arg_64_0, arg_64_1)
	local var_64_0 = var_0_0.GetChangeSkinData(arg_64_0)

	return var_64_0 and var_64_0[arg_64_1] or nil
end

function var_0_0.GetStoreChangeSkinId(arg_65_0, arg_65_1)
	local var_65_0, var_65_1 = ShipPhantom.UnpackMark(arg_65_1)
	local var_65_2 = var_0_0.GetStoreChangeSkinPrefsName(arg_65_0, arg_65_1)
	local var_65_3 = PlayerPrefs.GetInt(var_65_2, 0)

	if var_65_3 == 0 then
		return nil
	else
		return var_65_3
	end
end

function var_0_0.SetStoreChangeSkinId(arg_66_0, arg_66_1)
	local var_66_0

	var_66_0 = ShipSkin.GetChangeSkinCustomDataId(arg_66_0, "asmr") == 1 and true or false

	local var_66_1, var_66_2 = ShipPhantom.UnpackMark(arg_66_1)
	local var_66_3 = var_0_0.GetChangeSkinGroupId(arg_66_0)
	local var_66_4 = var_0_0.GetStoreChangeSkinPrefsName(var_66_3, arg_66_1)

	PlayerPrefs.SetInt(var_66_4, arg_66_0)
end

function var_0_0.GetStoreChangeSkinPrefsName(...)
	return string.format("change_skin_group_%s", table.concat({
		...
	}, "_"))
end

function var_0_0.GetBgPrint(arg_68_0, arg_68_1)
	local var_68_0 = pg.ship_skin_template[arg_68_0]
	local var_68_1 = ShipGroup.getDefaultShipConfig(var_68_0.ship_group)
	local var_68_2
	local var_68_3 = noEmptyStr(var_68_0.bg_sp) or noEmptyStr(var_68_0.bg) or noEmptyStr(var_68_0.rarity_bg)

	if var_68_3 then
		var_68_3 = "bg/star_level_bg_" .. var_68_3
	elseif not arg_68_1 then
		var_68_3 = "newshipbg/bg_" .. shipRarity2bgPrint(var_68_1.rarity, ShipGroup.IsBluePrintGroup(groupId), ShipGroup.IsMetaGroup(groupId))
	end

	return var_68_3
end

return var_0_0
