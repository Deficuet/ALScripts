local var_0_0 = class("ActivityCommodity", import(".BaseCommodity"))

function var_0_0.bindConfigTable(arg_1_0)
	return pg.activity_shop_template
end

function var_0_0.CheckCntLimit(arg_2_0)
	if arg_2_0:getConfig("num_limit") == 0 then
		return true
	end

	return arg_2_0:GetPurchasableCnt() > 0
end

function var_0_0.ShouldShow(arg_3_0)
	local var_3_0 = arg_3_0:getConfig("limit_args")

	if type(var_3_0) ~= "table" then
		return true
	end

	for iter_3_0, iter_3_1 in ipairs(var_3_0) do
		if iter_3_1[1] == ShopArgs.LIMIT_ARGS_NPC and getProxy(BayProxy):getActivityNPCShipByActId(iter_3_1[2]) ~= nil ~= (iter_3_1[3] == ShopArgs.NPC_REQUIRED) then
			return false
		end
	end

	return true
end

function var_0_0.CheckArgLimit(arg_4_0)
	local var_4_0 = arg_4_0:getConfig("limit_args")

	if not var_4_0 or var_4_0 == "" or #var_4_0 == 0 then
		return true
	end

	local var_4_1 = false

	for iter_4_0, iter_4_1 in ipairs(var_4_0) do
		local var_4_2 = iter_4_1[1]
		local var_4_3 = iter_4_1[2]
		local var_4_4 = iter_4_1[3]

		if (var_4_2 == ShopArgs.LIMIT_ARGS_META_SHIP_EXISTENCE or var_4_2 == ShopArgs.LIMIT_ARGS_TRAN_ITEM_WHEN_FULL) and (var_4_4 or 1) == 1 then
			var_4_1 = getProxy(BayProxy):getMetaShipByGroupId(var_4_3) ~= nil

			if not var_4_1 then
				return var_4_1, var_4_2, i18n("meta_shop_exchange_limit"), var_4_3
			end
		elseif var_4_2 == ShopArgs.LIMIT_ARGS_SALE_START_TIME then
			var_4_1 = pg.TimeMgr.GetInstance():passTime(var_4_3)

			if not var_4_1 then
				return var_4_1, var_4_2, i18n("meta_shop_exchange_limit_2"), var_4_3
			end
		elseif var_4_2 == ShopArgs.LIMIT_ARGS_UNIQUE_SHIP then
			var_4_1 = getProxy(BayProxy):findShipByGroup(var_4_3) == nil

			if not var_4_1 then
				return var_4_1, var_4_2, i18n("quota_shop_good_limit"), var_4_3
			end
		elseif var_4_2 == ShopArgs.LIMIT_ARGS_NPC then
			var_4_1 = arg_4_0:ShouldShow()

			if not var_4_1 then
				return false, var_4_2, nil, var_4_3
			end
		elseif var_4_2 == "pass" then
			local var_4_5 = getProxy(ChapterProxy):getChapterById(var_4_3)

			var_4_1 = var_4_5 and var_4_5:isClear()

			if not var_4_1 then
				return var_4_1, var_4_2, var_4_4, var_4_3
			end
		end
	end

	return var_4_1
end

local function var_0_1(arg_5_0, arg_5_1)
	local var_5_0 = getProxy(BayProxy):getMetaShipByGroupId(arg_5_1)

	if var_5_0 then
		local var_5_1 = var_5_0:getMetaCharacter():getSpecialMaterialInfoToMaxStar()
		local var_5_2 = getProxy(BagProxy):getItemCountById(var_5_1.itemID)

		return math.max(var_5_1.count - var_5_2, 0)
	else
		return arg_5_0:getConfig("num_limit") - arg_5_0.buyCount
	end

	return 0
end

function var_0_0.GetTranCntWhenFull(arg_6_0, arg_6_1)
	local var_6_0 = arg_6_0:getConfig("limit_args")
	local var_6_1 = 0
	local var_6_2

	if not var_6_0 or var_6_0 == "" or #var_6_0 == 0 then
		-- block empty
	else
		for iter_6_0, iter_6_1 in ipairs(var_6_0) do
			local var_6_3 = iter_6_1[1]
			local var_6_4 = iter_6_1[2]
			local var_6_5 = iter_6_1[3]
			local var_6_6 = iter_6_1[4]

			if var_6_3 == ShopArgs.LIMIT_ARGS_TRAN_ITEM_WHEN_FULL then
				local var_6_7 = var_0_1(arg_6_0, var_6_4) - arg_6_1

				if var_6_7 < 0 then
					var_6_1 = math.abs(var_6_7)
					var_6_2 = Drop.Create(var_6_6)
				end
			end
		end
	end

	return var_6_1, var_6_2
end

function var_0_0.CheckTimeLimit(arg_7_0)
	local var_7_0 = false
	local var_7_1 = false
	local var_7_2 = false
	local var_7_3 = arg_7_0:getConfig("commodity_type")
	local var_7_4 = arg_7_0:getConfig("commodity_id")

	if var_7_4 == 0 then
		-- block empty
	else
		local var_7_5 = Item.getConfigData(var_7_4)

		if var_7_3 == DROP_TYPE_VITEM and var_7_5.virtual_type == 22 then
			var_7_0 = true
			var_7_2 = true

			local var_7_6 = getProxy(ActivityProxy):getActivityById(var_7_5.link_id)

			if var_7_6 and not var_7_6:isEnd() then
				var_7_1 = true
			end
		elseif var_7_3 == DROP_TYPE_ITEM and var_7_5.time_limit == 1 then
			var_7_0 = false
			var_7_1 = true
		end
	end

	return var_7_0, var_7_1, var_7_2
end

function var_0_0.canPurchase(arg_8_0)
	local var_8_0, var_8_1, var_8_2 = arg_8_0:CheckCntLimit()
	local var_8_3, var_8_4, var_8_5 = arg_8_0:CheckArgLimit()

	if not var_8_0 then
		return false, var_8_1, var_8_2
	end

	if not var_8_3 then
		return false, var_8_4, var_8_5
	end

	return true
end

function var_0_0.getSkinId(arg_9_0)
	if arg_9_0:getConfig("commodity_type") == DROP_TYPE_SKIN then
		return arg_9_0:getConfig("commodity_id")
	end

	return nil
end

function var_0_0.checkCommodityType(arg_10_0, arg_10_1)
	return arg_10_0:getConfig("commodity_type") == arg_10_1
end

function var_0_0.GetPurchasableCnt(arg_11_0)
	local var_11_0 = arg_11_0:getConfig("commodity_type")
	local var_11_1 = arg_11_0:getConfig("commodity_id")

	if var_11_0 == DROP_TYPE_SKIN then
		return getProxy(ShipSkinProxy):hasSkin(var_11_1) and 0 or 1
	elseif var_11_0 == DROP_TYPE_FURNITURE then
		local var_11_2 = getProxy(DormProxy):getRawData():GetOwnFurnitureCount(var_11_1)
		local var_11_3 = pg.furniture_data_template[var_11_1]

		return math.min(var_11_3.count - var_11_2, arg_11_0:getConfig("num_limit") - arg_11_0.buyCount)
	else
		local var_11_4 = arg_11_0:getConfig("limit_args")
		local var_11_5

		if type(var_11_4) == "table" then
			var_11_5 = _.detect(var_11_4, function(arg_12_0)
				return arg_12_0[1] == ShopArgs.LIMIT_ARGS_META_SHIP_EXISTENCE
			end)
		end

		if var_11_5 then
			return var_0_1(arg_11_0, var_11_5[2])
		else
			return arg_11_0:getConfig("num_limit") - arg_11_0.buyCount
		end
	end
end

function var_0_0.GetConsume(arg_13_0)
	return Drop.New({
		type = arg_13_0:getConfig("resource_category"),
		id = arg_13_0:getConfig("resource_type"),
		count = arg_13_0:getConfig("resource_num")
	})
end

function var_0_0.Selectable(arg_14_0)
	return false
end

function var_0_0.getDropInfo(arg_15_0)
	local var_15_0 = arg_15_0:getConfig("commodity_id")

	if not var_15_0 or var_15_0 == 0 then
		var_15_0 = arg_15_0:getConfig("commodity_id_list")[1]
	end

	return Drop.New({
		type = arg_15_0:getConfig("commodity_type"),
		id = var_15_0,
		count = arg_15_0:getConfig("num")
	})
end

function var_0_0.GetDropList(arg_16_0)
	local var_16_0 = {}

	table.insert(var_16_0, arg_16_0:getDropInfo())

	return var_16_0
end

return var_0_0
