local var_0_0 = class("BayProxy", import(".NetProxy"))

var_0_0.SHIP_ADDED = "ship added"
var_0_0.SHIP_REMOVED = "ship removed"
var_0_0.SHIP_UPDATED = "ship updated"
var_0_0.ACTIVITY_NPC_UPDATED = "BayProxy ACTIVITY_NPC_UPDATED"
var_0_0.SHIP_EQUIPMENT_ADDED = "ship equipment added"
var_0_0.SHIP_EQUIPMENT_REMOVED = "ship equipment removed"

function var_0_0.register(arg_1_0)
	arg_1_0:on(12001, function(arg_2_0)
		arg_1_0.data = {}
		arg_1_0.activityNPCShipIds = {}
		arg_1_0.metaShipIDList = {}
		arg_1_0.equipCountDic = {}
		arg_1_0.equipSkinCountDic = {}

		for iter_2_0, iter_2_1 in ipairs(arg_2_0.shiplist) do
			local var_2_0 = Ship.New(iter_2_1)

			var_2_0:display("loaded")

			arg_1_0.shipHighestLevel = math.max(arg_1_0.shipHighestLevel, var_2_0.level)

			if var_2_0:getConfigTable() then
				arg_1_0.data[var_2_0.id] = var_2_0

				if var_2_0:isActivityNpc() then
					table.insert(arg_1_0.activityNPCShipIds, var_2_0.id)
				elseif var_2_0:isMetaShip() and not table.contains(arg_1_0.metaShipIDList, var_2_0.id) then
					table.insert(arg_1_0.metaShipIDList, var_2_0.id)
				end

				var_0_0.recordShipLevelVertify(var_2_0)
				arg_1_0:UpdateShipEquipAndSkinCount(var_2_0, true)
			else
				warning("不存在的角色: " .. var_2_0.id)
			end
		end

		arg_1_0:ClearChangeSkinAsmr()
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("isActivityNpc")
	end)
	arg_1_0:on(12031, function(arg_3_0)
		arg_1_0.energyRecoverTime = arg_3_0.energy_auto_increase_time + Ship.ENERGY_RECOVER_TIME

		local var_3_0 = arg_1_0.energyRecoverTime - pg.TimeMgr.GetInstance():GetServerTime()

		arg_1_0:addEnergyListener(var_3_0)
	end)
	arg_1_0:on(12010, function(arg_4_0)
		for iter_4_0, iter_4_1 in ipairs(arg_4_0.ship_list) do
			local var_4_0 = Ship.New(iter_4_1)

			var_4_0:display("loaded")

			arg_1_0.shipHighestLevel = math.max(arg_1_0.shipHighestLevel, var_4_0.level)

			if var_4_0:getConfigTable() then
				arg_1_0.data[var_4_0.id] = var_4_0

				if var_4_0:isActivityNpc() then
					table.insert(arg_1_0.activityNPCShipIds, var_4_0.id)
				elseif var_4_0:isMetaShip() and not table.contains(arg_1_0.metaShipIDList, var_4_0.id) then
					table.insert(arg_1_0.metaShipIDList, var_4_0.id)
				end

				var_0_0.recordShipLevelVertify(var_4_0)
				arg_1_0:UpdateShipEquipAndSkinCount(var_4_0, true)
			else
				warning("不存在的角色: " .. var_4_0.id)
			end
		end

		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("isActivityNpc")
	end)
	arg_1_0:on(12042, function(arg_5_0)
		local var_5_0 = getProxy(PlayerProxy):getInited()
		local var_5_1 = 0

		arg_1_0.newShipList = {}

		for iter_5_0, iter_5_1 in ipairs(arg_5_0.ship_list) do
			local var_5_2 = Ship.New(iter_5_1)

			if var_5_2:getConfigTable() and var_5_2.id > 0 then
				arg_1_0:addShip(var_5_2, false)

				if var_5_0 then
					var_5_1 = var_5_1 + 1
				end

				arg_1_0.newShipList[#arg_1_0.newShipList + 1] = var_5_2
			else
				warning("不存在的角色: " .. var_5_2.id)
			end
		end

		if var_5_1 > 0 then
			arg_1_0:countShip(var_5_1)
		end

		arg_1_0.metaTransItemMap = {}
	end)

	local var_1_0 = getProxy(PlayerProxy)

	arg_1_0:on(12019, function(arg_6_0)
		local var_6_0 = var_1_0:getData()
		local var_6_1 = arg_1_0:getShipById(var_6_0.character)

		var_6_1:setLikability(arg_6_0.intimacy)
		arg_1_0:updateShip(var_6_1)
	end)

	arg_1_0.shipHighestLevel = 0
end

function var_0_0.recoverAllShipEnergy(arg_7_0)
	local var_7_0 = pg.energy_template[3].upper_bound - 1
	local var_7_1 = pg.energy_template[4].upper_bound
	local var_7_2 = {}
	local var_7_3 = getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING)

	table.insertto(var_7_3, getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING_2))
	table.Foreach(var_7_3, function(arg_8_0, arg_8_1)
		if arg_8_1 and not arg_8_1:isEnd() then
			local var_8_0 = arg_8_1:GetEnergyRecoverAddition()

			_.each(arg_8_1:getData1List(), function(arg_9_0)
				var_7_2[arg_9_0] = (var_7_2[arg_9_0] or 0) + var_8_0
			end)
		end
	end)

	local var_7_4 = getProxy(DormProxy):getRawData()

	for iter_7_0, iter_7_1 in pairs(arg_7_0.data) do
		local var_7_5 = iter_7_1:getRecoverEnergyPoint()
		local var_7_6 = 0
		local var_7_7 = var_7_0
		local var_7_8, var_7_9 = var_7_4:InBackYard(iter_7_1.id)

		if var_7_8 then
			if var_7_9 == DormShip.FLOOR_1 then
				var_7_6 = var_7_6 + Ship.BACKYARD_1F_ENERGY_ADDITION
			elseif var_7_9 == DormShip.FLOOR_2 then
				var_7_6 = var_7_6 + Ship.BACKYARD_2F_ENERGY_ADDITION
			end

			for iter_7_2, iter_7_3 in ipairs(BuffHelper.GetBackYardEnergyBuffs()) do
				var_7_6 = var_7_6 + tonumber(iter_7_3:getConfig("benefit_effect"))
			end

			var_7_7 = var_7_1
		end

		if var_7_2[iter_7_1.id] then
			var_7_6 = var_7_6 + var_7_2[iter_7_1.id]
			var_7_7 = var_7_1
		end

		local var_7_10 = math.max(math.min(var_7_5, var_7_7 - iter_7_1:getEnergy()), 0)
		local var_7_11 = math.min(iter_7_1:getEnergy() + var_7_10 + var_7_6, var_7_1)

		iter_7_1:setEnergy(var_7_11)
		arg_7_0:updateShip(iter_7_1)
	end
end

function var_0_0.addEnergyListener(arg_10_0, arg_10_1)
	if arg_10_1 <= 0 then
		arg_10_0:recoverAllShipEnergy()
		arg_10_0:addEnergyListener(Ship.ENERGY_RECOVER_TIME)

		return
	end

	if arg_10_0.energyTimer then
		arg_10_0.energyTimer:Stop()

		arg_10_0.energyTimer = nil
	end

	arg_10_0.energyTimer = Timer.New(function()
		arg_10_0:recoverAllShipEnergy()
		arg_10_0:addEnergyListener(Ship.ENERGY_RECOVER_TIME)
	end, arg_10_1, 1)

	arg_10_0.energyTimer:Start()
end

function var_0_0.remove(arg_12_0)
	if arg_12_0.energyTimer then
		arg_12_0.energyTimer:Stop()

		arg_12_0.energyTimer = nil
	end
end

function var_0_0.recordShipLevelVertify(arg_13_0)
	if arg_13_0 then
		ys.BattleShipLevelVertify[arg_13_0.id] = var_0_0.generateLevelVertify(arg_13_0.level)
	end
end

function var_0_0.checkShiplevelVertify(arg_14_0)
	if var_0_0.generateLevelVertify(arg_14_0.level) == ys.BattleShipLevelVertify[arg_14_0.id] then
		return true
	else
		return false
	end
end

function var_0_0.generateLevelVertify(arg_15_0)
	return (arg_15_0 + 1114) * 824
end

function var_0_0.addShip(arg_16_0, arg_16_1, arg_16_2)
	assert(isa(arg_16_1, Ship), "should be an instance of Ship")
	assert(arg_16_0.data[arg_16_1.id] == nil, "ship already exist, use updateShip() instead")

	arg_16_0.data[arg_16_1.id] = arg_16_1

	var_0_0.recordShipLevelVertify(arg_16_1)
	arg_16_0:UpdateShipEquipAndSkinCount(arg_16_1, true)

	arg_16_2 = defaultValue(arg_16_2, true)

	if arg_16_2 then
		arg_16_0:countShip()
	end

	arg_16_0.shipHighestLevel = math.max(arg_16_0.shipHighestLevel, arg_16_1.level)

	if arg_16_1:isActivityNpc() then
		table.insert(arg_16_0.activityNPCShipIds, arg_16_1.id)
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("isActivityNpc")
	else
		if arg_16_1:isMetaShip() and not table.contains(arg_16_0.metaShipIDList, arg_16_1.id) then
			table.insert(arg_16_0.metaShipIDList, arg_16_1.id)
			getProxy(MetaCharacterProxy):requestMetaTacticsInfo({
				arg_16_1.id
			})
		end

		local var_16_0 = getProxy(CollectionProxy)

		if var_16_0 then
			var_16_0:flushCollection(arg_16_1)
		end
	end

	if getProxy(PlayerProxy):getInited() then
		arg_16_0:sendNotification(var_0_0.SHIP_ADDED, arg_16_1:clone())

		if arg_16_1:isActivityNpc() then
			arg_16_0:NotifyActivityNpcUpdated(arg_16_1.activityNpc)
		end
	end
end

function var_0_0.countShip(arg_17_0, arg_17_1)
	local var_17_0 = getProxy(PlayerProxy)
	local var_17_1 = var_17_0:getData()

	var_17_1:increaseShipCount(arg_17_1)
	var_17_0:updatePlayer(var_17_1)
end

function var_0_0.getNewShip(arg_18_0, arg_18_1)
	local var_18_0 = arg_18_0.newShipList or {}

	if arg_18_1 then
		arg_18_0.newShipList = nil
	end

	return var_18_0
end

function var_0_0.getMetaTransItemMap(arg_19_0, arg_19_1)
	local var_19_0

	if arg_19_0.metaTransItemMap and arg_19_0.metaTransItemMap[arg_19_1] and #arg_19_0.metaTransItemMap[arg_19_1] > 0 then
		var_19_0 = arg_19_0.metaTransItemMap[arg_19_1][1]

		table.remove(arg_19_0.metaTransItemMap[arg_19_1], 1)
	end

	return var_19_0
end

function var_0_0.addMetaTransItemMap(arg_20_0, arg_20_1, arg_20_2)
	if not arg_20_0.metaTransItemMap then
		arg_20_0.metaTransItemMap = {}
	end

	if not arg_20_0.metaTransItemMap[arg_20_1] then
		arg_20_0.metaTransItemMap[arg_20_1] = {}
	end

	table.insert(arg_20_0.metaTransItemMap[arg_20_1], arg_20_2)
end

function var_0_0.getShipsByFleet(arg_21_0, arg_21_1)
	assert(isa(arg_21_1, Fleet), "should be an instance of Fleet")

	local var_21_0 = {}

	for iter_21_0, iter_21_1 in ipairs(arg_21_1:getShipIds()) do
		table.insert(var_21_0, arg_21_0.data[iter_21_1])
	end

	return var_21_0
end

function var_0_0.getSortShipsByFleet(arg_22_0, arg_22_1)
	assert(isa(arg_22_1, Fleet), "should be an instance of Fleet")

	local var_22_0 = {}

	for iter_22_0, iter_22_1 in ipairs(arg_22_1.mainShips) do
		table.insert(var_22_0, arg_22_0.data[iter_22_1])
	end

	for iter_22_2, iter_22_3 in ipairs(arg_22_1.vanguardShips) do
		table.insert(var_22_0, arg_22_0.data[iter_22_3])
	end

	for iter_22_4, iter_22_5 in ipairs(arg_22_1.subShips) do
		table.insert(var_22_0, arg_22_0.data[iter_22_5])
	end

	return var_22_0
end

function var_0_0.getShipByTeam(arg_23_0, arg_23_1, arg_23_2)
	assert(isa(arg_23_1, Fleet), "should be an instance of Fleet")

	local var_23_0 = {}

	if arg_23_2 == TeamType.Vanguard then
		for iter_23_0, iter_23_1 in ipairs(arg_23_1.vanguardShips) do
			table.insert(var_23_0, arg_23_0.data[iter_23_1])
		end
	elseif arg_23_2 == TeamType.Main then
		for iter_23_2, iter_23_3 in ipairs(arg_23_1.mainShips) do
			table.insert(var_23_0, arg_23_0.data[iter_23_3])
		end
	elseif arg_23_2 == TeamType.Submarine then
		for iter_23_4, iter_23_5 in ipairs(arg_23_1.subShips) do
			table.insert(var_23_0, arg_23_0.data[iter_23_5])
		end
	end

	return Clone(var_23_0)
end

function var_0_0.getShipsByTypes(arg_24_0, arg_24_1)
	local var_24_0 = {}

	for iter_24_0, iter_24_1 in pairs(arg_24_0.data) do
		if table.contains(arg_24_1, iter_24_1:getShipType()) then
			table.insert(var_24_0, iter_24_1)
		end
	end

	return var_24_0
end

function var_0_0.getShipsByStatus(arg_25_0, arg_25_1)
	local var_25_0 = {}

	for iter_25_0, iter_25_1 in pairs(arg_25_0.data) do
		if iter_25_1.status == arg_25_1 then
			table.insert(var_25_0, iter_25_1)
		end
	end

	return var_25_0
end

function var_0_0.getShipsByTeamType(arg_26_0, arg_26_1)
	local var_26_0 = {}

	for iter_26_0, iter_26_1 in pairs(arg_26_0.data) do
		if iter_26_1:getTeamType() == arg_26_1 then
			table.insert(var_26_0, iter_26_1)
		end
	end

	return var_26_0
end

function var_0_0.getConfigShipCount(arg_27_0, arg_27_1)
	local var_27_0 = 0

	for iter_27_0, iter_27_1 in pairs(arg_27_0.data) do
		if iter_27_1.configId == arg_27_1 then
			var_27_0 = var_27_0 + 1
		end
	end

	return var_27_0
end

function var_0_0.getConfigShips(arg_28_0, arg_28_1)
	local var_28_0 = {}

	for iter_28_0, iter_28_1 in pairs(arg_28_0.data) do
		if iter_28_1.configId == arg_28_1 then
			table.insert(var_28_0, iter_28_1)
		end
	end

	return var_28_0
end

function var_0_0.getShips(arg_29_0)
	local var_29_0 = {}

	for iter_29_0, iter_29_1 in pairs(arg_29_0.data) do
		table.insert(var_29_0, iter_29_1)
	end

	return var_29_0
end

function var_0_0.getShipList(arg_30_0, arg_30_1)
	return underscore.map(arg_30_1, function(arg_31_0)
		return arg_30_0.data[arg_31_0] or false
	end)
end

function var_0_0.getRawShipCount(arg_32_0)
	local var_32_0 = 0

	for iter_32_0, iter_32_1 in pairs(arg_32_0.data) do
		var_32_0 = var_32_0 + 1
	end

	return var_32_0
end

function var_0_0.getShipCount(arg_33_0)
	local var_33_0 = {}

	for iter_33_0, iter_33_1 in ipairs(getGameset("unoccupied_ship_nationality")[2]) do
		var_33_0[iter_33_1] = true
	end

	local var_33_1 = 0
	local var_33_2 = 0

	for iter_33_2, iter_33_3 in pairs(arg_33_0.data) do
		if var_33_0[iter_33_3:getNation()] then
			var_33_2 = var_33_2 + 1
		else
			var_33_1 = var_33_1 + 1
		end
	end

	return var_33_1, var_33_2
end

function var_0_0.getShipById(arg_34_0, arg_34_1)
	if arg_34_0.data[arg_34_1] ~= nil then
		return arg_34_0.data[arg_34_1]:clone()
	end
end

function var_0_0.RawGetShipById(arg_35_0, arg_35_1)
	return arg_35_0.data[arg_35_1]
end

function var_0_0.NotifyActivityNpcUpdated(arg_36_0, arg_36_1)
	arg_36_0:sendNotification(var_0_0.ACTIVITY_NPC_UPDATED, arg_36_1)
	getProxy(ShopsProxy):RefreshNpcActivityShops(arg_36_1)
end

function var_0_0.getActivityNPCShipByActId(arg_37_0, arg_37_1)
	for iter_37_0, iter_37_1 in ipairs(arg_37_0.activityNPCShipIds) do
		if arg_37_0.data[iter_37_1].activityNpc == arg_37_1 then
			return iter_37_1
		end
	end
end

function var_0_0.getMetaShipByGroupId(arg_38_0, arg_38_1)
	for iter_38_0, iter_38_1 in pairs(arg_38_0.data) do
		if iter_38_1:isMetaShip() and iter_38_1.metaCharacter.id == arg_38_1 then
			return iter_38_1
		end
	end
end

function var_0_0.getMetaShipIDList(arg_39_0)
	return arg_39_0.metaShipIDList
end

function var_0_0.updateShip(arg_40_0, arg_40_1)
	if arg_40_1.isNpc then
		return
	end

	assert(isa(arg_40_1, Ship), "should be an instance of Ship")
	assert(arg_40_0.data[arg_40_1.id] ~= nil, "ship should exist")

	if arg_40_1.level > arg_40_0.shipHighestLevel then
		arg_40_0.shipHighestLevel = arg_40_1.level

		pg.TrackerMgr.GetInstance():Tracking(TRACKING_SHIP_HIGHEST_LEVEL, arg_40_0.shipHighestLevel)
	end

	local var_40_0 = arg_40_0.data[arg_40_1.id]

	arg_40_0:UpdateShipEquipAndSkinCount(var_40_0, false)

	arg_40_0.data[arg_40_1.id] = arg_40_1

	var_0_0.recordShipLevelVertify(arg_40_1)
	arg_40_0:UpdateShipEquipAndSkinCount(arg_40_1, true)

	if var_40_0:isActivityNpc() and not arg_40_1:isActivityNpc() then
		table.removebyvalue(arg_40_0.activityNPCShipIds, arg_40_1.id)
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("isActivityNpc")
	end

	if var_40_0.level < arg_40_1.level then
		pg.TrackerMgr.GetInstance():Tracking(TRACKING_SHIP_LEVEL_UP, arg_40_1.level - var_40_0.level)
	end

	if var_40_0:getStar() < arg_40_1:getStar() or var_40_0.intimacy < arg_40_1.intimacy or var_40_0.level < arg_40_1.level or not var_40_0.propose and arg_40_1.propose then
		local var_40_1 = getProxy(CollectionProxy)

		if var_40_1 and not arg_40_1:isActivityNpc() then
			var_40_1:flushCollection(arg_40_1)
		end
	end

	arg_40_0:sendNotification(var_0_0.SHIP_UPDATED, arg_40_1:clone())

	if var_40_0.activityNpc ~= arg_40_1.activityNpc then
		if var_40_0:isActivityNpc() then
			arg_40_0:NotifyActivityNpcUpdated(var_40_0.activityNpc)
		end

		if arg_40_1:isActivityNpc() then
			arg_40_0:NotifyActivityNpcUpdated(arg_40_1.activityNpc)
		end
	end
end

function var_0_0.removeShip(arg_41_0, arg_41_1)
	assert(isa(arg_41_1, Ship), "should be an instance of Ship")
	arg_41_0:removeShipById(arg_41_1.id)
end

function var_0_0.getEquipment2ByflagShip(arg_42_0)
	local var_42_0 = getProxy(PlayerProxy):getData()
	local var_42_1 = arg_42_0:getShipById(var_42_0.character)

	assert(var_42_1, "ship is nil")

	return var_42_1:getEquip(2)
end

function var_0_0.removeShipById(arg_43_0, arg_43_1)
	local var_43_0 = arg_43_0.data[arg_43_1]

	assert(var_43_0 ~= nil, "ship should exist")

	if var_43_0:isActivityNpc() then
		table.removebyvalue(arg_43_0.activityNPCShipIds, var_43_0.id)
		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("isActivityNpc")
	end

	arg_43_0.data[var_43_0.id] = nil

	var_43_0:display("removed")
	arg_43_0:UpdateShipEquipAndSkinCount(var_43_0, false)
	arg_43_0:sendNotification(var_0_0.SHIP_REMOVED, var_43_0)

	if var_43_0:isActivityNpc() then
		arg_43_0:NotifyActivityNpcUpdated(var_43_0.activityNpc)
	end
end

function var_0_0.findShipByGroup(arg_44_0, arg_44_1)
	for iter_44_0, iter_44_1 in pairs(arg_44_0.data) do
		if iter_44_1.groupId == arg_44_1 then
			return iter_44_1
		end
	end

	return nil
end

function var_0_0.findShipsByGroup(arg_45_0, arg_45_1)
	local var_45_0 = {}

	for iter_45_0, iter_45_1 in pairs(arg_45_0.data) do
		if iter_45_1.groupId == arg_45_1 then
			table.insert(var_45_0, iter_45_1)
		end
	end

	return var_45_0
end

function var_0_0.ExistGroupShip(arg_46_0, arg_46_1)
	for iter_46_0, iter_46_1 in pairs(arg_46_0.data) do
		if iter_46_1.groupId == arg_46_1 then
			return true
		end
	end

	return false
end

function var_0_0._ExistGroupShip(arg_47_0, arg_47_1, arg_47_2, arg_47_3)
	local function var_47_0(arg_48_0)
		if arg_47_2 then
			return arg_48_0:isRemoulded()
		else
			return true
		end
	end

	local function var_47_1(arg_49_0)
		if arg_47_3 then
			return arg_49_0.propose
		else
			return true
		end
	end

	for iter_47_0, iter_47_1 in pairs(arg_47_0.data) do
		if iter_47_1.groupId == arg_47_1 and var_47_0(iter_47_1) and var_47_1(iter_47_1) then
			return true
		end
	end

	return false
end

function var_0_0.getSameGroupShipCount(arg_50_0, arg_50_1)
	local var_50_0 = 0

	for iter_50_0, iter_50_1 in pairs(arg_50_0.data) do
		if iter_50_1.groupId == arg_50_1 then
			var_50_0 = var_50_0 + 1
		end
	end

	return var_50_0
end

function var_0_0.getUpgradeShips(arg_51_0, arg_51_1)
	local var_51_0 = arg_51_1:getConfig("rarity")
	local var_51_1 = arg_51_1.groupId
	local var_51_2 = {}

	for iter_51_0, iter_51_1 in pairs(arg_51_0.data) do
		if iter_51_1.groupId == var_51_1 or iter_51_1:isTestShip() and iter_51_1:canUseTestShip(var_51_0) then
			table.insert(var_51_2, iter_51_1)
		end
	end

	return var_51_2
end

function var_0_0.getBayPower(arg_52_0)
	local var_52_0 = {}
	local var_52_1 = 0

	for iter_52_0, iter_52_1 in pairs(arg_52_0.data) do
		local var_52_2 = iter_52_1.configId
		local var_52_3 = iter_52_1:getShipCombatPower()

		if ShipGroup.GetGroupConfig(iter_52_1:getGroupId()).handbook_type ~= 1 and (not var_52_0[var_52_2] or var_52_3 > var_52_0[var_52_2]) then
			var_52_1 = var_52_1 - defaultValue(var_52_0[var_52_2], 0)
			var_52_0[var_52_2] = var_52_3
			var_52_1 = var_52_1 + var_52_3
		end
	end

	return var_52_1
end

function var_0_0.GetBayPowerRootedAsyn(arg_53_0, arg_53_1)
	local var_53_0

	var_53_0 = coroutine.wrap(function()
		local var_54_0 = {}
		local var_54_1 = 0
		local var_54_2 = 0

		for iter_54_0, iter_54_1 in pairs(arg_53_0.data) do
			local var_54_3 = iter_54_1.configId
			local var_54_4 = iter_54_1:getShipCombatPower()

			if ShipGroup.GetGroupConfig(iter_54_1:getGroupId()).handbook_type ~= 1 and (not var_54_0[var_54_3] or var_54_4 > var_54_0[var_54_3]) then
				var_54_1 = var_54_1 - defaultValue(var_54_0[var_54_3], 0)
				var_54_0[var_54_3] = var_54_4
				var_54_1 = var_54_1 + var_54_4
			end

			var_54_2 = var_54_2 + 1

			if var_54_2 == 1 or var_54_2 % 50 == 0 then
				onNextTick(var_53_0)
				coroutine.yield()
			end
		end

		arg_53_1(var_54_1^0.667)
	end)

	var_53_0()
end

function var_0_0.getBayPowerRooted(arg_55_0)
	return arg_55_0:getBayPower()^0.667
end

function var_0_0.getEquipsInShips(arg_56_0, arg_56_1)
	local var_56_0 = {}

	for iter_56_0, iter_56_1 in pairs(arg_56_0.data) do
		for iter_56_2, iter_56_3 in pairs(iter_56_1.equipments) do
			if iter_56_3 and (not arg_56_1 or arg_56_1(iter_56_3, iter_56_1.id)) then
				table.insert(var_56_0, setmetatable({
					shipId = iter_56_1.id,
					shipPos = iter_56_2
				}, {
					__index = iter_56_3
				}))
			end
		end
	end

	return var_56_0
end

function var_0_0.UpdateShipEquipAndSkinCount(arg_57_0, arg_57_1, arg_57_2)
	if not arg_57_1 then
		return
	end

	local var_57_0 = arg_57_2 and 1 or -1

	for iter_57_0, iter_57_1 in pairs(arg_57_1.equipments) do
		if iter_57_1 then
			arg_57_0.equipCountDic[iter_57_1.id] = defaultValue(arg_57_0.equipCountDic[iter_57_1.id], 0) + var_57_0

			assert(arg_57_0.equipCountDic[iter_57_1.id] >= 0)
		end
	end

	for iter_57_2, iter_57_3 in pairs(arg_57_1.equipmentSkins) do
		if iter_57_3 > 0 then
			arg_57_0.equipSkinCountDic[iter_57_3] = defaultValue(arg_57_0.equipSkinCountDic[iter_57_3], 0) + var_57_0

			assert(arg_57_0.equipSkinCountDic[iter_57_3] >= 0)
		end
	end
end

function var_0_0.GetEquipCountInShips(arg_58_0, arg_58_1)
	return arg_58_0.equipCountDic[arg_58_1] or 0
end

function var_0_0.GetEquipSkinCountInShips(arg_59_0, arg_59_1)
	return arg_59_0.equipSkinCountDic[arg_59_1] or 0
end

function var_0_0.GetEquipsInShipsRaw(arg_60_0)
	local function var_60_0(arg_61_0, arg_61_1, arg_61_2)
		local var_61_0 = CreateShell(arg_61_0)

		var_61_0.shipId = arg_61_1
		var_61_0.shipPos = arg_61_2

		return var_61_0
	end

	local var_60_1 = {}

	for iter_60_0, iter_60_1 in pairs(arg_60_0.data) do
		for iter_60_2, iter_60_3 in pairs(iter_60_1.equipments) do
			if iter_60_3 then
				table.insert(var_60_1, var_60_0(iter_60_3, iter_60_1.id, iter_60_2))
			end
		end
	end

	return var_60_1
end

function var_0_0.getEquipmentSkinInShips(arg_62_0, arg_62_1, arg_62_2)
	local function var_62_0(arg_63_0)
		local var_63_0 = false

		if arg_63_0 and arg_63_0 > 0 then
			local var_63_1 = pg.equip_skin_template[arg_63_0]

			var_63_0 = _.any(var_63_1.equip_type, function(arg_64_0)
				return not arg_62_2 or table.contains(arg_62_2, arg_64_0)
			end)
		end

		return var_63_0
	end

	local var_62_1 = {}

	for iter_62_0, iter_62_1 in pairs(arg_62_0.data) do
		if not arg_62_1 or arg_62_1.id ~= iter_62_1.id then
			for iter_62_2, iter_62_3 in pairs(iter_62_1:getEquipSkins()) do
				local var_62_2 = var_62_0(iter_62_3)

				if iter_62_3 and var_62_2 then
					table.insert(var_62_1, {
						id = iter_62_3,
						shipId = iter_62_1.id,
						shipPos = iter_62_2
					})
				end
			end
		end
	end

	return var_62_1
end

function var_0_0.GetSpWeaponsInShips(arg_65_0, arg_65_1)
	local var_65_0 = {}

	for iter_65_0, iter_65_1 in pairs(arg_65_0.data) do
		if not arg_65_1 or arg_65_1.id ~= iter_65_1.id then
			local var_65_1 = iter_65_1:GetSpWeapon()

			if var_65_1 and (not arg_65_1 or not arg_65_1:IsSpWeaponForbidden(var_65_1)) then
				table.insert(var_65_0, var_65_1)
			end
		end
	end

	return var_65_0
end

function var_0_0.getProposeGroupList(arg_66_0)
	local var_66_0 = {}

	for iter_66_0, iter_66_1 in pairs(arg_66_0.data) do
		if iter_66_1:ShowPropose() then
			var_66_0[iter_66_1.groupId] = true
		end
	end

	return var_66_0
end

function var_0_0.GetRecommendShip(arg_67_0, arg_67_1, arg_67_2, arg_67_3)
	assert(arg_67_3)

	local var_67_0 = arg_67_0:getShipsByTypes(arg_67_1)
	local var_67_1 = {}

	for iter_67_0, iter_67_1 in ipairs(var_67_0) do
		var_67_1[iter_67_1] = iter_67_1:getShipCombatPower()
	end

	table.sort(var_67_0, function(arg_68_0, arg_68_1)
		return var_67_1[arg_68_0] < var_67_1[arg_68_1]
	end)

	if SettingsConst.GetConfigSettingsActivate(SettingsConst.FilterLowEnegyShipInFleet) then
		var_67_0 = underscore.filter(var_67_0, function(arg_69_0)
			return not arg_69_0:isLowEnergy()
		end)
	end

	local var_67_2 = {}

	for iter_67_2, iter_67_3 in ipairs(arg_67_2) do
		var_67_2[#var_67_2 + 1] = arg_67_0.data[iter_67_3]:getGroupId()
	end

	local var_67_3 = #var_67_0
	local var_67_4

	while var_67_3 > 0 do
		local var_67_5 = var_67_0[var_67_3]
		local var_67_6 = var_67_5.id
		local var_67_7 = var_67_5:getGroupId()

		if not table.contains(arg_67_2, var_67_6) and not table.contains(var_67_2, var_67_7) and arg_67_3(var_67_5) then
			var_67_4 = var_67_5

			break
		else
			var_67_3 = var_67_3 - 1
		end
	end

	return var_67_4
end

function var_0_0.getActivityRecommendShips(arg_70_0, arg_70_1, arg_70_2, arg_70_3, arg_70_4)
	local var_70_0 = arg_70_0:getShipsByTypes(arg_70_1)
	local var_70_1 = {}

	for iter_70_0, iter_70_1 in ipairs(var_70_0) do
		var_70_1[iter_70_1] = iter_70_1:getShipCombatPower()
	end

	table.sort(var_70_0, CompareFuncs({
		function(arg_71_0)
			return var_70_1[arg_71_0]
		end
	}))

	local var_70_2 = {}

	for iter_70_2, iter_70_3 in ipairs(arg_70_2) do
		local var_70_3 = arg_70_0.data[iter_70_3]

		var_70_2[#var_70_2 + 1] = var_70_3:getGroupId()
	end

	local var_70_4 = #var_70_0
	local var_70_5 = {}

	while var_70_4 > 0 and arg_70_3 > 0 do
		local var_70_6 = var_70_0[var_70_4]
		local var_70_7 = var_70_6.id
		local var_70_8 = var_70_6:getGroupId()

		if not table.contains(arg_70_2, var_70_7) and not table.contains(var_70_2, var_70_8) and ShipStatus.ShipStatusCheck("inActivity", var_70_6, nil, {
			inActivity = arg_70_4
		}) then
			table.insert(var_70_5, var_70_6)
			table.insert(var_70_2, var_70_8)

			arg_70_3 = arg_70_3 - 1
		end

		var_70_4 = var_70_4 - 1
	end

	return var_70_5
end

function var_0_0.getDelegationRecommendShips(arg_72_0, arg_72_1)
	local var_72_0 = 6 - #arg_72_1.shipIds
	local var_72_1 = arg_72_1.template.ship_type
	local var_72_2 = arg_72_1.template.ship_lv
	local var_72_3 = math.max(var_72_2, 2)
	local var_72_4 = Clone(arg_72_1.shipIds)
	local var_72_5 = arg_72_0:getShipsByTypes(var_72_1)

	table.sort(var_72_5, function(arg_73_0, arg_73_1)
		local var_73_0 = arg_73_0.maxLevel == arg_73_0.level

		if var_73_0 ~= (arg_73_1.maxLevel == arg_73_1.level) then
			return var_73_0
		end

		return arg_73_0.level > arg_73_1.level
	end)

	local var_72_6 = {}
	local var_72_7 = false

	for iter_72_0, iter_72_1 in ipairs(var_72_4) do
		local var_72_8 = arg_72_0.data[iter_72_1]

		if var_72_3 <= var_72_8.level then
			var_72_7 = true
		end

		var_72_6[#var_72_6 + 1] = var_72_8:getGroupId()
	end

	if var_72_7 then
		var_72_3 = 2
	end

	local var_72_9 = {}
	local var_72_10 = #var_72_5

	while var_72_10 > 0 do
		if var_72_0 <= 0 then
			break
		end

		local var_72_11 = var_72_5[var_72_10]
		local var_72_12 = var_72_11.id
		local var_72_13 = var_72_11:getGroupId()

		if var_72_3 <= var_72_11.level and var_72_11.lockState ~= Ship.LOCK_STATE_UNLOCK and not table.contains(var_72_4, var_72_12) and not table.contains(var_72_6, var_72_13) and not table.contains(var_72_9, var_72_12) and not var_72_11:getFlag("inElite") and not var_72_11:getFlag("inActivity") and ShipStatus.ShipStatusCheck("inEvent", var_72_11) then
			table.insert(var_72_6, var_72_13)
			table.insert(var_72_9, var_72_12)

			var_72_0 = var_72_0 - 1

			if var_72_7 == false then
				var_72_7 = true
				var_72_3 = 2
				var_72_10 = #var_72_5
			end
		else
			var_72_10 = var_72_10 - 1
		end
	end

	return var_72_9
end

function var_0_0.getDelegationRecommendShipsLV1(arg_74_0, arg_74_1)
	local var_74_0 = 6 - #arg_74_1.shipIds
	local var_74_1 = arg_74_1.template.ship_type
	local var_74_2 = Clone(arg_74_1.shipIds)
	local var_74_3 = arg_74_0:getShipsByTypes(var_74_1)
	local var_74_4 = _.select(var_74_3, function(arg_75_0)
		return arg_75_0.level == 1
	end)

	table.sort(var_74_4, CompareFuncs({
		function(arg_76_0)
			return arg_76_0.lockState == arg_76_0.LOCK_STATE_UNLOCK and 0 or 1
		end
	}))

	local var_74_5 = {}

	for iter_74_0, iter_74_1 in ipairs(var_74_2) do
		local var_74_6 = arg_74_0.data[iter_74_1]

		var_74_5[#var_74_5 + 1] = var_74_6:getGroupId()
	end

	local var_74_7 = {}
	local var_74_8 = #var_74_4

	while var_74_8 > 0 do
		if var_74_0 <= 0 then
			break
		end

		local var_74_9 = var_74_4[var_74_8]
		local var_74_10 = var_74_9.id
		local var_74_11 = var_74_9:getGroupId()

		if not table.contains(var_74_2, var_74_10) and not table.contains(var_74_5, var_74_11) and not table.contains(var_74_7, var_74_10) and not var_74_9:getFlag("inElite") and not var_74_9:getFlag("inActivity") and ShipStatus.ShipStatusCheck("inEvent", var_74_9) then
			table.insert(var_74_5, var_74_11)
			table.insert(var_74_7, var_74_10)

			var_74_0 = var_74_0 - 1
		else
			var_74_8 = var_74_8 - 1
		end
	end

	return var_74_7
end

function var_0_0.getWorldRecommendShip(arg_77_0, arg_77_1, arg_77_2)
	local var_77_0 = arg_77_0:getShipsByTeamType(arg_77_1)
	local var_77_1 = {}

	for iter_77_0, iter_77_1 in ipairs(var_77_0) do
		var_77_1[iter_77_1] = iter_77_1:getShipCombatPower()
	end

	table.sort(var_77_0, function(arg_78_0, arg_78_1)
		return var_77_1[arg_78_0] < var_77_1[arg_78_1]
	end)

	local var_77_2 = {}

	for iter_77_2, iter_77_3 in ipairs(arg_77_2) do
		var_77_2[#var_77_2 + 1] = arg_77_0.data[iter_77_3]:getGroupId()
	end

	local var_77_3 = #var_77_0
	local var_77_4

	while var_77_3 > 0 do
		local var_77_5 = var_77_0[var_77_3]
		local var_77_6 = var_77_5.id
		local var_77_7 = var_77_5:getGroupId()

		if not table.contains(arg_77_2, var_77_6) and not table.contains(var_77_2, var_77_7) and ShipStatus.ShipStatusCheck("inWorld", var_77_5) then
			var_77_4 = var_77_5

			break
		else
			var_77_3 = var_77_3 - 1
		end
	end

	return var_77_4
end

function var_0_0.getModRecommendShip(arg_79_0, arg_79_1, arg_79_2)
	local var_79_0 = underscore.map(arg_79_2, function(arg_80_0)
		return arg_79_0.data[arg_80_0]
	end)
	local var_79_1 = Clone(arg_79_1)

	for iter_79_0, iter_79_1 in pairs(ShipModLayer.getModExpAdditions(var_79_1, var_79_0)) do
		var_79_1:addModAttrExp(iter_79_0, iter_79_1)
	end

	local var_79_2 = var_79_1:getNeedModExp()
	local var_79_3 = 0

	for iter_79_2, iter_79_3 in pairs(var_79_2) do
		var_79_3 = var_79_3 + iter_79_3
	end

	local var_79_4 = {}

	for iter_79_4, iter_79_5 in pairs(arg_79_0.data) do
		if iter_79_5:isSameKind(arg_79_1) then
			var_79_4.sameKind = var_79_4.sameKind or {}

			table.insert(var_79_4.sameKind, iter_79_5)
		else
			local var_79_5 = iter_79_5:getShipType()

			var_79_4[var_79_5] = var_79_4[var_79_5] or {}

			table.insert(var_79_4[var_79_5], iter_79_5)
		end
	end

	local var_79_6 = arg_79_1:getConfig("type")

	for iter_79_6, iter_79_7 in ipairs(table.mergeArray({
		"sameKind"
	}, pg.ship_data_by_type[var_79_6].strengthen_choose_type)) do
		if #var_79_0 == 12 or var_79_3 == 0 then
			break
		end

		local var_79_7 = var_79_4[iter_79_7] or {}
		local var_79_8 = {}

		for iter_79_8, iter_79_9 in ipairs(pg.ShipFlagMgr.GetInstance():FilterShips(ShipStatus.FILTER_SHIPS_FLAGS_2, underscore.map(var_79_7, function(arg_81_0)
			return arg_81_0.id
		end))) do
			var_79_8[iter_79_9] = true
		end

		local var_79_9 = underscore.filter(var_79_7, function(arg_82_0)
			return arg_82_0.level == 1 and arg_82_0:getRarity() <= ShipRarity.Gray and arg_82_0:GetLockState() ~= Ship.LOCK_STATE_LOCK and not table.contains(arg_79_2, arg_82_0.id) and arg_79_1.id ~= arg_82_0.id and not var_79_8[arg_82_0.id]
		end)

		for iter_79_10, iter_79_11 in ipairs(var_79_9) do
			if #var_79_0 == 12 or var_79_3 == 0 then
				break
			end

			local var_79_10 = ShipModLayer.getModExpAdditions(var_79_1, {
				iter_79_11
			})
			local var_79_11 = false

			for iter_79_12, iter_79_13 in pairs(var_79_10) do
				if iter_79_13 > 0 and var_79_2[iter_79_12] > 0 then
					var_79_11 = true
					var_79_3 = var_79_3 - math.min(var_79_2[iter_79_12], iter_79_13)
					var_79_2[iter_79_12] = math.max(var_79_2[iter_79_12] - iter_79_13, 0)
				end
			end

			if var_79_11 then
				table.insert(var_79_0, iter_79_11)
			end
		end
	end

	return underscore.map(var_79_0, function(arg_83_0)
		return arg_83_0.id
	end)
end

function var_0_0.getUpgradeRecommendShip(arg_84_0, arg_84_1, arg_84_2, arg_84_3)
	local var_84_0 = arg_84_0:getUpgradeShips(arg_84_1)
	local var_84_1 = pg.ShipFlagMgr.GetInstance():FilterShips(ShipStatus.FILTER_SHIPS_FLAGS_4, underscore.keys(arg_84_0.data))

	local function var_84_2(arg_85_0)
		return arg_85_0.level == 1 and arg_85_0:GetLockState() ~= Ship.LOCK_STATE_LOCK and not table.contains(arg_84_2, arg_85_0.id) and arg_84_1.id ~= arg_85_0.id and not table.contains(var_84_1, arg_85_0.id)
	end

	local var_84_3 = {}

	for iter_84_0, iter_84_1 in ipairs(var_84_0) do
		if var_84_2(iter_84_1) then
			table.insert(var_84_3, iter_84_1)
		end
	end

	local var_84_4 = {
		function(arg_86_0)
			return arg_86_0:isSameKind(arg_84_1) and 0 or 1
		end
	}

	table.sort(var_84_3, CompareFuncs(var_84_4))

	local var_84_5 = {}

	for iter_84_2, iter_84_3 in pairs(arg_84_2) do
		table.insert(var_84_5, arg_84_0.data[iter_84_3])
	end

	for iter_84_4, iter_84_5 in ipairs(var_84_3) do
		if #var_84_5 == arg_84_3 then
			break
		end

		table.insert(var_84_5, iter_84_5)
	end

	return underscore.map(var_84_5, function(arg_87_0)
		return arg_87_0.id
	end)
end

function var_0_0.getGroupPropose(arg_88_0, arg_88_1)
	local var_88_0 = false

	if arg_88_0.data then
		for iter_88_0, iter_88_1 in ipairs(arg_88_0.data) do
			if pg.ship_data_template[iter_88_1.configId].group_type == arg_88_1 and iter_88_1.propose then
				return true
			end
		end
	end

	return var_88_0
end

function var_0_0.updateRandomFlagShips(arg_89_0, arg_89_1)
	for iter_89_0, iter_89_1 in ipairs(arg_89_1) do
		arg_89_0.data[iter_89_1.ship_id]:updateRandomFlag(iter_89_1.flag, iter_89_1.shadow)
	end
end

function var_0_0.getRandomFlagShipPhantomMarks(arg_90_0)
	local var_90_0 = {}

	for iter_90_0, iter_90_1 in pairs(arg_90_0.data) do
		table.insertto(var_90_0, iter_90_1:getRandomFlagShipPhantomMarks())
	end

	return var_90_0
end

function var_0_0.getAllShipPhantomMarks(arg_91_0)
	local var_91_0 = {}

	for iter_91_0, iter_91_1 in pairs(arg_91_0.data) do
		table.insertto(var_91_0, iter_91_1:getAllShipPhantomMarks())
	end

	return var_91_0
end

function var_0_0.GetShipPhantom(arg_92_0, arg_92_1)
	local var_92_0, var_92_1 = ShipPhantom.UnpackMark(arg_92_1)

	return arg_92_0.data[var_92_0] and ShipPhantom.Create(arg_92_0.data[var_92_0], var_92_1) or nil
end

function var_0_0.getShipPhantomList(arg_93_0, arg_93_1)
	return underscore.map(arg_93_1, function(arg_94_0)
		return arg_93_0:GetShipPhantom(arg_94_0)
	end)
end

function var_0_0.ClearChangeSkinAsmr(arg_95_0)
	for iter_95_0, iter_95_1 in pairs(arg_95_0.data) do
		iter_95_1:RevertAsmrSkin()
	end
end

function var_0_0.updateShipSkin(arg_96_0, arg_96_1, arg_96_2, arg_96_3)
	local var_96_0 = arg_96_0.data[arg_96_1]

	assert(var_96_0)
	var_96_0:updateSkinId(arg_96_3, arg_96_2)
	arg_96_0:sendNotification(var_0_0.SHIP_UPDATED, var_96_0:clone())
end

function var_0_0.CanUseShareSkinPhantoms(arg_97_0, arg_97_1)
	local var_97_0 = ShipSkin.New({
		id = arg_97_1
	})
	local var_97_1 = var_97_0:IsTransSkin()
	local var_97_2 = var_97_0:IsProposeSkin()
	local var_97_3, var_97_4 = var_97_0:GetShareGroupIds()
	local var_97_5 = {}

	for iter_97_0, iter_97_1 in ipairs(var_97_4) do
		var_97_5[iter_97_1] = true
	end

	local var_97_6 = {}

	for iter_97_2, iter_97_3 in ipairs(underscore.filter(underscore.values(arg_97_0:getRawData()), function(arg_98_0)
		if not arg_98_0 then
			return false
		end

		if var_97_1 then
			return arg_98_0.groupId == var_97_3 and arg_98_0:isRemoulded()
		elseif arg_98_0.groupId == var_97_3 or var_97_5[arg_98_0.groupId] and math.floor(arg_98_0:getIntimacy() / 100) >= arg_98_0:GetNoProposeIntimacyMax() then
			return not var_97_2 or tobool(arg_98_0.propose)
		else
			return false
		end
	end)) do
		table.insertto(var_97_6, iter_97_3:getAllShipPhantom())
	end

	return var_97_6
end

return var_0_0
