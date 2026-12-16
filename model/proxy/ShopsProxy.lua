local var_0_0 = class("ShopsProxy", import(".NetProxy"))

var_0_0.MERITOROUS_SHOP_UPDATED = "ShopsProxy:MERITOROUS_SHOP_UPDATED"
var_0_0.SHOPPINGSTREET_UPDATE = "ShopsProxy:SHOPPINGSTREET_UPDATE"
var_0_0.FIRST_CHARGE_IDS_UPDATED = "ShopsProxy:FIRST_CHARGE_IDS_UPDATED"
var_0_0.CHARGED_LIST_UPDATED = "ShopsProxy:CHARGED_LIST_UPDATED"
var_0_0.NORMAL_LIST_UPDATED = "ShopsProxy:NORMAL_LIST_UPDATED"
var_0_0.NORMAL_GROUP_LIST_UPDATED = "ShopsProxy:NORMAL_GROUP_LIST_UPDATED"
var_0_0.ACTIVITY_SHOP_UPDATED = "ShopsProxy:ACTIVITY_SHOP_UPDATED"
var_0_0.GUILD_SHOP_ADDED = "ShopsProxy:GUILD_SHOP_ADDED"
var_0_0.GUILD_SHOP_UPDATED = "ShopsProxy:GUILD_SHOP_UPDATED"
var_0_0.SHAM_SHOP_UPDATED = "ShopsProxy:SHAM_SHOP_UPDATED"
var_0_0.FRAGMENT_SHOP_UPDATED = "ShopsProxy:FRAGMENT_SHOP_UPDATED"
var_0_0.ACTIVITY_SHOP_GOODS_UPDATED = "ShopsProxy:ACTIVITY_SHOP_GOODS_UPDATED"
var_0_0.META_SHOP_GOODS_UPDATED = "ShopsProxy:META_SHOP_GOODS_UPDATED"
var_0_0.MEDAL_SHOP_UPDATED = "ShopsProxy:MEDAL_SHOP_UPDATED"
var_0_0.QUOTA_SHOP_UPDATED = "ShopsProxy:QUOTA_SHOP_UPDATED"
var_0_0.CRUISE_SHOP_UPDATED = "ShopsProxy:CRUISE_SHOP_UPDATED"

function var_0_0.register(arg_1_0)
	arg_1_0.shopStreet = nil
	arg_1_0.meritorousShop = nil
	arg_1_0.guildShop = nil
	arg_1_0.refreshChargeList = false
	arg_1_0.metaShop = nil
	arg_1_0.miniShop = nil

	arg_1_0:on(22102, function(arg_2_0)
		local var_2_0 = getProxy(ShopsProxy)
		local var_2_1 = ShoppingStreet.New(arg_2_0.street)

		var_2_0:setShopStreet(var_2_1)
	end)

	arg_1_0.shamShop = ShamBattleShop.New()
	arg_1_0.fragmentShop = FragmentShop.New()

	arg_1_0:on(16200, function(arg_3_0)
		arg_1_0.shamShop:update(arg_3_0.month, arg_3_0.core_shop_list)
		arg_1_0.fragmentShop:update(arg_3_0.month, arg_3_0.blue_shop_list, arg_3_0.normal_shop_list)
	end)

	arg_1_0.timers = {}
	arg_1_0.tradeNoPrev = ""

	local var_1_0 = pg.shop_template

	arg_1_0.freeGiftIdList = {}

	for iter_1_0, iter_1_1 in pairs(var_1_0.all) do
		if var_1_0[iter_1_1].genre == ShopArgs.GiftPackage and var_1_0[iter_1_1].discount == 100 then
			table.insert(arg_1_0.freeGiftIdList, iter_1_1)
		end
	end

	arg_1_0.newServerShopList = {}
	arg_1_0.activityShops = {}
end

function var_0_0.timeCall(arg_4_0)
	return {
		[ProxyRegister.DayCall] = function(arg_5_0, arg_5_1)
			local var_5_0 = arg_4_0:getShopStreet()

			if var_5_0 then
				var_5_0:resetflashCount()
				arg_4_0:setShopStreet(var_5_0)
			end

			arg_4_0.refreshChargeList = true

			local var_5_1 = arg_4_0:getMiniShop()

			if var_5_1 and var_5_1:checkShopFlash() then
				pg.m02:sendNotification(GAME.MINI_GAME_SHOP_FLUSH)
			end

			if arg_5_0 == 1 then
				arg_4_0.shamShop:update(arg_5_1.month, {})
				arg_4_0:AddShamShop(arg_4_0.shamShop)
				arg_4_0.fragmentShop:Reset(arg_5_1.month)
				arg_4_0:AddFragmentShop(arg_4_0.fragmentShop)

				if not LOCK_UR_SHIP then
					local var_5_2 = pg.gameset.urpt_chapter_max.description[1]

					getProxy(BagProxy):ClearLimitCnt(var_5_2)
				end
			end

			pg.m02:sendNotification(GAME.GET_CHARGE_LIST)
		end
	}
end

function var_0_0.setShopStreet(arg_6_0, arg_6_1)
	arg_6_0.shopStreet = arg_6_1

	arg_6_0:sendNotification(var_0_0.SHOPPINGSTREET_UPDATE, {
		shopStreet = Clone(arg_6_0.shopStreet)
	})
end

function var_0_0.UpdateShopStreet(arg_7_0, arg_7_1)
	arg_7_0.shopStreet = arg_7_1
end

function var_0_0.getShopStreet(arg_8_0)
	return Clone(arg_8_0.shopStreet)
end

function var_0_0.getMeritorousShop(arg_9_0)
	return Clone(arg_9_0.meritorousShop)
end

function var_0_0.addMeritorousShop(arg_10_0, arg_10_1)
	arg_10_0.meritorousShop = arg_10_1

	arg_10_0:sendNotification(var_0_0.MERITOROUS_SHOP_UPDATED, Clone(arg_10_1))
end

function var_0_0.updateMeritorousShop(arg_11_0, arg_11_1)
	arg_11_0.meritorousShop = arg_11_1
end

function var_0_0.getMiniShop(arg_12_0)
	return Clone(arg_12_0.miniShop)
end

function var_0_0.setMiniShop(arg_13_0, arg_13_1)
	arg_13_0.miniShop = arg_13_1
end

function var_0_0.setNormalList(arg_14_0, arg_14_1)
	arg_14_0.normalList = arg_14_1 or {}
end

function var_0_0.GetNormalList(arg_15_0)
	return Clone(arg_15_0.normalList)
end

function var_0_0.GetNormalByID(arg_16_0, arg_16_1)
	if not arg_16_0.normalList then
		arg_16_0.normalList = {}
	end

	local var_16_0 = arg_16_0.normalList[arg_16_1] or Goods.Create({
		buyCount = 0,
		id = arg_16_1
	}, Goods.TYPE_GIFT_PACKAGE)

	arg_16_0.normalList[arg_16_1] = var_16_0

	return arg_16_0.normalList[arg_16_1]
end

function var_0_0.updateNormalByID(arg_17_0, arg_17_1)
	arg_17_0.normalList[arg_17_1.id] = arg_17_1
end

function var_0_0.checkHasFreeNormal(arg_18_0)
	for iter_18_0, iter_18_1 in ipairs(arg_18_0.freeGiftIdList) do
		if arg_18_0:checkNormalCanPurchase(iter_18_1) then
			return true
		end
	end

	return false
end

function var_0_0.checkNormalCanPurchase(arg_19_0, arg_19_1)
	if arg_19_0.normalList[arg_19_1] ~= nil then
		local var_19_0 = arg_19_0.normalList[arg_19_1]

		if not var_19_0:inTime() then
			return false
		end

		local var_19_1 = var_19_0:getConfig("group") or 0

		if var_19_1 > 0 then
			local var_19_2 = var_19_0:getConfig("group_limit")
			local var_19_3 = arg_19_0:getGroupLimit(var_19_1)

			return var_19_2 > 0 and var_19_3 < var_19_2
		elseif var_19_0:canPurchase() then
			return true
		end
	else
		return arg_19_0:GetNormalByID(arg_19_1):inTime()
	end
end

function var_0_0.setNormalGroupList(arg_20_0, arg_20_1)
	arg_20_0.normalGroupList = arg_20_1
end

function var_0_0.GetNormalGroupList(arg_21_0)
	return arg_21_0.normalGroupList
end

function var_0_0.updateNormalGroupList(arg_22_0, arg_22_1, arg_22_2)
	if arg_22_1 <= 0 then
		return
	end

	for iter_22_0, iter_22_1 in ipairs(arg_22_0.normalGroupList) do
		if iter_22_1.shop_id == arg_22_1 then
			local var_22_0 = arg_22_0.normalGroupList[iter_22_0].pay_count or 0

			arg_22_0.normalGroupList[iter_22_0].pay_count = var_22_0 + arg_22_2

			return
		end
	end

	table.insert(arg_22_0.normalGroupList, {
		shop_id = arg_22_1,
		pay_count = arg_22_2
	})
end

function var_0_0.getGroupLimit(arg_23_0, arg_23_1)
	if not arg_23_0.normalGroupList then
		return 0
	end

	for iter_23_0, iter_23_1 in ipairs(arg_23_0.normalGroupList) do
		if iter_23_1.shop_id == arg_23_1 then
			return iter_23_1.pay_count
		end
	end

	return 0
end

function var_0_0.getActivityShopById(arg_24_0, arg_24_1)
	if not arg_24_0.activityShops[arg_24_1] then
		local var_24_0 = getProxy(ActivityProxy):getActivityById(arg_24_1)
		local var_24_1 = var_24_0 and not var_24_0:isEnd() and ActivityShop.New(var_24_0)

		arg_24_0.activityShops[arg_24_1] = var_24_1
	end

	return arg_24_0.activityShops[arg_24_1]
end

function var_0_0.updateActivityShop(arg_25_0, arg_25_1, arg_25_2)
	assert(arg_25_0.activityShops, "activityShops can not be nil")

	arg_25_0.activityShops[arg_25_1] = arg_25_2:sendselfNotification(var_0_0.ACTIVITY_SHOP_UPDATED, {
		activityId = arg_25_1,
		shop = arg_25_2:clone()
	})
end

function var_0_0.UpdateActivityGoods(arg_26_0, arg_26_1, arg_26_2, arg_26_3)
	local var_26_0 = arg_26_0:getActivityShopById(arg_26_1)

	var_26_0:getGoodsById(arg_26_2):addBuyCount(arg_26_3)

	arg_26_0.activityShops[arg_26_1] = var_26_0

	arg_26_0:sendNotification(var_0_0.ACTIVITY_SHOP_GOODS_UPDATED, {
		activityId = arg_26_1,
		goodsId = arg_26_2
	})
end

function var_0_0.RefreshNpcActivityShops(arg_27_0, arg_27_1)
	for iter_27_0, iter_27_1 in pairs(arg_27_0.activityShops) do
		if iter_27_1:HasNpcLimit(arg_27_1) then
			arg_27_0:sendNotification(var_0_0.ACTIVITY_SHOP_UPDATED, {
				activityId = iter_27_1.activityId,
				shop = iter_27_1:clone()
			})
		end
	end
end

function var_0_0.setFirstChargeList(arg_28_0, arg_28_1)
	arg_28_0.firstChargeList = arg_28_1

	arg_28_0:sendNotification(var_0_0.FIRST_CHARGE_IDS_UPDATED, Clone(arg_28_1))
end

function var_0_0.getFirstChargeList(arg_29_0)
	return Clone(arg_29_0.firstChargeList)
end

function var_0_0.setChargedList(arg_30_0, arg_30_1)
	arg_30_0.chargeList = arg_30_1

	arg_30_0:sendNotification(var_0_0.CHARGED_LIST_UPDATED, Clone(arg_30_1))
end

function var_0_0.getChargedList(arg_31_0)
	return Clone(arg_31_0.chargeList)
end

local var_0_1 = 3
local var_0_2 = 10

function var_0_0.chargeFailed(arg_32_0, arg_32_1, arg_32_2)
	if not arg_32_0.timers[arg_32_1] then
		pg.UIMgr.GetInstance():LoadingOn()

		arg_32_0.timers[arg_32_1] = Timer.New(function()
			if arg_32_0.timers[arg_32_1].loop == 1 then
				pg.UIMgr.GetInstance():LoadingOff()
			end

			PaySuccess(arg_32_1, arg_32_2)
		end, var_0_1, var_0_2)

		arg_32_0.timers[arg_32_1]:Start()
	end
end

function var_0_0.removeChargeTimer(arg_34_0, arg_34_1)
	if arg_34_0.timers[arg_34_1] then
		pg.UIMgr.GetInstance():LoadingOff()
		arg_34_0.timers[arg_34_1]:Stop()

		arg_34_0.timers[arg_34_1] = nil
	end
end

function var_0_0.addWaitTimer(arg_35_0)
	pg.UIMgr.GetInstance():LoadingOn()

	arg_35_0.waitBiliTimer = Timer.New(function()
		arg_35_0:removeWaitTimer()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			hideNo = true,
			content = i18n("charge_time_out")
		})
	end, 25, 1)

	arg_35_0.waitBiliTimer:Start()
end

function var_0_0.removeWaitTimer(arg_37_0)
	if arg_37_0.waitBiliTimer then
		pg.UIMgr.GetInstance():LoadingOff()
		arg_37_0.waitBiliTimer:Stop()

		arg_37_0.waitBiliTimer = nil
	end
end

function var_0_0.setGuildShop(arg_38_0, arg_38_1)
	assert(isa(arg_38_1, GuildShop), "shop should instance of GuildShop")
	assert(arg_38_0.guildShop == nil, "shop already exist")

	arg_38_0.guildShop = arg_38_1

	arg_38_0:sendNotification(var_0_0.GUILD_SHOP_ADDED, arg_38_0.guildShop)
end

function var_0_0.getGuildShop(arg_39_0)
	return arg_39_0.guildShop
end

function var_0_0.updateGuildShop(arg_40_0, arg_40_1, arg_40_2)
	assert(isa(arg_40_1, GuildShop), "shop should instance of GuildShop")
	assert(arg_40_0.guildShop, "should exist shop")

	arg_40_0.guildShop = arg_40_1

	arg_40_0:sendNotification(var_0_0.GUILD_SHOP_UPDATED, {
		shop = arg_40_0.guildShop,
		reset = arg_40_2
	})
end

function var_0_0.AddShamShop(arg_41_0, arg_41_1)
	arg_41_0.shamShop = arg_41_1

	arg_41_0:sendNotification(var_0_0.SHAM_SHOP_UPDATED, arg_41_1)
end

function var_0_0.updateShamShop(arg_42_0, arg_42_1)
	arg_42_0.shamShop = arg_42_1
end

function var_0_0.getShamShop(arg_43_0)
	return arg_43_0.shamShop
end

function var_0_0.AddFragmentShop(arg_44_0, arg_44_1)
	arg_44_0.fragmentShop = arg_44_1

	arg_44_0:sendNotification(var_0_0.FRAGMENT_SHOP_UPDATED, arg_44_1)
end

function var_0_0.updateFragmentShop(arg_45_0, arg_45_1)
	arg_45_0.fragmentShop = arg_45_1
end

function var_0_0.getFragmentShop(arg_46_0)
	return arg_46_0.fragmentShop
end

function var_0_0.AddMetaShop(arg_47_0, arg_47_1)
	arg_47_0.metaShop = arg_47_1
end

function var_0_0.GetMetaShop(arg_48_0)
	return arg_48_0.metaShop
end

function var_0_0.UpdateMetaShopGoods(arg_49_0, arg_49_1, arg_49_2)
	arg_49_0:GetMetaShop():getGoodsById(arg_49_1):addBuyCount(arg_49_2)
	arg_49_0:sendNotification(var_0_0.META_SHOP_GOODS_UPDATED, {
		goodsId = arg_49_1
	})
end

function var_0_0.SetNewServerShop(arg_50_0, arg_50_1, arg_50_2)
	arg_50_0.newServerShopList[arg_50_1] = arg_50_2
end

function var_0_0.GetNewServerShop(arg_51_0, arg_51_1)
	return arg_51_0.newServerShopList[arg_51_1]
end

function var_0_0.SetMedalShop(arg_52_0, arg_52_1)
	arg_52_0.medalShop = arg_52_1
end

function var_0_0.UpdateMedalShop(arg_53_0, arg_53_1)
	arg_53_0.medalShop = arg_53_1

	arg_53_0:sendNotification(var_0_0.MEDAL_SHOP_UPDATED, arg_53_1)
end

function var_0_0.GetMedalShop(arg_54_0)
	return arg_54_0.medalShop
end

function var_0_0.setQuotaShop(arg_55_0, arg_55_1)
	arg_55_0.quotaShop = arg_55_1
end

function var_0_0.getQuotaShop(arg_56_0)
	return arg_56_0.quotaShop
end

function var_0_0.updateQuotaShop(arg_57_0, arg_57_1, arg_57_2)
	arg_57_0.quotaShop = arg_57_1

	arg_57_0:sendNotification(var_0_0.QUOTA_SHOP_UPDATED, {
		shop = arg_57_0.quotaShop,
		reset = arg_57_2
	})
end

function var_0_0.SetCruiseShop(arg_58_0, arg_58_1)
	arg_58_0.cruiseShop = arg_58_1
end

function var_0_0.UpdateCruiseShop(arg_59_0)
	arg_59_0.cruiseShop = CruiseShop.New(arg_59_0:GetNormalList(), arg_59_0:GetNormalGroupList())

	arg_59_0:sendNotification(var_0_0.CRUISE_SHOP_UPDATED, {
		shop = arg_59_0.cruiseShop
	})
end

function var_0_0.GetCruiseShop(arg_60_0)
	return arg_60_0.cruiseShop
end

function var_0_0.remove(arg_61_0)
	for iter_61_0, iter_61_1 in pairs(arg_61_0.timers) do
		iter_61_1:Stop()
	end

	arg_61_0.timers = nil

	arg_61_0:removeWaitTimer()
end

function var_0_0.ShouldRefreshChargeList(arg_62_0)
	local var_62_0 = arg_62_0:getFirstChargeList()
	local var_62_1 = arg_62_0:getChargedList()
	local var_62_2 = arg_62_0:GetNormalList()
	local var_62_3 = arg_62_0:GetNormalGroupList()

	return not var_62_0 or not var_62_1 or not var_62_2 or not var_62_3 or arg_62_0.refreshChargeList
end

function var_0_0.GetRecommendCommodities(arg_63_0)
	local var_63_0 = arg_63_0:getChargedList()
	local var_63_1 = arg_63_0:GetNormalList()
	local var_63_2 = arg_63_0:GetNormalGroupList()

	if not var_63_0 or not var_63_1 or not var_63_2 then
		return {}
	end

	local var_63_3 = {}

	for iter_63_0, iter_63_1 in ipairs(pg.recommend_shop.all) do
		local var_63_4 = pg.recommend_shop[iter_63_1].time

		if pg.TimeMgr.GetInstance():inTime(var_63_4) then
			local var_63_5 = RecommendCommodity.New({
				id = iter_63_1,
				chargedList = var_63_0,
				normalList = var_63_1,
				normalGroupList = var_63_2
			})

			if var_63_5:CanShow() then
				table.insert(var_63_3, var_63_5)
			end
		end
	end

	table.sort(var_63_3, function(arg_64_0, arg_64_1)
		return arg_64_0:GetOrder() < arg_64_1:GetOrder()
	end)

	return var_63_3
end

function var_0_0.GetGiftCommodity(arg_65_0, arg_65_1, arg_65_2)
	local var_65_0 = Goods.Create({
		shop_id = arg_65_1
	}, arg_65_2)

	if var_65_0:isChargeType() then
		local var_65_1 = ChargeConst.getBuyCount(arg_65_0.chargeList, var_65_0.id)

		var_65_0:updateBuyCount(var_65_1)
	else
		local var_65_2 = ChargeConst.getBuyCount(arg_65_0.normalList, var_65_0.id)

		var_65_0:updateBuyCount(var_65_2)

		local var_65_3 = var_65_0:getConfig("group") or 0

		if var_65_3 > 0 then
			local var_65_4 = ChargeConst.getGroupLimit(arg_65_0.normalGroupList, var_65_3)

			var_65_0:updateGroupCount(var_65_4)
		end
	end

	return var_65_0
end

function var_0_0.GetGroupPayCount(arg_66_0, arg_66_1)
	for iter_66_0, iter_66_1 in ipairs(arg_66_0.normalGroupList) do
		if iter_66_1.shop_id == arg_66_1 then
			return arg_66_0.normalGroupList[iter_66_0].pay_count or 0
		end
	end

	return 0
end

function var_0_0.SpecialBannerBlockCheck(arg_67_0, arg_67_1)
	if not LOCK_SHOP_BANNER_US then
		return true
	end

	local var_67_0, var_67_1 = unpack(getGameset("levellimit_shopbanner"))

	return var_67_0 <= arg_67_1.level or arg_67_0.name ~= "banner_big" or table.contains(var_67_1, arg_67_0.id)
end

function var_0_0.GiftPackageRedDotTip(arg_68_0, arg_68_1, arg_68_2)
	local var_68_0 = {}

	if arg_68_0:ShouldRefreshChargeList() then
		table.insert(var_68_0, function(arg_69_0)
			pg.m02:sendNotification(GAME.GET_CHARGE_LIST, {
				callback = arg_69_0
			})
		end)
	end

	seriesAsync(var_68_0, function()
		local var_70_0 = underscore.any(arg_68_0:GetAllShowGiftPackages(arg_68_2), function(arg_71_0)
			return arg_71_0:isTip()
		end)

		for iter_70_0, iter_70_1 in ipairs(arg_68_1) do
			setActive(iter_70_1, var_70_0)
		end
	end)
end

function var_0_0.GetAllShowGiftPackages(arg_72_0, arg_72_1)
	assert(not arg_72_0:ShouldRefreshChargeList())

	local var_72_0 = {}
	local var_72_1 = RefluxShopView.getAllRefluxPackID()
	local var_72_2 = getProxy(PlayerProxy):getRawData()
	local var_72_3 = pg.pay_data_display

	for iter_72_0, iter_72_1 in pairs(var_72_3.all) do
		if not table.contains(var_72_1, iter_72_1) then
			local var_72_4 = var_72_3[iter_72_1]
			local var_72_5 = var_72_4.extra_service
			local var_72_6 = var_72_4.akashi_pick > 0

			if (arg_72_1 == nil or var_72_6 == arg_72_1) and (var_72_5 == Goods.ITEM_BOX or var_72_5 == Goods.PASS_ITEM) then
				local var_72_7 = Goods.Create({
					shop_id = iter_72_1
				}, Goods.TYPE_CHARGE)

				if arg_72_0:filterLimitTypeGoods(var_72_7, var_72_2) and arg_72_0:IsVaildBattlePass(var_72_7) then
					table.insert(var_72_0, var_72_7)
				end
			end
		end
	end

	for iter_72_2, iter_72_3 in ipairs(pg.shop_template.get_id_list_by_genre[ShopArgs.GiftPackage] or {}) do
		local var_72_8 = ShopConst.GetShopConfig(iter_72_3).akashi_pick > 0

		if (arg_72_1 == nil or var_72_8 == arg_72_1) and not table.contains(var_72_1, iter_72_3) then
			local var_72_9 = Goods.Create({
				shop_id = iter_72_3
			}, Goods.TYPE_GIFT_PACKAGE)

			table.insert(var_72_0, var_72_9)
		end
	end

	for iter_72_4, iter_72_5 in ipairs(pg.shop_template.get_id_list_by_genre[ShopArgs.GiftActPackage] or {}) do
		local var_72_10 = ShopConst.GetShopConfig(iter_72_5).akashi_pick > 0

		if (arg_72_1 == nil or var_72_10 == arg_72_1) and not table.contains(var_72_1, iter_72_5) then
			local var_72_11 = Goods.Create({
				shop_id = iter_72_5
			}, Goods.TYPE_GIFT_PACKAGE_ACT)

			table.insert(var_72_0, var_72_11)
		end
	end

	local var_72_12 = {}
	local var_72_13 = {}

	for iter_72_6, iter_72_7 in ipairs(var_72_0) do
		if iter_72_7:isChargeType() then
			local var_72_14 = ChargeConst.getBuyCount(arg_72_0.chargeList, iter_72_7.id)

			iter_72_7:updateBuyCount(var_72_14)

			if iter_72_7:canPurchase() and iter_72_7:inTime() then
				table.insert(var_72_12, iter_72_7)
			end
		elseif not iter_72_7:isLevelLimit(var_72_2.level, true) then
			local var_72_15 = ChargeConst.getBuyCount(arg_72_0.normalList, iter_72_7.id)

			iter_72_7:updateBuyCount(var_72_15)

			local var_72_16 = iter_72_7:getConfig("group") or 0
			local var_72_17 = false

			if var_72_16 > 0 then
				local var_72_18 = iter_72_7:getConfig("group_limit")
				local var_72_19 = ChargeConst.getGroupLimit(arg_72_0.normalGroupList, var_72_16)

				iter_72_7:updateGroupCount(var_72_19)

				var_72_17 = var_72_18 > 0 and var_72_18 <= var_72_19
			end

			local var_72_20, var_72_21 = pg.TimeMgr.GetInstance():inTime(iter_72_7:getConfig("time"))

			if iter_72_7.id == 69999 then
				warning(PrintTable(iter_72_7:getConfig("time")), iter_72_7.__cname)
				warning(var_72_20, var_72_21, iter_72_7:canPurchase(), var_72_17)
			end

			if var_72_21 then
				table.insert(var_72_13, iter_72_7)
			end

			if var_72_20 and iter_72_7:canPurchase() and not var_72_17 then
				table.insert(var_72_12, iter_72_7)
			end
		end
	end

	return var_72_12, var_72_13
end

function var_0_0.IsVaildBattlePass(arg_73_0, arg_73_1)
	if not arg_73_1:isPassItem() then
		return true
	end

	local var_73_0 = arg_73_1:getConfig("sub_display")[1]
	local var_73_1 = getProxy(ActivityProxy):RawGetActivityById(var_73_0)

	if var_73_1 and not var_73_1:isEnd() then
		return true
	end

	local var_73_2, var_73_3 = PrevPeriodCrusingActivity.StaticExistPrevPeriodCrusingActivity()

	if var_73_2 and var_73_0 == var_73_3 then
		return true
	end

	return false
end

function var_0_0.filterLimitTypeGoods(arg_74_0, arg_74_1, arg_74_2)
	local var_74_0 = arg_74_1:getConfig("limit_type")

	return switch(var_74_0, {
		[3] = function()
			if arg_74_1:getConfig("limit_arg") ~= 0 or arg_74_1:isLevelLimit(arg_74_2.level, true) then
				return false
			end

			local var_75_0
			local var_75_1
			local var_75_2

			for iter_75_0, iter_75_1 in ipairs(arg_74_1:getSameLimitGroupTecGoods()) do
				if iter_75_1:getConfig("limit_arg") == 1 then
					var_75_1 = iter_75_1
				elseif iter_75_1:getConfig("limit_arg") == 2 then
					var_75_0 = iter_75_1
				elseif iter_75_1:getConfig("limit_arg") == 3 then
					var_75_2 = iter_75_1
				end
			end

			local var_75_3 = ChargeConst.getBuyCount(arg_74_0.chargeList, var_75_0.id)
			local var_75_4 = ChargeConst.getBuyCount(arg_74_0.chargeList, var_75_1.id)
			local var_75_5 = ChargeConst.getBuyCount(arg_74_0.chargeList, var_75_2.id)

			if var_75_4 > 0 then
				return false
			elseif var_75_3 > 0 and var_75_5 > 0 then
				return false
			else
				return true
			end
		end,
		[5] = function()
			if arg_74_1:getConfig("limit_arg") ~= 0 or arg_74_1:isLevelLimit(arg_74_2.level, true) then
				return false
			end

			for iter_76_0, iter_76_1 in ipairs(arg_74_1:getSameLimitGroupTecGoods()) do
				if iter_76_1:getConfig("limit_arg") ~= 0 and ChargeConst.getBuyCount(arg_74_0.chargeList, iter_76_1.id) > 0 then
					return false
				end
			end

			return true
		end
	}, function()
		return true
	end)
end

function var_0_0.CanPurchasedByCharge(arg_78_0, arg_78_1)
	local var_78_0 = pg.pay_data_display.get_id_list_by_extra_service[Goods.NON_MAIL] or {}

	for iter_78_0, iter_78_1 in ipairs(var_78_0) do
		local var_78_1 = pg.pay_data_display[iter_78_1].extra_service_item

		if type(var_78_1) == "string" then
			var_78_1 = {}
		end

		for iter_78_2, iter_78_3 in ipairs(var_78_1) do
			local var_78_2 = iter_78_3[1]
			local var_78_3 = iter_78_3[2]
			local var_78_4 = iter_78_3[3]

			if var_78_2 == DROP_TYPE_SKIN and var_78_3 == arg_78_1 then
				return true, iter_78_1
			end
		end
	end

	return false
end

function var_0_0.IsSkinTypeCharge(arg_79_0, arg_79_1)
	local var_79_0 = pg.pay_data_display[arg_79_1]

	assert(var_79_0, "pay_data_display" .. arg_79_1)

	local var_79_1 = var_79_0.extra_service_item

	if type(var_79_1) == "string" then
		var_79_1 = {}
	end

	for iter_79_0, iter_79_1 in ipairs(var_79_1) do
		local var_79_2 = iter_79_1[1]
		local var_79_3 = iter_79_1[2]
		local var_79_4 = iter_79_1[3]

		if var_79_2 == DROP_TYPE_SKIN then
			return true, var_79_3
		end
	end

	return false
end

return var_0_0
