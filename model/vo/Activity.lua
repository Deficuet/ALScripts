local var_0_0 = class("Activity", import(".BaseVO"))

var_0_0.MAINTAIN = 0
var_0_0.NATURAL_EXPIRE = 1

local var_0_1

function var_0_0.GetType2Class()
	if var_0_1 then
		return var_0_1
	end

	var_0_1 = {
		[ActivityConst.ACTIVITY_TYPE_HITMONSTERNIAN] = BeatMonterNianActivity,
		[ActivityConst.ACTIVITY_TYPE_COLLECTION_EVENT] = CollectionEventActivity,
		[ActivityConst.ACTIVITY_TYPE_RETURN_AWARD] = ReturnerActivity,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF] = BuildingBuffActivity,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2] = BuildingBuff2Activity,
		[ActivityConst.ACTIVITY_TYPE_ATELIER_LINK] = AtelierActivity,
		[ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2] = ActivityBossActivity,
		[ActivityConst.ACTIVITY_TYPE_PT_CRUSING] = CrusingActivity,
		[ActivityConst.ACTIVITY_TYPE_PT_HEI5] = Hei5Activity,
		[ActivityConst.ACTIVITY_TYPE_BOSSRUSH] = BossRushActivity,
		[ActivityConst.ACTIVITY_TYPE_EXTRA_BOSSRUSH_RANK] = BossRushRankActivity,
		[ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB] = CollabrateBossRushActivity,
		[ActivityConst.ACTIVITY_TYPE_WORKBENCH] = WorkBenchActivity,
		[ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG] = VirtualBagActivity,
		[ActivityConst.ACTIVITY_TYPE_SCULPTURE] = SculptureActivity,
		[ActivityConst.ACTIVITY_TYPE_HOTSPRING] = SpringActivity,
		[ActivityConst.ACTIVITY_TYPE_HOTSPRING_2] = Spring2Activity,
		[ActivityConst.ACTIVITY_TYPE_TASK_RYZA] = ActivityTaskActivity,
		[ActivityConst.ACTIVITY_TYPE_PUZZLA] = PuzzleActivity,
		[ActivityConst.ACTIVITY_TYPE_SKIN_COUPON] = SkinCouponActivity,
		[ActivityConst.ACTIVITY_TYPE_MANUAL_SIGN] = ManualSignActivity,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE] = BossSingleActivity,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE] = BossSingleVariableActivity,
		[ActivityConst.ACTIVITY_TYPE_EVENT_SINGLE] = SingleEventActivity,
		[ActivityConst.ACTIVITY_TYPE_LINER] = LinerActivity,
		[ActivityConst.ACTIVITY_TYPE_TOWN] = TownActivity,
		[ActivityConst.ACTIVITY_TYPE_TOWN2] = TownActivity2,
		[ActivityConst.ACTIVITY_TYPE_AIRFIGHT_BATTLE] = AirFightActivity,
		[ActivityConst.ACTIVITY_TYPE_NOT_TRACEABLE] = NotTraceableTaskActivity,
		[ActivityConst.ACTIVITY_TYPE_HOLIDAY_VILLA] = VirtualBagActivity,
		[ActivityConst.ACTIVITY_TYPE_CITY_REBUILD] = VirtualBagActivity,
		[ActivityConst.ACTIVITY_TYPE_ISLAND_DRAW_AWARD] = DrawAwardActivity,
		[ActivityConst.ACTIVITY_TYPE_LOVE_LETTER_UP] = LoveLetterActivity,
		[ActivityConst.ACTIVITY_TYPE_MALL] = MallActivity,
		[ActivityConst.ACTIVITY_TYPE_AUCTION_GAME] = AuctionGameActivity,
		[ActivityConst.ACTIVITY_TYPE_REVERSE_PACMAN] = ReversePacmanActivity,
		[ActivityConst.ACTIVITY_TYPE_PT_RANK] = PTRankActivity,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = PTBuffActivity,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = PTBuffActivity,
		[ActivityConst.ACTIVITY_TYPE_UR_EXCHANGE] = URExchangeActivity
	}

	return var_0_1
end

function var_0_0.Create(arg_2_0)
	local var_2_0 = pg.activity_template[arg_2_0.id]

	return (var_0_0.GetType2Class()[var_2_0.type] or Activity).New(arg_2_0)
end

function var_0_0.Ctor(arg_3_0, arg_3_1)
	arg_3_0.id = arg_3_1.id
	arg_3_0.configId = arg_3_0.id
	arg_3_0.stopTime = arg_3_1.stop_time
	arg_3_0.level = defaultValue(arg_3_1.level, 0)
	arg_3_0.data1 = defaultValue(arg_3_1.data1, 0)
	arg_3_0.data2 = defaultValue(arg_3_1.data2, 0)
	arg_3_0.data3 = defaultValue(arg_3_1.data3, 0)
	arg_3_0.data4 = defaultValue(arg_3_1.data4, 0)
	arg_3_0.str_data1 = defaultValue(arg_3_1.str_data1, "")
	arg_3_0.data1_list = {}

	for iter_3_0, iter_3_1 in ipairs(arg_3_1.data1_list or {}) do
		table.insert(arg_3_0.data1_list, iter_3_1)
	end

	arg_3_0.data2_list = {}

	for iter_3_2, iter_3_3 in ipairs(arg_3_1.data2_list or {}) do
		table.insert(arg_3_0.data2_list, iter_3_3)
	end

	arg_3_0.data3_list = {}

	for iter_3_4, iter_3_5 in ipairs(arg_3_1.data3_list or {}) do
		table.insert(arg_3_0.data3_list, iter_3_5)
	end

	arg_3_0.data4_list = {}

	for iter_3_6, iter_3_7 in ipairs(arg_3_1.data4_list or {}) do
		table.insert(arg_3_0.data4_list, iter_3_7)
	end

	arg_3_0.data1KeyValueList = {}

	for iter_3_8, iter_3_9 in ipairs(arg_3_1.date1_key_value_list or {}) do
		arg_3_0.data1KeyValueList[iter_3_9.key] = {}

		for iter_3_10, iter_3_11 in ipairs(iter_3_9.value_list or {}) do
			arg_3_0.data1KeyValueList[iter_3_9.key][iter_3_11.key] = iter_3_11.value
		end
	end

	arg_3_0.buffList = {}

	for iter_3_12, iter_3_13 in ipairs(arg_3_1.buff_list or {}) do
		table.insert(arg_3_0.buffList, ActivityBuff.New(arg_3_0.id, iter_3_13.id, iter_3_13.timestamp))
	end

	if arg_3_0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_NEWSERVER_SHOP then
		arg_3_0.data2KeyValueList = {}

		for iter_3_14, iter_3_15 in ipairs(arg_3_1.date1_key_value_list or {}) do
			local var_3_0 = iter_3_15.key
			local var_3_1 = iter_3_15.value

			arg_3_0.data2KeyValueList[var_3_0] = {}
			arg_3_0.data2KeyValueList[var_3_0].value = var_3_1
			arg_3_0.data2KeyValueList[var_3_0].dataMap = {}

			for iter_3_16, iter_3_17 in ipairs(iter_3_15.value_list or {}) do
				local var_3_2 = iter_3_17.key
				local var_3_3 = iter_3_17.value

				arg_3_0.data2KeyValueList[var_3_0].dataMap[var_3_2] = var_3_3
			end
		end
	end

	arg_3_0.clientData1 = 0
	arg_3_0.clientList = {}
end

function var_0_0.GetBuffList(arg_4_0)
	return arg_4_0.buffList
end

function var_0_0.AddBuff(arg_5_0, arg_5_1)
	assert(isa(arg_5_1, ActivityBuff), "activityBuff should instance of ActivityBuff")
	table.insert(arg_5_0.buffList, arg_5_1)
end

function var_0_0.setClientList(arg_6_0, arg_6_1)
	arg_6_0.clientList = arg_6_1
end

function var_0_0.getClientList(arg_7_0)
	return arg_7_0.clientList
end

function var_0_0.updateDataList(arg_8_0, arg_8_1)
	table.insert(arg_8_0.data1_list, arg_8_1)
end

function var_0_0.setDataList(arg_9_0, arg_9_1)
	arg_9_0.data1_list = arg_9_1
end

function var_0_0.updateKVPList(arg_10_0, arg_10_1, arg_10_2, arg_10_3)
	if not arg_10_0.data1KeyValueList[arg_10_1] then
		arg_10_0.data1KeyValueList[arg_10_1] = {}
	end

	arg_10_0.data1KeyValueList[arg_10_1][arg_10_2] = arg_10_3
end

function var_0_0.getKVPList(arg_11_0, arg_11_1, arg_11_2)
	if not arg_11_0.data1KeyValueList[arg_11_1] then
		arg_11_0.data1KeyValueList[arg_11_1] = {}
	end

	return arg_11_0.data1KeyValueList[arg_11_1][arg_11_2] or 0
end

function var_0_0.getData1(arg_12_0)
	return arg_12_0.data1
end

function var_0_0.getData2(arg_13_0)
	return arg_13_0.data2
end

function var_0_0.getData3(arg_14_0)
	return arg_14_0.data3
end

function var_0_0.getStrData1(arg_15_0)
	return arg_15_0.str_data1
end

function var_0_0.getData1List(arg_16_0)
	return arg_16_0.data1_list
end

function var_0_0.bindConfigTable(arg_17_0)
	return pg.activity_template
end

function var_0_0.getDataConfigTable(arg_18_0)
	local var_18_0 = arg_18_0:getConfig("type")
	local var_18_1 = arg_18_0:getConfig("config_id")

	if var_18_0 == ActivityConst.ACTIVITY_TYPE_MONOPOLY then
		return pg.activity_event_monopoly[tonumber(var_18_1)]
	elseif var_18_0 == ActivityConst.ACTIVITY_TYPE_PIZZA_PT or var_18_0 == ActivityConst.ACTIVITY_TYPE_PT_BUFF or var_18_0 == ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2 then
		return pg.activity_event_pt[tonumber(var_18_1)]
	elseif var_18_0 == ActivityConst.ACTIVITY_TYPE_VOTE then
		return pg.activity_vote[tonumber(var_18_1)]
	end
end

function var_0_0.getDataConfig(arg_19_0, arg_19_1)
	local var_19_0 = arg_19_0:getDataConfigTable()

	assert(var_19_0, "miss config : " .. arg_19_0.id)

	return var_19_0 and var_19_0[arg_19_1]
end

function var_0_0.getIslandConfigTable(arg_20_0)
	return pg.island_activity_template[arg_20_0.configId]
end

function var_0_0.getIslandConfig(arg_21_0, arg_21_1)
	local var_21_0 = arg_21_0:getIslandConfigTable()

	assert(var_21_0, "miss config : " .. arg_21_0.id)

	return var_21_0 and var_21_0[arg_21_1] or arg_21_0:getConfig(arg_21_1)
end

function var_0_0.isIslandShow(arg_22_0)
	return arg_22_0:getIslandConfigTable() and arg_22_0:getIslandConfig("is_show") > 0
end

function var_0_0.isHide(arg_23_0)
	return arg_23_0:isEnd() or arg_23_0:isLevelLimited()
end

function var_0_0.isEnd(arg_24_0)
	return arg_24_0.stopTime > 0 and pg.TimeMgr.GetInstance():GetServerTime() >= arg_24_0.stopTime
end

function var_0_0.isLevelLimited(arg_25_0, arg_25_1)
	arg_25_1 = arg_25_1 or getProxy(PlayerProxy):getRawData().level

	return arg_25_0.level > 0 and arg_25_1 < arg_25_0.level
end

function var_0_0.increaseUsedCount(arg_26_0, arg_26_1)
	if arg_26_1 == 1 then
		arg_26_0.data1 = arg_26_0.data1 + 1
	elseif arg_26_1 == 2 then
		arg_26_0.data2 = arg_26_0.data2 + 1
	end
end

function var_0_0.readyToAchieve(arg_27_0)
	local var_27_0, var_27_1 = arg_27_0:IsShowTipById()
	local var_27_2 = arg_27_0:IsShowTipByClient()

	if var_27_0 then
		return var_27_1
	end

	if var_27_2 then
		return var_27_2
	end

	var_0_0.readyToAchieveDic = var_0_0.readyToAchieveDic or {
		[ActivityConst.ACTIVITY_TYPE_DONOTHING] = function(arg_28_0)
			if LevelDropUpActUtil.IsLevelDropUpAct(arg_28_0.id) then
				return LevelDropUpActUtil.ShouldTipLevelDropUpAct(arg_28_0.id)
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_CARD_PAIRS] = function(arg_29_0)
			local var_29_0 = os.difftime(pg.TimeMgr.GetInstance():GetServerTime(), arg_29_0.data3)

			return math.ceil(var_29_0 / 86400) > arg_29_0.data2 and arg_29_0.data2 < arg_29_0:getConfig("config_data")[4]
		end,
		[ActivityConst.ACTIVITY_TYPE_LEVELAWARD] = function(arg_30_0)
			local var_30_0 = getProxy(PlayerProxy):getRawData()
			local var_30_1 = pg.activity_level_award[arg_30_0:getConfig("config_id")]

			for iter_30_0 = 1, #var_30_1.front_drops do
				local var_30_2 = var_30_1.front_drops[iter_30_0][1]

				if var_30_2 <= var_30_0.level and not _.include(arg_30_0.data1_list, var_30_2) then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_CHARGEAWARD] = function(arg_31_0)
			return ChargeAwardPage.IsShowTip(arg_31_0)
		end,
		[ActivityConst.ACTIVITY_TYPE_STORY_AWARD] = function(arg_32_0)
			local var_32_0 = getProxy(PlayerProxy):getRawData()
			local var_32_1 = pg.activity_event_chapter_award[arg_32_0:getConfig("config_id")]

			for iter_32_0 = 1, #var_32_1.chapter do
				local var_32_2 = var_32_1.chapter[iter_32_0]

				if getProxy(ChapterProxy):isClear(var_32_2) and not _.include(arg_32_0.data1_list, var_32_2) then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_TASKS] = function(arg_33_0)
			local var_33_0 = arg_33_0:getConfig("config_client").subType

			if var_33_0 then
				return arg_33_0:activityTasksSubTypeFunc(var_33_0)
			end

			local var_33_1 = getProxy(TaskProxy)
			local var_33_2 = _.flatten(arg_33_0:getConfig("config_data"))

			if IslandTaskActhelper.IsIslandTaskAct(arg_33_0) then
				return IslandTaskActhelper.ShouldTipIslandTask(arg_33_0)
			end

			if _.any(var_33_2, function(arg_34_0)
				local var_34_0 = var_33_1:getTaskById(arg_34_0)

				return var_34_0 and var_34_0:isFinish() and not var_34_0:isReceive()
			end) then
				return true
			end

			local var_33_3 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_WORLDINPICTURE)

			if var_33_3 and not var_33_3:isEnd() and var_33_3:getConfig("config_client").linkActID == arg_33_0.id and var_33_3:readyToAchieve() then
				return true
			end

			if arg_33_0:getConfig("config_client") and arg_33_0:getConfig("config_client").decodeGameId then
				local var_33_4 = arg_33_0:getConfig("config_client").decodeGameId
				local var_33_5 = getProxy(MiniGameProxy):GetHubByGameId(var_33_4)

				if var_33_5 then
					local var_33_6 = arg_33_0:getConfig("config_data")
					local var_33_7 = var_33_6[#var_33_6]
					local var_33_8 = _.all(var_33_7, function(arg_35_0)
						return getProxy(TaskProxy):getFinishTaskById(arg_35_0) ~= nil
					end)

					if var_33_5.ultimate <= 0 and var_33_8 then
						return true
					end
				end
			end

			if arg_33_0:getConfig("config_client") and arg_33_0:getConfig("config_client").linkTaskPoolAct then
				local var_33_9 = arg_33_0:getConfig("config_client").linkTaskPoolAct
				local var_33_10 = getProxy(ActivityProxy):getActivityById(var_33_9)

				if var_33_10 and var_33_10:readyToAchieve() then
					return true
				end
			end

			if arg_33_0:getConfig("config_client") and arg_33_0:getConfig("config_client").link_act then
				local var_33_11 = arg_33_0:getConfig("config_client").link_act
				local var_33_12 = getProxy(ActivityProxy):getActivityById(var_33_11)

				if var_33_12 and var_33_12:readyToAchieve() then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_TASK_LIST] = ActivityConst.ACTIVITY_TYPE_TASKS,
		[ActivityConst.ACTIVITY_TYPE_HITMONSTERNIAN] = function(arg_36_0)
			local var_36_0 = arg_36_0:GetCountForHitMonster()

			return not (arg_36_0:GetDataConfig("hp") <= arg_36_0.data3) and var_36_0 > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_DODGEM] = function(arg_37_0)
			local var_37_0 = pg.TimeMgr.GetInstance()
			local var_37_1 = var_37_0:DiffDay(arg_37_0.data1, var_37_0:GetServerTime()) + 1
			local var_37_2 = arg_37_0:getConfig("config_id")

			if var_37_2 == 1 then
				return arg_37_0.data4 == 0 and arg_37_0.data2 >= 7 or defaultValue(arg_37_0.data2_list[1], 0) > 0 or defaultValue(arg_37_0.data2_list[2], 0) > 0 or arg_37_0.data2 < math.min(var_37_1, 7) or var_37_1 > arg_37_0.data3
			elseif var_37_2 == 2 then
				return arg_37_0.data4 == 0 and arg_37_0.data2 >= 7 or defaultValue(arg_37_0.data2_list[1], 0) > 0 or defaultValue(arg_37_0.data2_list[2], 0) > 0 or arg_37_0.data2 < math.min(var_37_1, 7)
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_MONOPOLY] = function(arg_38_0)
			local var_38_0 = arg_38_0.data1
			local var_38_1 = arg_38_0.data1_list[1]
			local var_38_2 = arg_38_0.data1_list[2]
			local var_38_3 = arg_38_0.data2_list[1]
			local var_38_4 = arg_38_0.data2_list[2]
			local var_38_5 = pg.TimeMgr.GetInstance():GetServerTime()
			local var_38_6 = math.ceil((var_38_5 - var_38_0) / 86400) * arg_38_0:getDataConfig("daily_time") + var_38_1 - var_38_2
			local var_38_7 = var_38_3 - var_38_4

			return var_38_6 > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_PIZZA_PT] = function(arg_39_0)
			local var_39_0 = ActivityPtData.New(arg_39_0):CanGetAward()
			local var_39_1 = true

			if arg_39_0:getConfig("config_client") then
				local var_39_2 = arg_39_0:getConfig("config_client").task_act_id

				if var_39_2 and var_39_2 ~= 0 and pg.activity_template[var_39_2] then
					local var_39_3 = pg.activity_template[var_39_2]
					local var_39_4 = _.flatten(var_39_3.config_data)

					if var_39_4 and #var_39_4 > 0 then
						local var_39_5 = getProxy(TaskProxy)

						for iter_39_0 = 1, #var_39_4 do
							local var_39_6 = var_39_5:getTaskById(var_39_4[iter_39_0])

							if var_39_6 and var_39_6:isFinish() then
								return true
							end
						end
					end
				end
			end

			local var_39_7 = false
			local var_39_8 = arg_39_0:getConfig("config_client").fireworkActID

			if var_39_8 and var_39_8 ~= 0 then
				local var_39_9 = getProxy(ActivityProxy):getActivityById(var_39_8)

				var_39_7 = var_39_9 and var_39_9:readyToAchieve() or false
			end

			local var_39_10 = arg_39_0:getConfig("config_client")[2]
			local var_39_11 = type(var_39_10) == "number" and ManualSignActivity.IsManualSignActAndAnyAwardCanGet(var_39_10)

			return var_39_0 and var_39_1 or var_39_7 or var_39_11
		end,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = ActivityConst.ACTIVITY_TYPE_PIZZA_PT,
		[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = ActivityConst.ACTIVITY_TYPE_PIZZA_PT,
		[ActivityConst.ACTIVITY_TYPE_RETURN_AWARD] = function(arg_40_0)
			local var_40_0 = arg_40_0.data1

			if var_40_0 == 1 then
				local var_40_1 = pg.activity_template_headhunting[arg_40_0.id]
				local var_40_2 = var_40_1.target
				local var_40_3 = 0

				for iter_40_0, iter_40_1 in ipairs(arg_40_0:getClientList()) do
					var_40_3 = var_40_3 + iter_40_1:getPt()
				end

				local var_40_4 = 0

				for iter_40_2 = #var_40_2, 1, -1 do
					if table.contains(arg_40_0.data1_list, var_40_2[iter_40_2]) then
						var_40_4 = iter_40_2

						break
					end
				end

				local var_40_5 = var_40_1.drop_client
				local var_40_6 = math.min(var_40_4 + 1, #var_40_5)
				local var_40_7 = _.any(var_40_1.tasklist, function(arg_41_0)
					local var_41_0 = getProxy(TaskProxy):getTaskById(arg_41_0)

					return var_41_0 and var_41_0:isFinish() and not var_41_0:isReceive()
				end)

				return var_40_3 >= var_40_2[var_40_6] and var_40_4 ~= #var_40_5 or var_40_7
			elseif var_40_0 == 2 then
				local var_40_8 = getProxy(TaskProxy)
				local var_40_9 = pg.activity_template_returnner[arg_40_0.id]

				return _.any(_.flatten(var_40_9.task_list), function(arg_42_0)
					local var_42_0 = var_40_8:getTaskById(arg_42_0)

					return var_42_0 and var_42_0:isFinish()
				end)
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_MINIGAME] = function(arg_43_0)
			local var_43_0 = getProxy(MiniGameProxy):GetHubByHubId(arg_43_0:getConfig("config_id"))

			if var_43_0.count > 0 then
				return true
			end

			if var_43_0:getConfig("reward") ~= 0 and var_43_0.usedtime >= var_43_0:getConfig("reward_need") and var_43_0.ultimate == 0 then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_TURNTABLE] = function(arg_44_0)
			local var_44_0 = pg.activity_event_turning[arg_44_0:getConfig("config_id")]
			local var_44_1 = arg_44_0.data4

			if var_44_1 ~= 0 then
				local var_44_2 = var_44_0.task_table[var_44_1]
				local var_44_3 = getProxy(TaskProxy)

				for iter_44_0, iter_44_1 in ipairs(var_44_2) do
					if (var_44_3:getTaskById(iter_44_1) or var_44_3:getFinishTaskById(iter_44_1)):getTaskStatus() == 1 then
						return true
					end
				end

				local var_44_4 = pg.TimeMgr.GetInstance():DiffDay(arg_44_0.data1, pg.TimeMgr.GetInstance():GetServerTime()) + 1

				if math.clamp(var_44_4, 1, pg.activity_event_turning[arg_44_0:getConfig("config_id")].total_num) > arg_44_0.data3 then
					for iter_44_2, iter_44_3 in ipairs(var_44_2) do
						if (var_44_3:getTaskById(iter_44_3) or var_44_3:getFinishTaskById(iter_44_3)):getTaskStatus() ~= 2 then
							return false
						end
					end

					return true
				end
			elseif var_44_1 == 0 then
				local var_44_5 = pg.TimeMgr.GetInstance():DiffDay(arg_44_0.data1, pg.TimeMgr.GetInstance():GetServerTime()) + 1

				if math.clamp(var_44_5, 1, pg.activity_event_turning[arg_44_0:getConfig("config_id")].total_num) > arg_44_0.data3 then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_LOTTERY_AWARD] = function(arg_45_0)
			return not (arg_45_0.data2 > 0)
		end,
		[ActivityConst.ACTIVITY_TYPE_SHRINE] = function(arg_46_0)
			local var_46_0 = arg_46_0:getConfig("config_client").story
			local var_46_1 = var_46_0 and #var_46_0 or 7
			local var_46_2 = pg.TimeMgr.GetInstance():DiffDay(arg_46_0.data3, pg.TimeMgr.GetInstance():GetServerTime()) + 1
			local var_46_3 = math.clamp(var_46_2, 1, var_46_1)

			if var_46_0 then
				local var_46_4 = pg.NewStoryMgr.GetInstance()
				local var_46_5 = math.clamp(arg_46_0.data2, 0, var_46_1)

				for iter_46_0 = 1, var_46_3 do
					local var_46_6 = var_46_0[iter_46_0][1]

					if var_46_6 and iter_46_0 <= var_46_5 and not var_46_4:IsPlayed(var_46_6) then
						return true
					end
				end
			end

			if var_46_1 <= var_46_3 and var_46_1 <= arg_46_0.data2 and not (arg_46_0.data1 > 0) then
				return true
			end

			if Shrine2022View.IsNeedShowTipForShipCount() then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_LINK_LINK] = function(arg_47_0)
			local var_47_0 = arg_47_0:getConfig("config_client")[3]
			local var_47_1 = pg.TimeMgr.GetInstance()
			local var_47_2 = var_47_1:DiffDay(arg_47_0.data3, var_47_1:GetServerTime()) + 1 - arg_47_0.data2

			return math.clamp(var_47_2, 0, #var_47_0 - arg_47_0.data2) > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF] = function(arg_48_0)
			local var_48_0 = arg_48_0:GetBuildingIds()

			for iter_48_0, iter_48_1 in ipairs(var_48_0) do
				local var_48_1 = arg_48_0:GetBuildingLevel(iter_48_1)
				local var_48_2 = pg.activity_event_building[iter_48_1]

				if var_48_2 and var_48_1 < #var_48_2.buff then
					local var_48_3 = var_48_2.material[var_48_1]

					if underscore.all(var_48_3, function(arg_49_0)
						local var_49_0 = arg_49_0[1]
						local var_49_1 = arg_49_0[2]
						local var_49_2 = arg_49_0[3]
						local var_49_3 = 0

						if var_49_0 == DROP_TYPE_VITEM then
							local var_49_4 = AcessWithinNull(Item.getConfigData(var_49_1), "link_id")

							assert(var_49_4 == arg_48_0.id)

							var_49_3 = arg_48_0:GetMaterialCount(var_49_1)
						elseif var_49_0 > DROP_TYPE_USE_ACTIVITY_DROP then
							local var_49_5 = AcessWithinNull(pg.activity_drop_type[var_49_0], "activity_id")

							assert(var_49_5)

							bagAct = getProxy(ActivityProxy):getActivityById(var_49_5)
							var_49_3 = bagAct:getVitemNumber(var_49_1)
						end

						return var_49_2 <= var_49_3
					end) then
						return true
					end
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2] = function(arg_50_0, ...)
			return var_0_0.readyToAchieveDic[ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF](arg_50_0, ...) or arg_50_0:CanRequest()
		end,
		[ActivityConst.ACTIVITY_TYPE_EXPEDITION] = function(arg_51_0)
			if arg_51_0.data3 > 0 and arg_51_0.data1 ~= 0 then
				return true
			else
				for iter_51_0 = 1, #arg_51_0.data1_list do
					if not bit.band(arg_51_0.data1_list[iter_51_0], ActivityConst.EXPEDITION_TYPE_GOT) ~= 0 then
						if bit.band(arg_51_0.data1_list[iter_51_0], ActivityConst.EXPEDITION_TYPE_OPEN) ~= 0 then
							return true
						elseif bit.band(arg_51_0.data1_list[iter_51_0], ActivityConst.EXPEDITION_TYPE_BAOXIANG) ~= 0 then
							return true
						elseif bit.band(arg_51_0.data1_list[iter_51_0], ActivityConst.EXPEDITION_TYPE_BOSS) ~= 0 then
							return true
						end
					end
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_CLIENT_DISPLAY] = function(arg_52_0)
			local var_52_0 = arg_52_0:getConfig("config_client")

			if var_52_0 and var_52_0.linkGameHubID then
				local var_52_1 = getProxy(MiniGameProxy):GetHubByHubId(var_52_0.linkGameHubID)

				if var_52_1 then
					if var_52_0.trimRed then
						if var_52_1.ultimate == 1 then
							return false
						end

						if var_52_1.usedtime == var_52_1:getConfig("reward_need") then
							return true
						end
					end

					return var_52_1.count > 0
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_BB] = function(arg_53_0)
			return arg_53_0.data2 > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_PUZZLA] = function(arg_54_0)
			local var_54_0 = arg_54_0.data1_list
			local var_54_1 = arg_54_0.data2_list
			local var_54_2 = arg_54_0:GetPicturePuzzleIds()
			local var_54_3 = arg_54_0:getConfig("config_client").linkActID

			if var_54_3 then
				local var_54_4 = getProxy(ActivityProxy):getActivityById(var_54_3)

				if var_54_4 and var_54_4:readyToAchieve() then
					return true
				end
			end

			if _.any(var_54_2, function(arg_55_0)
				local var_55_0 = table.contains(var_54_1, arg_55_0)
				local var_55_1 = table.contains(var_54_0, arg_55_0)

				return not var_55_0 and var_55_1
			end) then
				return true
			end

			local var_54_5 = pg.activity_event_picturepuzzle[arg_54_0.id]

			if var_54_5 and var_54_5.chapter > 0 and arg_54_0.data1 < 1 then
				return true
			end

			if var_54_5 and #var_54_5.auto_finish_args > 0 and arg_54_0.data1 == 1 then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_AIRFIGHT_BATTLE] = function(arg_56_0)
			return AirFightActivity.readyToAchieve(arg_56_0)
		end,
		[ActivityConst.ACTIVITY_TYPE_WORLDINPICTURE] = function(arg_57_0)
			local var_57_0 = WorldInPictureActiviyData.New(arg_57_0)

			return not var_57_0:IsTravelAll() and var_57_0:GetTravelPoint() > 0 or var_57_0:GetDrawPoint() > 0 and var_57_0:AnyAreaCanDraw()
		end,
		[ActivityConst.ACTIVITY_TYPE_APRIL_REWARD] = function(arg_58_0)
			if arg_58_0.data1 == 0 then
				local var_58_0 = arg_58_0:getStartTime()
				local var_58_1 = pg.TimeMgr.GetInstance():GetServerTime()

				if arg_58_0:getConfig("config_client").autounlock <= var_58_1 - var_58_0 then
					return true
				end
			elseif arg_58_0.data1 ~= 0 and arg_58_0.data2 == 0 then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_TASK_POOL] = function(arg_59_0)
			local var_59_0 = arg_59_0:getConfig("config_client") or {}
			local var_59_1 = getProxy(ActivityProxy)

			for iter_59_0, iter_59_1 in ipairs({
				"pt_act",
				"task_act"
			}) do
				local var_59_2 = var_59_0[iter_59_1]

				if var_59_2 and var_59_2 ~= 0 then
					local var_59_3 = var_59_1:getActivityById(var_59_2)

					if var_59_3 and var_59_3:readyToAchieve() then
						return true
					end
				end
			end

			local var_59_4 = arg_59_0:getConfig("config_data")
			local var_59_5 = getProxy(TaskProxy)

			if arg_59_0.data1 >= #var_59_4 then
				return false
			end

			local var_59_6 = pg.TimeMgr.GetInstance()
			local var_59_7 = (var_59_6:DiffDay(arg_59_0:getStartTime(), var_59_6:GetServerTime()) + 1) * arg_59_0:getConfig("config_id")

			var_59_7 = var_59_7 > #var_59_4 and #var_59_4 or var_59_7

			local var_59_8 = _.any(var_59_4, function(arg_60_0)
				local var_60_0 = var_59_5:getTaskById(arg_60_0)

				return var_60_0 and var_60_0:isFinish()
			end)

			return var_59_7 - arg_59_0.data1 > 0 and var_59_8
		end,
		[ActivityConst.ACTIVITY_TYPE_EVENT] = function(arg_61_0)
			local var_61_0 = getProxy(PlayerProxy):getData().id

			return PlayerPrefs.GetInt("ACTIVITY_TYPE_EVENT_" .. arg_61_0.id .. "_" .. var_61_0) == 0
		end,
		[ActivityConst.ACTIVITY_TYPE_PT_OTHER] = function(arg_62_0)
			if arg_62_0.data2 and arg_62_0.data2 <= 0 and arg_62_0.data1 >= pg.activity_event_avatarframe[arg_62_0:getConfig("config_id")].target then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_HOTSPRING] = function(arg_63_0)
			local var_63_0, var_63_1 = arg_63_0:GetUpgradeCost()

			if arg_63_0:GetSlotCount() < arg_63_0:GetTotalSlotCount() and var_63_1 <= arg_63_0:GetCoins() then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_FIREWORK] = function(arg_64_0)
			local var_64_0 = arg_64_0:getConfig("config_data")[2][1]
			local var_64_1 = arg_64_0:getConfig("config_data")[2][2]
			local var_64_2 = getProxy(PlayerProxy):getRawData():getResource(var_64_0)

			if arg_64_0.data1 > 0 and var_64_1 <= var_64_2 then
				return true
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_FLOWER_FIELD] = function(arg_65_0)
			local var_65_0 = pg.TimeMgr.GetInstance()

			return var_65_0:GetServerTime() >= var_65_0:GetTimeToNextTime(math.max(arg_65_0.data1, arg_65_0.data2))
		end,
		[ActivityConst.ACTIVITY_TYPE_ISLAND] = function(arg_66_0)
			for iter_66_0, iter_66_1 in pairs(getProxy(SixthAnniversaryIslandProxy):GetNodeDic()) do
				if iter_66_1:IsVisual() and iter_66_1:RedDotHint() then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_HOTSPRING_2] = function(arg_67_0)
			return Spring2Activity.readyToAchieve(arg_67_0)
		end,
		[ActivityConst.ACTIVITY_TYPE_CARD_PUZZLE] = function(arg_68_0)
			local var_68_0 = #arg_68_0.data2_list
			local var_68_1 = arg_68_0:getData1List()
			local var_68_2 = arg_68_0:getConfig("config_data")[2]

			if #var_68_1 == #var_68_2 then
				return false
			end

			local function var_68_3()
				for iter_69_0, iter_69_1 in ipairs(var_68_2) do
					if not table.contains(var_68_1, iter_69_1[1]) and var_68_0 >= iter_69_1[1] then
						return true
					end
				end

				return false
			end

			local function var_68_4()
				local var_70_0 = getProxy(PlayerProxy):getData().id

				return PlayerPrefs.GetInt("DAY_TIP_" .. arg_68_0.id .. "_" .. var_70_0 .. "_" .. arg_68_0:getDayIndex()) == 0
			end

			return var_68_3() or var_68_4()
		end,
		[ActivityConst.ACTIVITY_TYPE_SURVEY] = function(arg_71_0)
			local var_71_0, var_71_1 = getProxy(ActivityProxy):isSurveyOpen()
			local var_71_2 = getProxy(ActivityProxy):isSurveyDone()

			return var_71_0 and not var_71_2 and not SurveyPage.IsEverEnter(var_71_1)
		end,
		[ActivityConst.ACTIVITY_TYPE_ZUMA] = function(arg_72_0)
			return LaunchBallActivityMgr.GetInvitationAble(arg_72_0.id)
		end,
		[ActivityConst.ACTIVITY_TYPE_GIFT_UP] = function(arg_73_0)
			if getProxy(ShopsProxy):ShouldRefreshChargeList() then
				if not arg_73_0.requestingChargeList then
					arg_73_0.requestingChargeList = true

					pg.m02:sendNotification(GAME.GET_CHARGE_LIST, {
						callback = function()
							arg_73_0.requestingChargeList = nil

							pg.m02:sendNotification(ActivityProxy.ACTIVITY_UPDATED, arg_73_0)
						end
					})
				end

				return false
			end

			local var_73_0 = arg_73_0:getConfig("config_client").gifts[2]
			local var_73_1 = math.min(#var_73_0, arg_73_0:getNDay())

			return underscore(var_73_0):chain():first(var_73_1):any(function(arg_75_0)
				local var_75_0 = getProxy(ShopsProxy):GetGiftCommodity(arg_75_0, Goods.TYPE_GIFT_PACKAGE)

				return var_75_0:canPurchase() and var_75_0:inTime() and not var_75_0:IsGroupLimit()
			end):value()
		end,
		[ActivityConst.ACTIVITY_TYPE_UR_EXCHANGE] = function(arg_76_0)
			local var_76_0 = getProxy(ShopsProxy):getActivityShopById(arg_76_0:GetConfigClientSetting("shopId"))

			for iter_76_0, iter_76_1 in ipairs(arg_76_0:GetConfigClientSetting("goodsId")) do
				local var_76_1 = var_76_0:GetCommodityById(iter_76_1)

				if var_76_1:canPurchase() then
					local var_76_2 = var_76_1:GetConsume()

					if var_76_2.count <= var_76_2:getOwnedCount() then
						return true
					end
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_SKIN_COUPON_COUNTING] = function(arg_77_0)
			return arg_77_0:getData1() > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_DAILY_STAGE_BONUS] = function(arg_78_0)
			return arg_78_0:NeedLoginRedPoint()
		end,
		[ActivityConst.ACTIVITY_TYPE_TASK_RYZA] = function(arg_79_0)
			local var_79_0 = getProxy(ActivityTaskProxy):getTaskById(arg_79_0.id)

			for iter_79_0, iter_79_1 in ipairs(var_79_0) do
				if iter_79_1:getTaskStatus() == 1 then
					return true
				end
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_MINIGAME] = function(arg_80_0)
			local var_80_0 = arg_80_0:getConfig("config_id")

			if getProxy(MiniGameProxy):GetHubByHubId(var_80_0).count > 0 then
				return true
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_7DAYSLOGIN] = function(arg_81_0)
			local var_81_0 = arg_81_0:getConfig("config_id")
			local var_81_1 = pg.activity_7_day_sign[var_81_0].front_drops
			local var_81_2 = pg.TimeMgr.GetInstance()
			local var_81_3 = var_81_2:GetServerTime()

			return arg_81_0.data1 < #var_81_1 and not var_81_2:IsSameDay(var_81_3, arg_81_0.data2) and var_81_3 > arg_81_0.data2
		end,
		[ActivityConst.ACTIVITY_TYPE_PT_HEI5] = function(arg_82_0)
			return #arg_82_0:GetHei5UnreceiveAward() > 0
		end,
		[ActivityConst.ACTIVITY_TYPE_TownSkinStory] = function(arg_83_0)
			local var_83_0 = pg.NewStoryMgr.GetInstance()

			if arg_83_0.data1 > 0 and underscore.any(arg_83_0:GetConfigClientSetting("story"), function(arg_84_0)
				return not var_83_0:IsPlayed(arg_84_0[1])
			end) then
				return true
			end
		end,
		[ActivityConst.ACTIVITY_TYPE_MANUAL_SIGN] = function(arg_85_0)
			return arg_85_0:CanGetAward() or not arg_85_0:TodayIsSigned()
		end,
		[ActivityConst.ACTIVITY_TYPE_LOVE_LETTER_MAIL] = function(arg_86_0)
			return getProxy(PlayerProxy):getRawData().level >= arg_86_0:getConfig("config_id") and arg_86_0.data1 == 0
		end,
		[ActivityConst.ACTIVITY_TYPE_ISLAND_GAME_PT] = function(arg_87_0)
			local var_87_0 = pg.island_activity_pt_page[arg_87_0:getIslandConfig("config_id")].task_id
			local var_87_1 = getProxy(IslandProxy):GetIsland():GetTaskAgency()

			return IslandGamePtTemplatePage.ShouldFirstTip(arg_87_0.id) or _.any(var_87_0, function(arg_88_0)
				local var_88_0 = var_87_1:GetTask(arg_88_0)

				return var_88_0 and var_88_0:IsFinish() and not var_87_1:IsFinishTask(arg_88_0)
			end)
		end,
		[ActivityConst.ACTIVITY_TYPE_ISLAND_CHEATE_TAVERN] = function(arg_89_0)
			local var_89_0 = getProxy(ActivityTaskProxy):getTaskById(ActivityConst.ISLAND_BAR_ACT_ID)

			for iter_89_0, iter_89_1 in ipairs(var_89_0) do
				if iter_89_1:getTaskStatus() == 1 then
					return true
				end
			end

			return false
		end,
		[ActivityConst.ACTIVITY_TYPE_REVERSE_PACMAN] = function(arg_90_0)
			print("TODO: 红点功能")

			return false
		end
	}

	return switch(arg_27_0:getConfig("type"), var_0_0.readyToAchieveDic, nil, arg_27_0)
end

function var_0_0.IsShowTipByClient(arg_91_0)
	local var_91_0 = arg_91_0:getConfig("config_client")

	if var_91_0.sub_act_id then
		local var_91_1 = getProxy(ActivityProxy):getActivityById(var_91_0.sub_act_id)

		return var_91_1 and not var_91_1:isEnd() and var_91_1:readyToAchieve()
	elseif var_91_0.is_showMedal then
		local var_91_2 = var_91_0.medal_group_id

		return ActivityMedalGroup.showTip(var_91_2)
	elseif var_91_0.is_clickOnce then
		local var_91_3 = Activity.GetPlayerActivyIDKey(arg_91_0:getConfig("id"))

		return PlayerPrefs.GetInt(var_91_3, 0) == 0
	else
		return false
	end
end

function var_0_0.IsShowTipById(arg_92_0)
	var_0_0.ShowTipTableById = var_0_0.ShowTipTableById or {
		[ActivityConst.ACTIVITY_ID_US_SKIRMISH_RE] = function(arg_93_0)
			local var_93_0 = getProxy(SkirmishProxy)

			var_93_0:UpdateSkirmishProgress()

			local var_93_1 = var_93_0:getRawData()
			local var_93_2 = 0
			local var_93_3 = 0

			for iter_93_0, iter_93_1 in ipairs(var_93_1) do
				local var_93_4 = iter_93_1:GetState()

				var_93_2 = var_93_4 > SkirmishVO.StateInactive and var_93_2 + 1 or var_93_2
				var_93_3 = var_93_4 == SkirmishVO.StateClear and var_93_3 + 1 or var_93_3
			end

			return var_93_3 < var_93_2
		end,
		[ActivityConst.POCKY_SKIN_LOGIN] = function(arg_94_0)
			local var_94_0 = arg_94_0:getConfig("config_client").linkids
			local var_94_1 = getProxy(TaskProxy)
			local var_94_2 = getProxy(ActivityProxy)
			local var_94_3 = var_94_2:getActivityById(var_94_0[1])
			local var_94_4 = var_94_2:getActivityById(var_94_0[2])
			local var_94_5 = var_94_2:getActivityById(var_94_0[3])

			assert(var_94_3 and var_94_4 and var_94_5)

			local function var_94_6()
				return var_94_3 and var_94_3:readyToAchieve()
			end

			local function var_94_7()
				return var_94_4 and var_94_4:readyToAchieve()
			end

			local function var_94_8()
				local var_97_0 = _.flatten(arg_94_0:getConfig("config_data"))

				for iter_97_0 = 1, math.min(#var_97_0, var_94_4.data3) do
					local var_97_1 = var_97_0[iter_97_0]
					local var_97_2 = var_94_1:getTaskById(var_97_1)

					if var_97_2 and var_97_2:isFinish() and not var_97_2:isReceive() then
						return true
					end
				end
			end

			local function var_94_9()
				if not (var_94_5 and var_94_5:readyToAchieve()) or not var_94_3 then
					return false
				end

				local var_98_0 = ActivityPtData.New(var_94_3)

				return var_98_0.level >= #var_98_0.targets
			end

			return var_94_8() or var_94_6() or var_94_7() or var_94_9()
		end,
		[ActivityConst.TOWERCLIMBING_SIGN] = function(arg_99_0)
			local var_99_0 = getProxy(MiniGameProxy):GetHubByHubId(9)
			local var_99_1 = var_99_0.ultimate
			local var_99_2 = var_99_0:getConfig("reward_need")
			local var_99_3 = var_99_0.usedtime

			return var_99_1 == 0 and var_99_2 <= var_99_3
		end,
		[pg.activity_const.NEWYEAR_SNACK_PAGE_ID.act_id] = NewYearSnackPage.IsTip,
		[ActivityConst.WWF_TASK_ID] = WWFPtPage.IsShowRed,
		[ActivityConst.NEWMEIXIV4_SKIRMISH_ID] = NewMeixiV4SkirmishPage.IsShowRed,
		[ActivityConst.JIUJIU_YOYO_ID] = JiujiuYoyoPage.IsShowRed,
		[ActivityConst.SENRANKAGURA_TRAIN_ACT_ID] = SenrankaguraTrainScene.IsShowRed,
		[ActivityConst.DORM_SIGN_ID] = DormSignPage.IsShowRed,
		[ActivityConst.DORM_SIGN_ID_2] = DormSignTwoPage.IsShowRed,
		[ActivityConst.DORM_SIGN_ID_3] = DormSignThirdPage.IsShowRed,
		[ActivityConst.ISLAND_SIGN_ID] = IslandSignPage.IsShowRed,
		[ActivityConst.GOASTSTORYACTIVITY_ID] = GhostSkinPageLayer.IsShowRed,
		[ActivityConst.YUMIA_BASE_ACT_ID] = YoumiyaStrongholdLayer.ShouldShowTip,
		[ActivityConst.NINJA_CITY_MAIN_ACTIVITY_ID] = function(arg_100_0)
			if CityRebuildBookLayer.ShouldShowTip() or CityRebuildTasksLayer.ShouldShowTip() then
				return true
			end

			return false
		end,
		[ActivityConst.MALL_MAIN_ACTIVITY_ID] = function(arg_101_0)
			return AnniversaryNineMainPage.IsTip()
		end,
		[ActivityConst.SAILING_SHIP_3_SKIN_ACT_ID] = SailingShip3SkinLayer.ShouldShowTip,
		[ActivityConst.HelenaPT_ACT_ID] = function(arg_102_0)
			return HelenaScenarioPage:IsShowRed(arg_102_0)
		end,
		[ActivityConst.LOVE_LETTER_LOGIN_ID] = function(arg_103_0)
			local var_103_0 = arg_103_0:getNDay()

			for iter_103_0 = 1, var_103_0 do
				local var_103_1 = arg_103_0:getConfig("config_data")[iter_103_0]
				local var_103_2 = var_103_1 and getProxy(TaskProxy):getTaskVO(var_103_1) or nil

				if var_103_2 and var_103_2:getTaskStatus() == 1 then
					return true
				end
			end

			return false
		end,
		[ActivityConst.WindFogCorridor_SkinStory_MainPage] = function(arg_104_0)
			local var_104_0 = pg.NewStoryMgr.GetInstance()

			if arg_104_0.data1 > 0 and underscore.any(arg_104_0:GetConfigClientSetting("story"), function(arg_105_0)
				return not var_104_0:IsPlayed(arg_105_0[1])
			end) then
				return true
			end

			return WindFogCorridorSkinPageLayer.IsShowRed()
		end
	}

	local var_92_0 = var_0_0.ShowTipTableById[arg_92_0.id]

	return tobool(var_92_0), var_92_0 and var_92_0(arg_92_0)
end

function var_0_0.activityTasksSubTypeFunc(arg_106_0, arg_106_1)
	if arg_106_1 == 1 then
		local var_106_0 = 1
		local var_106_1 = getProxy(TaskProxy)
		local var_106_2 = arg_106_0:getConfig("config_client").unlock_task
		local var_106_3 = arg_106_0:getNDay()
		local var_106_4 = #var_106_2
		local var_106_5 = math.min(var_106_3, var_106_4)
		local var_106_6 = true

		for iter_106_0 = 1, var_106_5 do
			if not var_106_6 then
				break
			end

			var_106_0 = iter_106_0

			if iter_106_0 < var_106_5 then
				for iter_106_1, iter_106_2 in ipairs(var_106_2[iter_106_0]) do
					local var_106_7 = var_106_1:getTaskById(iter_106_2) or var_106_1:getFinishTaskById(iter_106_2)

					if not var_106_7 or var_106_7:getTaskStatus() ~= 2 then
						var_106_6 = false

						break
					end
				end
			end
		end

		local var_106_8 = math.min(var_106_0, var_106_4)

		for iter_106_3, iter_106_4 in ipairs(var_106_2[var_106_8]) do
			local var_106_9 = var_106_1:getTaskById(iter_106_4) or var_106_1:getFinishTaskById(iter_106_4)

			if not var_106_9 then
				return false
			end

			if var_106_9:getTaskStatus() == 1 then
				return true
			end
		end

		if arg_106_0:getConfig("config_client").storys then
			return ActivitySpStoryNode.HasReadableStory(arg_106_0)
		end
	end

	if arg_106_1 == TASK_SUB_TYPE_CLIENT_TRIGGER then
		local var_106_10, var_106_11 = getActivityTask(arg_106_0, true)

		return var_106_10 and (not var_106_11 or var_106_11:getTaskStatus() ~= 2)
	end

	return false
end

function var_0_0.isShow(arg_107_0)
	if LOCK_SKIN_US then
		local var_107_0 = pg.gameset.levellimit_skinstory.key_value
		local var_107_1 = pg.gameset.levellimit_skinstory.description

		if var_107_0 >= getProxy(PlayerProxy):getRawData().level and table.contains(var_107_1, arg_107_0.id) then
			return false
		end
	end

	if arg_107_0:getConfig("is_show") <= 0 then
		return false
	end

	if arg_107_0:isLevelLimited() then
		return false
	end

	if arg_107_0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_RETURN_AWARD then
		return arg_107_0.data1 ~= 0
	elseif arg_107_0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_CLIENT_DISPLAY then
		local var_107_2 = arg_107_0:getConfig("config_client").display_link

		if var_107_2 then
			return underscore.any(var_107_2, function(arg_108_0)
				return arg_108_0[2] == 0 or pg.TimeMgr.GetInstance():inTime(ShopConst.GetShopConfig(arg_108_0[2]).time)
			end)
		end
	elseif arg_107_0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_SURVEY then
		local var_107_3 = getProxy(ActivityProxy)
		local var_107_4 = var_107_3:isSurveyOpen()
		local var_107_5 = var_107_3:isSurveyDone()

		return var_107_4 and not var_107_5
	elseif arg_107_0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_UR_EXCHANGE then
		local var_107_6 = getProxy(ShopsProxy):getActivityShopById(arg_107_0:GetConfigClientSetting("shopId"))

		for iter_107_0, iter_107_1 in ipairs(arg_107_0:GetConfigClientSetting("goodsId")) do
			if var_107_6:GetCommodityById(iter_107_1):canPurchase() then
				return true
			end
		end

		return false
	elseif arg_107_0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TASK_RYZA and table.contains({
		ActivityConst.DORM_SIGN_ID,
		ActivityConst.DORM_SIGN_ID_2,
		ActivityConst.DORM_SIGN_ID_3
	}, arg_107_0:getConfig("id")) then
		return #getProxy(ActivityProxy):getActivityById(arg_107_0:getConfig("id")):getConfig("config_data") ~= #getProxy(ActivityTaskProxy):getFinishTaskById(arg_107_0:getConfig("id"))
	end

	return true
end

function var_0_0.isAfterShow(arg_109_0)
	if arg_109_0.configId == ActivityConst.ISLAND_SIGN_ID then
		local var_109_0 = _.flatten(arg_109_0:getConfig("config_data"))
		local var_109_1 = getProxy(ActivityTaskProxy):GetActivityTasks(arg_109_0.id)

		return _.all(var_109_0, function(arg_110_0)
			local var_110_0 = var_109_1[arg_110_0]

			return var_110_0 and var_110_0:isOver()
		end)
	end

	if arg_109_0.configId == ActivityConst.UR_TASK_ACT_ID or arg_109_0.configId == ActivityConst.SPECIAL_WEAPON_ACT_ID then
		local var_109_2 = getProxy(TaskProxy)

		return underscore.all(arg_109_0:getConfig("config_data")[1], function(arg_111_0)
			local var_111_0 = var_109_2:getTaskVO(arg_111_0)

			return var_111_0 and var_111_0:isReceive()
		end)
	end

	return false
end

function var_0_0.getPageABNames(arg_112_0)
	local var_112_0 = arg_112_0:getConfig("page_info")

	return {
		var_112_0.ui_name,
		var_112_0.ui_name2
	}
end

function var_0_0.checkPageABExist(arg_113_0)
	if not IsUnityEditor then
		return true
	end

	return underscore.all(arg_113_0:getPageABNames(), function(arg_114_0)
		return checkABExist(string.format("ui/%s", arg_114_0))
	end)
end

function var_0_0.getShowPriority(arg_115_0)
	return arg_115_0:getConfig("is_show")
end

function var_0_0.isCorePage(arg_116_0, arg_116_1)
	return arg_116_0:getConfig("page_core") == arg_116_1
end

function var_0_0.GetLeftDay(arg_117_0)
	local var_117_0 = arg_117_0.stopTime - pg.TimeMgr.GetInstance():GetServerTime()

	return math.ceil(var_117_0 / 86400)
end

function var_0_0.left4Day(arg_118_0)
	if arg_118_0.stopTime - pg.TimeMgr.GetInstance():GetServerTime() < 345600 then
		return true
	end

	return false
end

function var_0_0.getAwardInfos(arg_119_0)
	return arg_119_0.data1KeyValueList or {}
end

function var_0_0.updateData(arg_120_0, arg_120_1, arg_120_2)
	if arg_120_0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_LOTTERY then
		if not arg_120_0:getAwardInfos()[arg_120_1] then
			arg_120_0.data1KeyValueList[arg_120_1] = {}
		end

		for iter_120_0, iter_120_1 in ipairs(arg_120_2) do
			if arg_120_0.data1KeyValueList[arg_120_1][iter_120_1] then
				arg_120_0.data1KeyValueList[arg_120_1][iter_120_1] = arg_120_0.data1KeyValueList[arg_120_1][iter_120_1] + 1
			else
				arg_120_0.data1KeyValueList[arg_120_1][iter_120_1] = 1
			end
		end
	end
end

function var_0_0.getTaskShip(arg_121_0)
	return arg_121_0:getConfig("config_client")[1]
end

function var_0_0.getNotificationMsg(arg_122_0)
	local var_122_0 = arg_122_0:getConfig("type")
	local var_122_1 = ActivityProxy.ACTIVITY_SHOW_AWARDS

	if var_122_0 == ActivityConst.ACTIVITY_TYPE_SHOP or var_122_0 == ActivityConst.ACTIVITY_TYPE_SKIN_FAKE_PACKAGE or var_122_0 == ActivityConst.ACTIVITY_TYPE_TIMES_FAKE_PACKAGE then
		var_122_1 = ActivityProxy.ACTIVITY_SHOP_SHOW_AWARDS
	elseif var_122_0 == ActivityConst.ACTIVITY_TYPE_LOTTERY then
		var_122_1 = ActivityProxy.ACTIVITY_LOTTERY_SHOW_AWARDS
	elseif var_122_0 == ActivityConst.ACTIVITY_TYPE_REFLUX then
		var_122_1 = ActivityProxy.ACTIVITY_SHOW_REFLUX_AWARDS
	elseif var_122_0 == ActivityConst.ACTIVITY_TYPE_RED_PACKETS or var_122_0 == ActivityConst.ACTIVITY_TYPE_RED_PACKET_LOTTER then
		var_122_1 = ActivityProxy.ACTIVITY_SHOW_RED_PACKET_AWARDS
	end

	return var_122_1
end

function var_0_0.getDayIndex(arg_123_0)
	local var_123_0 = arg_123_0:getStartTime()
	local var_123_1 = pg.TimeMgr.GetInstance()
	local var_123_2 = var_123_1:GetServerTime()

	return var_123_1:DiffDay(var_123_0, var_123_2) + 1
end

function var_0_0.getStartTime(arg_124_0)
	local var_124_0 = arg_124_0:getStartTimeTable()

	return pg.TimeMgr.GetInstance():parseTimeFromConfig(var_124_0)
end

function var_0_0.getStartTimeTable(arg_125_0)
	local var_125_0
	local var_125_1

	if arg_125_0:getConfig("time") == "stop" then
		local var_125_2 = getProxy(ActivityRemasterProxy):GetActivaingReamsterData()

		if var_125_2 then
			var_125_0 = var_125_2:GetStartTimeTable(arg_125_0.id)
		end
	else
		local var_125_3, var_125_4 = parseTimeConfig(arg_125_0:getConfig("time"))

		if var_125_4 and var_125_4[1] == "newuser" then
			var_125_1 = arg_125_0.stopTime - var_125_4[3] * 86400
		else
			var_125_0 = var_125_3[2]
		end
	end

	if var_125_0 and var_125_0 ~= "" then
		return var_125_0
	end

	local var_125_5 = pg.TimeMgr.GetInstance()
	local var_125_6 = var_125_5:STimeDescS(var_125_1 or var_125_5:GetServerTime(), "*t")

	return {
		{
			var_125_6.year,
			var_125_6.month,
			var_125_6.day
		},
		{
			var_125_6.hour,
			var_125_6.min,
			var_125_6.sec
		}
	}
end

function var_0_0.getNDay(arg_126_0, arg_126_1)
	arg_126_1 = arg_126_1 or arg_126_0:getStartTime()

	local var_126_0 = pg.TimeMgr.GetInstance()

	return var_126_0:DiffDay(arg_126_1, var_126_0:GetServerTime()) + 1
end

function var_0_0.isVariableTime(arg_127_0)
	local var_127_0, var_127_1 = parseTimeConfig(arg_127_0:getConfig("time"))

	return var_127_1 and var_127_1[1] == "newuser"
end

function var_0_0.setSpecialData(arg_128_0, arg_128_1, arg_128_2)
	arg_128_0.speciaData = arg_128_0.speciaData and arg_128_0.speciaData or {}
	arg_128_0.speciaData[arg_128_1] = arg_128_2
end

function var_0_0.getSpecialData(arg_129_0, arg_129_1)
	return arg_129_0.speciaData and arg_129_0.speciaData[arg_129_1] and arg_129_0.speciaData[arg_129_1] or nil
end

function var_0_0.canPermanentFinish(arg_130_0)
	local var_130_0 = arg_130_0:getConfig("type")

	if var_130_0 == ActivityConst.ACTIVITY_TYPE_TASK_LIST then
		local var_130_1 = arg_130_0:getConfig("config_data")
		local var_130_2 = getProxy(TaskProxy)

		return underscore.all(underscore.flatten({
			var_130_1[#var_130_1]
		}), function(arg_131_0)
			return var_130_2:getFinishTaskById(arg_131_0) ~= nil
		end)
	elseif var_130_0 == ActivityConst.ACTIVITY_TYPE_PT_BUFF or var_130_0 == ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2 then
		local var_130_3 = ActivityPtData.New(arg_130_0)

		return var_130_3.level >= #var_130_3.targets
	end

	return false
end

function var_0_0.GetShopTime(arg_132_0)
	local var_132_0 = pg.TimeMgr.GetInstance()
	local var_132_1 = arg_132_0:getStartTime()
	local var_132_2 = arg_132_0.stopTime
	local var_132_3 = var_132_0:STimeDescS(var_132_2, "*t")

	if var_132_3.hour == 0 and var_132_3.min == 0 and var_132_3.sec == 0 then
		return var_132_0:STimeDescS(var_132_1, "%y.%m.%d") .. " - " .. string.format("%s.%s.%s", var_132_3.year, var_132_3.month, var_132_3.day - 1)
	else
		return var_132_0:STimeDescS(var_132_1, "%y.%m.%d") .. " - " .. var_132_0:STimeDescS(var_132_2, "%y.%m.%d")
	end
end

function var_0_0.IsActivityReady(arg_133_0)
	return arg_133_0 and not arg_133_0:isEnd() and arg_133_0:readyToAchieve()
end

function var_0_0.NeedLoginRedPoint(arg_134_0)
	return PlayerPrefs.GetString(arg_134_0:GetLoginRedPointKey(), "") ~= arg_134_0:GetLoginRedPointValue()
end

function var_0_0.SetLoginRedPoint(arg_135_0)
	PlayerPrefs.SetString(arg_135_0:GetLoginRedPointKey(), arg_135_0:GetLoginRedPointValue())
end

function var_0_0.GetLoginRedPointValue(arg_136_0)
	return pg.TimeMgr.GetInstance():STimeDescC(pg.TimeMgr.GetInstance():GetServerTime(), "%Y/%m/%d")
end

function var_0_0.GetLoginRedPointKey(arg_137_0)
	local var_137_0 = arg_137_0:GetPlayerID()

	return string.format("%s_%s", var_137_0, arg_137_0.id)
end

function var_0_0.GetPlayerID(arg_138_0)
	return getProxy(PlayerProxy):getPlayerId()
end

function var_0_0.GetConfigClientSetting(arg_139_0, arg_139_1)
	return arg_139_0:getConfig("config_client")[arg_139_1]
end

function var_0_0.IsMaintenanceFinish(arg_140_0)
	return not arg_140_0:GetConfigClientSetting("no_maintenance")
end

function var_0_0.GetPlayerActivyIDKey(arg_141_0)
	local var_141_0 = getProxy(PlayerProxy):getPlayerId()

	return "Activity_PlayerPrefs_PlayerId_" .. var_141_0 .. "ActivityID_" .. arg_141_0
end

function var_0_0.GetConfigClientPTDrop(arg_142_0)
	if arg_142_0:isEnd() then
		return nil
	end

	if arg_142_0:GetConfigClientSetting("PT_ACT") then
		local var_142_0 = getProxy(ActivityProxy):getActivityById(arg_142_0:GetConfigClientSetting("PT_ACT"))

		return var_142_0 and var_142_0:GetPTDrop() or nil
	elseif arg_142_0:GetConfigClientSetting("PTID") then
		return Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = arg_142_0:GetConfigClientSetting("PTID")
		})
	elseif arg_142_0:GetConfigClientSetting("ptId") then
		return Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = arg_142_0:GetConfigClientSetting("ptId")
		})
	end

	return nil
end

function var_0_0.GetConfigClientPTActivity(arg_143_0)
	if arg_143_0:isEnd() then
		return nil
	end

	if arg_143_0:GetConfigClientSetting("PT_ACT") then
		return getProxy(ActivityProxy):getActivityById(arg_143_0:GetConfigClientSetting("PT_ACT"))
	else
		local var_143_0 = arg_143_0:GetConfigClientPTDrop()

		return var_143_0 and getProxy(ActivityProxy):GetPTActivityByRes(var_143_0) or nil
	end
end

local function var_0_2(arg_144_0)
	local var_144_0 = pg.TimeMgr.GetInstance():STimeDescC(arg_144_0.stopTime, "%Y/%m/%d/%H/%M/%S")
	local var_144_1 = string.split(var_144_0, "/")
	local var_144_2 = arg_144_0:getStartTimeTable()
	local var_144_3 = (arg_144_0:getConfig("config_client").natural_expire or 0) == var_0_0.MAINTAIN

	return GetActTimeDesc(false, var_144_3, var_144_2[1][2], var_144_2[1][3], var_144_1[2], var_144_1[3], var_144_1[4], var_144_1[5], var_144_1[6])
end

function var_0_0.GetActivityTimeStr(arg_145_0, arg_145_1)
	local var_145_0 = arg_145_0

	if var_145_0:getConfig("time") == "stop" then
		local var_145_1 = getProxy(ActivityRemasterProxy):GetActivaingReamsterData()

		if not var_145_1 then
			return ""
		end

		return var_145_1:GetActivityTimeDesc(var_145_0.id)
	elseif arg_145_1 then
		return ""
	else
		return var_0_2(var_145_0)
	end
end

return var_0_0
