local var_0_0 = class("ActivityProxy", import(".NetProxy"))

var_0_0.ACTIVITY_ADDED = "ActivityProxy ACTIVITY_ADDED"
var_0_0.ACTIVITY_UPDATED = "ActivityProxy ACTIVITY_UPDATED"
var_0_0.ACTIVITY_DELETED = "ActivityProxy ACTIVITY_DELETED"
var_0_0.ACTIVITY_END = "ActivityProxy ACTIVITY_END"
var_0_0.ACTIVITY_OPERATION_DONE = "ActivityProxy ACTIVITY_OPERATION_DONE"
var_0_0.ACTIVITY_SHOW_AWARDS = "ActivityProxy ACTIVITY_SHOW_AWARDS"
var_0_0.ACTIVITY_SHOP_SHOW_AWARDS = "ActivityProxy ACTIVITY_SHOP_SHOW_AWARDS"
var_0_0.ACTIVITY_SHOW_BB_RESULT = "ActivityProxy ACTIVITY_SHOW_BB_RESULT"
var_0_0.ACTIVITY_LOTTERY_SHOW_AWARDS = "ActivityProxy ACTIVITY_LOTTERY_SHOW_AWARDS"
var_0_0.ACTIVITY_HITMONSTER_SHOW_AWARDS = "ActivityProxy ACTIVITY_HITMONSTER_SHOW_AWARDS"
var_0_0.ACTIVITY_SHOW_REFLUX_AWARDS = "ActivityProxy ACTIVITY_SHOW_REFLUX_AWARDS"
var_0_0.ACTIVITY_OPERATION_ERRO = "ActivityProxy ACTIVITY_OPERATION_ERRO"
var_0_0.ACTIVITY_SHOW_LOTTERY_AWARD_RESULT = "ActivityProxy ACTIVITY_SHOW_LOTTERY_AWARD_RESULT"
var_0_0.ACTIVITY_SHOW_RED_PACKET_AWARDS = "ActivityProxy ACTIVITY_SHOW_RED_PACKET_AWARDS"
var_0_0.ACTIVITY_SHOW_SHAKE_BEADS_RESULT = "ActivityProxy ACTIVITY_SHOW_SHAKE_BEADS_RESULT"
var_0_0.ACTIVITY_EXCHANGE_RESOURCES = "ActivityProxy ACTIVITY_EXCHANGE_RESOURCES"
var_0_0.UPDATED_TIP = "ActivityProxy UPDATED_TIP"
var_0_0.ACTIVITY_PT_ID = 110

function var_0_0.register(arg_1_0)
	arg_1_0:on(11200, function(arg_2_0)
		local var_2_0

		if arg_1_0.data and next(arg_1_0.data) then
			var_2_0 = {}

			for iter_2_0, iter_2_1 in pairs(arg_1_0.data) do
				var_2_0[iter_2_1.id] = iter_2_1:isLevelLimited()
			end
		end

		arg_1_0.data = {}
		arg_1_0.params = {}
		arg_1_0.hxList = {}
		arg_1_0.stopList = {}

		if arg_2_0.hx_list then
			for iter_2_2, iter_2_3 in ipairs(arg_2_0.hx_list) do
				table.insert(arg_1_0.hxList, iter_2_3)
			end
		end

		for iter_2_4, iter_2_5 in ipairs(arg_2_0.activity_list) do
			if not pg.activity_template[iter_2_5.id] then
				Debugger.LogError("活动acvitity_template不存在: " .. iter_2_5.id)
			else
				local var_2_1 = Activity.Create(iter_2_5)
				local var_2_2 = var_2_1:getConfig("type")

				if var_2_2 == ActivityConst.ACTIVITY_TYPE_PARAMETER then
					arg_1_0:addActivityParameter(var_2_1)
				elseif var_2_2 == ActivityConst.ACTIVITY_TYPE_EVENT_SINGLE then
					arg_1_0:CheckDailyEventRequest(var_2_1)
				else
					arg_1_0:CheckCreateActivityFleet(var_2_1, iter_2_5)
				end

				arg_1_0.data[iter_2_5.id] = var_2_1

				if var_2_1.stopTime > 0 then
					table.insert(arg_1_0.stopList, {
						var_2_1.stopTime,
						var_2_1.id
					})
					table.sort(arg_1_0.stopList, CompareFuncs({
						function(arg_3_0)
							return arg_3_0[1]
						end
					}))
				end
			end
		end

		local var_2_3 = arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)

		if var_2_3 and not var_2_3:isEnd() then
			arg_1_0:sendNotification(GAME.CHALLENGE2_INFO, {})
		end

		local var_2_4 = arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_TASK_LIST_MONITOR)

		if var_2_4 and not var_2_4:isEnd() and var_2_4.data1 == 0 then
			arg_1_0:monitorTaskList(var_2_4)
		end

		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inElite")
		;(function()
			local var_4_0 = arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

			if not var_4_0 then
				return
			end

			arg_1_0:sendNotification(GAME.REQUEST_ATELIER, var_4_0.id)
		end)()

		local var_2_5 = arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_COLLECTION_EVENT)

		if var_2_5 and not var_2_5:isEnd() then
			getProxy(EventProxy):CheckAddActivityEvent()
		end

		BuffHelper.GetAllBuff()

		if var_2_0 then
			local var_2_6 = {}
			local var_2_7 = {}

			for iter_2_6, iter_2_7 in pairs(arg_1_0.data) do
				if iter_2_7:getConfig("is_show") > 0 then
					local var_2_8 = iter_2_7:isLevelLimited()

					if var_2_8 and not var_2_0[iter_2_6] then
						table.insert(var_2_6, iter_2_6)
					end

					if not var_2_8 and var_2_0[iter_2_6] then
						table.insert(var_2_7, iter_2_6)
					end
				end
			end

			if #var_2_6 > 0 or #var_2_7 > 0 then
				arg_1_0:sendNotification(GAME.ACTIVITY_PAGE_SYNC, {
					addIds = var_2_7,
					removeIds = var_2_6,
					reason = ActivityConst.PAGE_SYNC_REASON.GMT_LEVEL_LIMIT
				})
			end
		end
	end)
	arg_1_0:on(11201, function(arg_5_0)
		local var_5_0 = Activity.Create(arg_5_0.activity_info)

		assert(var_5_0.id, "should exist activity")

		local var_5_1 = var_5_0:getConfig("type")

		if var_5_1 == ActivityConst.ACTIVITY_TYPE_PARAMETER then
			arg_1_0:addActivityParameter(var_5_0)
		end

		if not arg_1_0.data[var_5_0.id] or var_5_1 == ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2 then
			arg_1_0:CheckCreateActivityFleet(var_5_0, arg_5_0.activity_info)
		end

		if not arg_1_0.data[var_5_0.id] then
			arg_1_0:addActivity(var_5_0)
		else
			arg_1_0:updateActivity(var_5_0)
		end

		arg_1_0:sendNotification(GAME.ACTIVITY_BE_UPDATED, {
			activity = var_5_0
		})
	end)
	arg_1_0:on(40009, function(arg_6_0)
		local var_6_0 = arg_1_0:GetBossActivityByChapterId(arg_6_0.arg1) or arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB)
		local var_6_1

		if var_6_0 then
			var_6_1 = var_6_0:GetSeriesData()
		end

		local var_6_2 = BossRushSettlementCommand.ConcludeEXP(arg_6_0, var_6_0, var_6_1 and var_6_1:GetBattleStatistics())

		;(function()
			arg_1_0:GetBossRushRuntime(var_6_0.id).settlementData = var_6_2
		end)()
	end)
	arg_1_0:on(24100, function(arg_8_0)
		(function()
			local var_9_0 = arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_EXTRA_BOSSRUSH_RANK)

			if not var_9_0 then
				return
			end

			var_9_0:Record(arg_8_0.score)
			arg_1_0:updateActivity(var_9_0)
		end)()

		local var_8_0 = arg_1_0:getActivityById(arg_8_0.act_id)

		if not var_8_0 then
			return
		end

		local var_8_1 = var_8_0:GetSeriesData()

		if not var_8_1 then
			return
		end

		var_8_1:AddEXScore(arg_8_0)
		arg_1_0:updateActivity(var_8_0)
	end)
	arg_1_0:on(11028, function(arg_10_0)
		print("接受到问卷状态", arg_10_0.result)

		if arg_10_0.result == 0 then
			arg_1_0:setSurveyState(arg_10_0.result)
		elseif arg_10_0.result > 0 then
			arg_1_0:setSurveyState(arg_10_0.result)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", arg_10_0.result))
		end
	end)
	arg_1_0:on(26033, function(arg_11_0)
		local var_11_0 = arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)

		if not var_11_0 then
			return
		end

		local var_11_1 = arg_11_0.point
		local var_11_2 = var_11_0:UpdateHighestScore(var_11_1)

		arg_1_0:GetActivityBossRuntime(var_11_0.id).spScore = {
			score = var_11_1,
			new = var_11_2
		}

		arg_1_0:updateActivity(var_11_0)
	end)

	arg_1_0.requestTime = {}
	arg_1_0.extraDatas = {}
end

function var_0_0.remove(arg_12_0)
	BuffHelper.ClearAllCache()
end

function var_0_0.timeCall(arg_13_0)
	return {
		[ProxyRegister.DayCall] = function(arg_14_0)
			for iter_14_0, iter_14_1 in pairs(arg_13_0.data) do
				if not iter_14_1:isEnd() then
					switch(iter_14_1:getConfig("type"), {
						[ActivityConst.ACTIVITY_TYPE_7DAYSLOGIN] = function()
							iter_14_1.autoActionForbidden = false

							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_PROGRESSLOGIN] = function()
							iter_14_1.autoActionForbidden = false

							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_MONTHSIGN] = function()
							iter_14_1.autoActionForbidden = false

							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_REFLUX] = function()
							iter_14_1.data1KeyValueList = {
								{}
							}
							iter_14_1.autoActionForbidden = false

							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_HITMONSTERNIAN] = function()
							iter_14_1.autoActionForbidden = false

							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_BB] = function()
							iter_14_1.data2 = 0
							iter_14_1.autoActionForbidden = false

							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_LOTTERY_AWARD] = function()
							iter_14_1.data2 = 0
							iter_14_1.autoActionForbidden = false

							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_BOSSRUSH] = function()
							local var_22_0 = iter_14_1:GetUsedBonus()

							table.Foreach(var_22_0, function(arg_23_0, arg_23_1)
								var_22_0[arg_23_0] = 0
							end)
							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE] = function()
							local var_24_0 = iter_14_1:GetDailyCounts()

							table.Foreach(var_24_0, function(arg_25_0, arg_25_1)
								var_24_0[arg_25_0] = 0
							end)
							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE] = function()
							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_MANUAL_SIGN] = function()
							arg_13_0:sendNotification(GAME.ACT_MANUAL_SIGN, {
								activity_id = iter_14_1.id,
								cmd = ManualSignActivity.OP_SIGN
							})
						end,
						[ActivityConst.ACTIVITY_TYPE_TURNTABLE] = function()
							local var_28_0 = iter_14_1:getConfig("config_id")
							local var_28_1 = pg.activity_event_turning[var_28_0]

							if var_28_1.total_num <= iter_14_1.data3 then
								return
							end

							local var_28_2 = var_28_1.task_table[iter_14_1.data4]

							if not var_28_2 then
								return
							end

							local var_28_3 = getProxy(TaskProxy)

							for iter_28_0, iter_28_1 in ipairs(var_28_2) do
								if (var_28_3:getTaskById(iter_28_1) or var_28_3:getFinishTaskById(iter_28_1)):getTaskStatus() ~= 2 then
									return
								end
							end

							arg_13_0:sendNotification(GAME.ACTIVITY_OPERATION, {
								cmd = 2,
								activity_id = iter_14_1.id
							})
						end,
						[ActivityConst.ACTIVITY_TYPE_MONOPOLY] = function()
							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_CHALLENGE] = function()
							arg_13_0:sendNotification(GAME.CHALLENGE2_INFO, {})
						end,
						[ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2] = function()
							local var_31_0 = iter_14_1.data1KeyValueList[1]
							local var_31_1 = pg.activity_event_worldboss[iter_14_1:getConfig("config_id")]

							if var_31_1 then
								for iter_31_0, iter_31_1 in ipairs(var_31_1.normal_expedition_drop_num or {}) do
									for iter_31_2, iter_31_3 in ipairs(iter_31_1[1]) do
										var_31_0[iter_31_3] = iter_31_1[2] or 0
									end
								end
							end

							arg_13_0:updateActivity(iter_14_1)
						end,
						[ActivityConst.ACTIVITY_TYPE_RANDOM_DAILY_TASK] = function()
							local var_32_0 = pg.TimeMgr.GetInstance():GetServerTime()

							if pg.TimeMgr.GetInstance():IsSameDay(iter_14_1.data1, var_32_0) then
								return
							end

							pg.m02:sendNotification(GAME.ACT_RANDOM_DAILY_TASK, {
								activity_id = iter_14_1.id,
								cmd = ActivityConst.RANDOM_DAILY_TASK_OP_RANDOM
							})
						end,
						[ActivityConst.ACTIVITY_TYPE_EVENT_SINGLE] = function()
							arg_13_0:sendNotification(GAME.SINGLE_EVENT_REFRESH, {
								actId = iter_14_1.id
							})
						end,
						[ActivityConst.ACTIVITY_TYPE_LOVE_LETTER_UP] = function()
							iter_14_1:DayReset()
							arg_13_0:updateActivity(iter_14_1)
						end
					})
				end
			end
		end,
		[ProxyRegister.SecondCall] = function(arg_35_0)
			for iter_35_0, iter_35_1 in pairs(arg_13_0.data) do
				if not iter_35_1:isEnd() then
					switch(iter_35_1:getConfig("type"), {
						[ActivityConst.ACTIVITY_TYPE_TOWN] = function()
							iter_35_1:UpdateTime()
						end,
						[ActivityConst.ACTIVITY_TYPE_TOWN2] = function()
							iter_35_1:UpdateTime()
						end
					})
				end
			end

			if not arg_13_0.stopList then
				return
			end

			local var_35_0 = pg.TimeMgr.GetInstance():GetServerTime()

			while #arg_13_0.stopList > 0 and var_35_0 >= arg_13_0.stopList[1][1] do
				local var_35_1, var_35_2 = unpack(table.remove(arg_13_0.stopList, 1))
				local var_35_3 = arg_13_0.data[var_35_2]

				switch(var_35_3:getConfig("type"), {
					[ActivityConst.ACTIVITY_TYPE_MILITARY_EXERCISE] = function()
						getProxy(MilitaryExerciseProxy):setSeasonOver()
					end,
					[ActivityConst.ACTIVITY_TYPE_NPC_COLLECTION] = function()
						local var_39_0 = getProxy(BayProxy):getShipById(var_35_3.data2)

						if var_39_0 and var_39_0:isActivityNpc() then
							arg_13_0:sendNotification(GAME.SEND_CMD, {
								cmd = "kick"
							})
						end
					end,
					[ActivityConst.ACTIVITY_TYPE_TASKS] = function()
						local var_40_0 = getProxy(TaskProxy)

						for iter_40_0, iter_40_1 in ipairs(var_35_3:getConfig("config_data")) do
							var_40_0:deleteTaskById(iter_40_1)
						end
					end
				})
				pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inActivity")
				arg_13_0:sendNotification(var_0_0.ACTIVITY_END, var_35_2)
			end
		end
	}
end

function var_0_0.getAliveActivityByType(arg_41_0, arg_41_1)
	for iter_41_0, iter_41_1 in pairs(arg_41_0.data) do
		if iter_41_1:getConfig("type") == arg_41_1 and not iter_41_1:isEnd() then
			return iter_41_1
		end
	end
end

function var_0_0.getActivityByType(arg_42_0, arg_42_1)
	for iter_42_0, iter_42_1 in pairs(arg_42_0.data) do
		if iter_42_1:getConfig("type") == arg_42_1 then
			return iter_42_1
		end
	end
end

function var_0_0.getActivitiesByType(arg_43_0, arg_43_1)
	local var_43_0 = {}

	for iter_43_0, iter_43_1 in pairs(arg_43_0.data) do
		if iter_43_1:getConfig("type") == arg_43_1 then
			table.insert(var_43_0, iter_43_1)
		end
	end

	return var_43_0
end

function var_0_0.getActivitiesByTypes(arg_44_0, arg_44_1)
	local var_44_0 = {}

	for iter_44_0, iter_44_1 in ipairs(arg_44_1) do
		var_44_0[iter_44_1] = true
	end

	local var_44_1 = {}

	for iter_44_2, iter_44_3 in pairs(arg_44_0.data) do
		if var_44_0[iter_44_3:getConfig("type")] then
			table.insert(var_44_1, iter_44_3)
		end
	end

	return var_44_1
end

function var_0_0.getMilitaryExerciseActivity(arg_45_0)
	local var_45_0

	for iter_45_0, iter_45_1 in pairs(arg_45_0.data) do
		if iter_45_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_MILITARY_EXERCISE then
			var_45_0 = iter_45_1

			break
		end
	end

	return Clone(var_45_0)
end

function var_0_0.getPanelActivities(arg_46_0)
	local function var_46_0(arg_47_0)
		local var_47_0 = arg_47_0:getConfig("type")
		local var_47_1 = arg_47_0:isShow() and not arg_47_0:isAfterShow() and arg_47_0:isCorePage("")

		if var_47_1 then
			if var_47_0 == ActivityConst.ACTIVITY_TYPE_CHARGEAWARD then
				var_47_1 = arg_47_0.data2 == 0
			elseif var_47_0 == ActivityConst.ACTIVITY_TYPE_PROGRESSLOGIN then
				var_47_1 = arg_47_0.data1 < 7 or not arg_47_0.achieved
			elseif var_47_0 == ActivityConst.ACTIVITY_TYPE_SURVEY then
				var_47_1 = PLATFORM ~= PLATFORM_OPENHARMONY
			end
		end

		return var_47_1 and not arg_47_0:isEnd()
	end

	local var_46_1 = {}

	for iter_46_0, iter_46_1 in pairs(arg_46_0.data) do
		if var_46_0(iter_46_1) then
			table.insert(var_46_1, iter_46_1)
		end
	end

	table.sort(var_46_1, CompareFuncs({
		function(arg_48_0)
			return -arg_48_0:getConfig("login_pop")
		end,
		function(arg_49_0)
			return arg_49_0.id
		end
	}))

	return var_46_1
end

function var_0_0.getCorePanelActivities(arg_50_0, arg_50_1)
	local var_50_0 = {}

	for iter_50_0, iter_50_1 in pairs(arg_50_0.data) do
		if iter_50_1:isShow() and iter_50_1:isCorePage(arg_50_1) then
			table.insert(var_50_0, iter_50_1)
		end
	end

	table.sort(var_50_0, CompareFuncs({
		function(arg_51_0)
			return -arg_51_0:getConfig("login_pop")
		end,
		function(arg_52_0)
			return arg_52_0.id
		end
	}))

	return var_50_0
end

function var_0_0.getIslandPanelActivities(arg_53_0)
	local function var_53_0(arg_54_0)
		local var_54_0 = arg_54_0:getConfig("type")
		local var_54_1 = arg_54_0:isIslandShow()

		if var_54_1 and var_54_0 == ActivityConst.ACTIVITY_TYPE_SURVEY then
			local var_54_2 = arg_53_0:isSurveyOpen()
			local var_54_3 = arg_53_0:isSurveyDone()

			var_54_1 = var_54_2 and not var_54_3

			if PLATFORM == PLATFORM_OPENHARMONY then
				var_54_1 = false
			end
		end

		return var_54_1 and not arg_54_0:isEnd()
	end

	local var_53_1 = {}

	for iter_53_0, iter_53_1 in pairs(arg_53_0.data) do
		if var_53_0(iter_53_1) then
			table.insert(var_53_1, iter_53_1)
		end
	end

	return var_53_1
end

function var_0_0.checkHxActivity(arg_55_0, arg_55_1)
	if arg_55_0.hxList and #arg_55_0.hxList > 0 then
		for iter_55_0 = 1, #arg_55_0.hxList do
			if arg_55_0.hxList[iter_55_0] == arg_55_1 then
				return true
			end
		end
	end

	return false
end

function var_0_0.getBannerDisplays(arg_56_0)
	local var_56_0 = _(pg.activity_banner.all):chain():map(function(arg_57_0)
		return pg.activity_banner[arg_57_0]
	end):filter(function(arg_58_0)
		return pg.TimeMgr.GetInstance():inTime(arg_58_0.time) and arg_58_0.type ~= GAMEUI_BANNER_9 and arg_58_0.type ~= GAMEUI_BANNER_11 and arg_58_0.type ~= GAMEUI_BANNER_10 and arg_58_0.type ~= GAMEUI_BANNER_12 and arg_58_0.type ~= GAMEUI_BANNER_13
	end):value()
	local var_56_1 = getProxy(ActivityRemasterProxy):GetBanners()

	for iter_56_0, iter_56_1 in ipairs(var_56_1) do
		local var_56_2 = pg.activity_banner[iter_56_1]

		if not table.contains(var_56_0, var_56_2) then
			table.insert(var_56_0, var_56_2)
		end
	end

	local var_56_3 = _.select(var_56_0, function(arg_59_0)
		local var_59_0 = arg_59_0.platform

		if var_59_0 and type(var_59_0) == "table" and #var_59_0 > 0 then
			return table.contains(var_59_0, PLATFORM)
		end

		return true
	end)
	local var_56_4 = pg.SdkMgr.GetInstance():GetChannelUIDIncludeHarmony()
	local var_56_5 = _.select(var_56_3, function(arg_60_0)
		local var_60_0 = arg_60_0.channel

		if var_60_0 and type(var_60_0) == "table" and #var_60_0 > 0 then
			return table.contains(var_60_0, var_56_4)
		end

		return true
	end)

	return _.filter(var_56_5, function(arg_61_0)
		return arg_61_0.type ~= GAMEUI_BANNER_3 or not arg_56_0:IsActivityLevelLimited(tonumber(arg_61_0.param))
	end)
end

function var_0_0.IsActivityLevelLimited(arg_62_0, arg_62_1)
	local var_62_0 = arg_62_1 and arg_62_0:getActivityById(arg_62_1)

	return var_62_0 ~= nil and var_62_0:isLevelLimited()
end

function var_0_0.OnPlayerLevelChanged(arg_63_0, arg_63_1, arg_63_2)
	if not arg_63_0.data or arg_63_1 == arg_63_2 then
		return
	end

	local var_63_0 = {}
	local var_63_1 = {}

	for iter_63_0, iter_63_1 in pairs(arg_63_0.data) do
		local var_63_2 = iter_63_1:isLevelLimited(arg_63_1)
		local var_63_3 = iter_63_1:isLevelLimited(arg_63_2)

		if var_63_2 and not var_63_3 then
			table.insert(var_63_0, iter_63_0)
		end

		if not var_63_2 and var_63_3 then
			table.insert(var_63_1, iter_63_0)
		end
	end

	if #var_63_0 > 0 or #var_63_1 > 0 then
		arg_63_0:sendNotification(GAME.ACTIVITY_PAGE_SYNC, {
			addIds = var_63_0,
			removeIds = var_63_1,
			reason = ActivityConst.PAGE_SYNC_REASON.PLAYER_LEVEL_UP
		})
	end
end

function var_0_0.getActiveBannerByType(arg_64_0, arg_64_1)
	local var_64_0 = pg.activity_banner.get_id_list_by_type[arg_64_1]

	if not var_64_0 then
		return nil
	end

	for iter_64_0, iter_64_1 in ipairs(var_64_0) do
		local var_64_1 = pg.activity_banner[iter_64_1]

		if pg.TimeMgr.GetInstance():inTime(var_64_1.time) then
			return var_64_1
		end
	end

	return nil
end

function var_0_0.getNoticeBannerDisplays(arg_65_0)
	return _.map(pg.activity_banner_notice.all, function(arg_66_0)
		return pg.activity_banner_notice[arg_66_0]
	end)
end

function var_0_0.findNextAutoActivity(arg_67_0, arg_67_1)
	local var_67_0
	local var_67_1 = pg.TimeMgr.GetInstance()
	local var_67_2 = var_67_1:GetServerTime()
	local var_67_3 = arg_67_1 and arg_67_1 ~= "" and arg_67_0:getCorePanelActivities(arg_67_1) or arg_67_0:getPanelActivities()

	for iter_67_0, iter_67_1 in ipairs(var_67_3) do
		if not iter_67_1.autoActionForbidden then
			local var_67_4 = iter_67_1:getConfig("type")

			if var_67_4 == ActivityConst.ACTIVITY_TYPE_7DAYSLOGIN then
				local var_67_5 = iter_67_1:getConfig("config_client")

				if var_67_5 and var_67_5.manulSign == true then
					-- block empty
				else
					local var_67_6 = iter_67_1:getConfig("config_id")
					local var_67_7 = pg.activity_7_day_sign[var_67_6].front_drops

					if iter_67_1.data1 < #var_67_7 and not var_67_1:IsSameDay(var_67_2, iter_67_1.data2) and var_67_2 > iter_67_1.data2 then
						var_67_0 = iter_67_1

						break
					end
				end
			elseif var_67_4 == ActivityConst.ACTIVITY_TYPE_PROGRESSLOGIN then
				local var_67_8 = getProxy(ChapterProxy)

				if iter_67_1.data1 < 7 and not var_67_1:IsSameDay(var_67_2, iter_67_1.data2) or iter_67_1.data1 == 7 and not iter_67_1.achieved and var_67_8:isClear(204) then
					var_67_0 = iter_67_1

					break
				end
			elseif var_67_4 == ActivityConst.ACTIVITY_TYPE_MONTHSIGN then
				local var_67_9 = pg.TimeMgr.GetInstance():STimeDescS(var_67_2, "*t")

				iter_67_1:setSpecialData("reMonthSignDay", nil)

				if var_67_9.year ~= iter_67_1.data1 or var_67_9.month ~= iter_67_1.data2 then
					iter_67_1.data1 = var_67_9.year
					iter_67_1.data2 = var_67_9.month
					iter_67_1.data1_list = {}
					var_67_0 = iter_67_1

					break
				elseif not table.contains(iter_67_1.data1_list, var_67_9.day) then
					var_67_0 = iter_67_1

					break
				elseif var_67_9.day > #iter_67_1.data1_list and pg.activity_month_sign[iter_67_1.data2].resign_count > iter_67_1.data3 then
					for iter_67_2 = var_67_9.day, 1, -1 do
						if not table.contains(iter_67_1.data1_list, iter_67_2) then
							iter_67_1:setSpecialData("reMonthSignDay", iter_67_2)

							break
						end
					end

					var_67_0 = iter_67_1
				end
			elseif iter_67_1.id == ActivityConst.SHADOW_PLAY_ID and iter_67_1.clientData1 == 0 then
				local var_67_10 = iter_67_1:getConfig("config_data")[1]
				local var_67_11 = getProxy(TaskProxy)
				local var_67_12 = var_67_11:getTaskById(var_67_10) or var_67_11:getFinishTaskById(var_67_10)

				if var_67_12 and not var_67_12:isReceive() then
					var_67_0 = iter_67_1

					break
				end
			end
		end
	end

	if not var_67_0 then
		for iter_67_3, iter_67_4 in pairs(arg_67_0.data) do
			if not iter_67_4:isShow() and iter_67_4:getConfig("type") == ActivityConst.ACTIVITY_TYPE_7DAYSLOGIN then
				local var_67_13 = iter_67_4:getConfig("config_id")
				local var_67_14 = pg.activity_7_day_sign[var_67_13].front_drops

				if iter_67_4.data1 < #var_67_14 and not var_67_1:IsSameDay(var_67_2, iter_67_4.data2) and var_67_2 > iter_67_4.data2 and not iter_67_4:isLevelLimited() then
					var_67_0 = iter_67_4

					break
				end
			end
		end
	end

	return var_67_0
end

function var_0_0.findRefluxAutoActivity(arg_68_0)
	local var_68_0 = arg_68_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_REFLUX)

	if var_68_0 and not var_68_0:isEnd() and not var_68_0.autoActionForbidden then
		local var_68_1 = pg.TimeMgr.GetInstance()

		if var_68_0.data1_list[2] < #pg.return_sign_template.all and not var_68_1:IsSameDay(var_68_1:GetServerTime(), var_68_0.data1_list[1]) then
			return 1
		end
	end
end

function var_0_0.existRefluxAwards(arg_69_0)
	local var_69_0 = arg_69_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_REFLUX)

	if var_69_0 and not var_69_0:isEnd() then
		local var_69_1 = pg.return_pt_template

		for iter_69_0 = #var_69_1.all, 1, -1 do
			local var_69_2 = var_69_1.all[iter_69_0]
			local var_69_3 = var_69_1[var_69_2]

			if var_69_0.data3 >= var_69_3.pt_require and var_69_2 > var_69_0.data4 then
				return true
			end
		end

		local var_69_4 = getProxy(TaskProxy)
		local var_69_5 = _(var_69_0:getConfig("config_data")[7]):chain():map(function(arg_70_0)
			return arg_70_0[2]
		end):flatten():map(function(arg_71_0)
			return var_69_4:getTaskById(arg_71_0) or var_69_4:getFinishTaskById(arg_71_0) or false
		end):filter(function(arg_72_0)
			return not not arg_72_0
		end):value()

		if _.any(var_69_5, function(arg_73_0)
			return arg_73_0:getTaskStatus() == 1
		end) then
			return true
		end
	end
end

function var_0_0.getActivityById(arg_74_0, arg_74_1)
	return Clone(arg_74_0.data[arg_74_1])
end

function var_0_0.RawGetActivityById(arg_75_0, arg_75_1)
	return arg_75_0.data[arg_75_1]
end

function var_0_0.updateActivity(arg_76_0, arg_76_1)
	assert(arg_76_0.data[arg_76_1.id], "activity should exist" .. arg_76_1.id)
	assert(isa(arg_76_1, Activity), "activity should instance of Activity")

	local var_76_0 = arg_76_0.data[arg_76_1.id]

	if isa(arg_76_1, CrusingActivity) or isa(arg_76_1, Hei5Activity) then
		local var_76_1 = arg_76_1:GetUpdateToastData(var_76_0)

		if var_76_1 then
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_CRUSING, var_76_1)
		end
	end

	arg_76_0.data[arg_76_1.id] = arg_76_1

	arg_76_0:sendNotification(var_0_0.ACTIVITY_UPDATED, arg_76_1:clone())
	arg_76_0:sendNotification(GAME.SYN_GRAFTING_ACTIVITY, {
		id = arg_76_1.id
	})
	BuffHelper.GenBuffsForActivity(arg_76_1)
end

function var_0_0.addActivity(arg_77_0, arg_77_1)
	assert(arg_77_0.data[arg_77_1.id] == nil, "activity already exist" .. arg_77_1.id)
	assert(isa(arg_77_1, Activity), "activity should instance of Activity")

	arg_77_0.data[arg_77_1.id] = arg_77_1

	arg_77_0:sendNotification(var_0_0.ACTIVITY_ADDED, arg_77_1:clone())

	if arg_77_1.stopTime > 0 then
		table.insert(arg_77_0.stopList, {
			arg_77_1.stopTime,
			arg_77_1.id
		})
		table.sort(arg_77_0.stopList, CompareFuncs({
			function(arg_78_0)
				return arg_78_0[1]
			end
		}))
	end
end

function var_0_0.deleteActivityById(arg_79_0, arg_79_1)
	assert(arg_79_0.data[arg_79_1], "activity should exist" .. arg_79_1)

	arg_79_0.data[arg_79_1] = nil

	arg_79_0:sendNotification(var_0_0.ACTIVITY_DELETED, arg_79_1)

	local var_79_0 = table.getIndex(arg_79_0.stopList, function(arg_80_0)
		return arg_80_0[2] == arg_79_1
	end)

	if var_79_0 then
		table.remove(arg_79_0.stopList, var_79_0)
	end
end

function var_0_0.IsActivityNotEnd(arg_81_0, arg_81_1)
	return arg_81_0.data[arg_81_1] and not arg_81_0.data[arg_81_1]:isEnd()
end

function var_0_0.readyToAchieveByType(arg_82_0, arg_82_1)
	local var_82_0 = false
	local var_82_1 = arg_82_0:getActivitiesByType(arg_82_1)

	for iter_82_0, iter_82_1 in ipairs(var_82_1) do
		if iter_82_1:readyToAchieve() then
			var_82_0 = true

			break
		end
	end

	return var_82_0
end

function var_0_0.getBuildActivityCfgByID(arg_83_0, arg_83_1)
	local var_83_0 = arg_83_0:getActivitiesByTypes({
		ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1,
		ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD
	})

	for iter_83_0, iter_83_1 in ipairs(var_83_0) do
		if not iter_83_1:isEnd() then
			local var_83_1 = iter_83_1:getConfig("config_client")

			if var_83_1 and var_83_1.id == arg_83_1 then
				return var_83_1
			end
		end
	end

	return nil
end

function var_0_0.getNoneActBuildActivityCfgByID(arg_84_0, arg_84_1)
	local var_84_0 = arg_84_0:getActivitiesByTypes({
		ActivityConst.ACTIVITY_TYPE_BUILD
	})

	for iter_84_0, iter_84_1 in ipairs(var_84_0) do
		if not iter_84_1:isEnd() then
			local var_84_1 = iter_84_1:getConfig("config_client")

			if var_84_1 and var_84_1.id == arg_84_1 then
				return var_84_1
			end
		end
	end

	return nil
end

function var_0_0.getBuffShipList(arg_85_0)
	local var_85_0 = {}
	local var_85_1 = arg_85_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHIP_BUFF)

	_.each(var_85_1, function(arg_86_0)
		if arg_86_0 and not arg_86_0:isEnd() then
			local var_86_0 = arg_86_0:getConfig("config_id")
			local var_86_1 = pg.activity_expup_ship[var_86_0]

			if not var_86_1 then
				return
			end

			local var_86_2 = var_86_1.expup

			for iter_86_0, iter_86_1 in pairs(var_86_2) do
				var_85_0[iter_86_1[1]] = iter_86_1[2]
			end
		end
	end)

	return var_85_0
end

function var_0_0.getVirtualItemNumber(arg_87_0, arg_87_1)
	local var_87_0 = arg_87_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)

	if var_87_0 and not var_87_0:isEnd() then
		return var_87_0.data1KeyValueList[1][arg_87_1] and var_87_0.data1KeyValueList[1][arg_87_1] or 0
	end

	return 0
end

function var_0_0.removeVitemById(arg_88_0, arg_88_1, arg_88_2)
	local var_88_0 = arg_88_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)

	assert(var_88_0, "vbagType invalid")

	if var_88_0 and not var_88_0:isEnd() then
		var_88_0.data1KeyValueList[1][arg_88_1] = var_88_0.data1KeyValueList[1][arg_88_1] - arg_88_2
	end

	arg_88_0:updateActivity(var_88_0)
end

function var_0_0.addVitemById(arg_89_0, arg_89_1, arg_89_2)
	local var_89_0 = arg_89_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG) or arg_89_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_HOLIDAY_VILLA)

	var_89_0 = var_89_0 or arg_89_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_CITY_REBUILD)

	assert(var_89_0, "vbagType invalid")

	if var_89_0 and not var_89_0:isEnd() then
		if not var_89_0.data1KeyValueList[1][arg_89_1] then
			var_89_0.data1KeyValueList[1][arg_89_1] = 0
		end

		var_89_0.data1KeyValueList[1][arg_89_1] = var_89_0.data1KeyValueList[1][arg_89_1] + arg_89_2
	end

	arg_89_0:updateActivity(var_89_0)

	local var_89_1 = Item.getConfigData(arg_89_1).link_id

	if var_89_1 ~= 0 then
		local var_89_2 = arg_89_0:getActivityById(var_89_1)

		if var_89_2 and not var_89_2:isEnd() then
			PlayerResChangeCommand.UpdateActivity(var_89_2, arg_89_2)
		end
	end
end

function var_0_0.monitorTaskList(arg_90_0, arg_90_1)
	if arg_90_1 and not arg_90_1:isEnd() and arg_90_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TASK_LIST_MONITOR then
		local var_90_0 = arg_90_1:getConfig("config_data")[1] or {}

		if getProxy(TaskProxy):isReceiveTasks(var_90_0) then
			arg_90_0:sendNotification(GAME.ACTIVITY_OPERATION, {
				cmd = 1,
				activity_id = arg_90_1.id
			})
		end
	end
end

function var_0_0.CheckCreateActivityFleet(arg_91_0, arg_91_1, arg_91_2)
	switch(arg_91_1:getConfig("type"), {
		[ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2] = function()
			if arg_91_1:checkBattleTimeInBossAct() then
				arg_91_0:InitActtivityFleet(arg_91_1, arg_91_2)
			end

			arg_91_0:InitActivityBossData(arg_91_1)
		end,
		[ActivityConst.ACTIVITY_TYPE_CHALLENGE] = function()
			arg_91_0:InitActtivityFleet(arg_91_1, arg_91_2)
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSSRUSH] = ActivityConst.ACTIVITY_TYPE_CHALLENGE,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE] = ActivityConst.ACTIVITY_TYPE_CHALLENGE,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE] = ActivityConst.ACTIVITY_TYPE_CHALLENGE,
		[ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB] = ActivityConst.ACTIVITY_TYPE_CHALLENGE
	})
end

function var_0_0.InitActtivityFleet(arg_94_0, arg_94_1, arg_94_2)
	getProxy(FleetProxy):addActivityFleet(arg_94_1, arg_94_2.group_list)
end

function var_0_0.InitActivityBossData(arg_95_0, arg_95_1)
	local var_95_0 = pg.activity_event_worldboss[arg_95_1:getConfig("config_id")]

	if not var_95_0 then
		return
	end

	local var_95_1 = arg_95_1.data1KeyValueList

	for iter_95_0, iter_95_1 in pairs(var_95_0.normal_expedition_drop_num or {}) do
		for iter_95_2, iter_95_3 in pairs(iter_95_1[1]) do
			local var_95_2 = iter_95_1[2]
			local var_95_3 = var_95_1[1][iter_95_3] or 0

			var_95_1[1][iter_95_3] = math.max(var_95_2 - var_95_3, 0)
			var_95_1[2][iter_95_3] = var_95_1[2][iter_95_3] or 0
		end
	end
end

function var_0_0.RegisterRequestTime(arg_96_0, arg_96_1, arg_96_2)
	if not arg_96_1 or arg_96_1 <= 0 then
		return
	end

	arg_96_0.requestTime[arg_96_1] = arg_96_2
end

function var_0_0.addActivityParameter(arg_97_0, arg_97_1)
	local var_97_0 = arg_97_1:getConfig("config_data")
	local var_97_1 = arg_97_1.stopTime

	for iter_97_0, iter_97_1 in ipairs(var_97_0) do
		arg_97_0.params[iter_97_1[1]] = {
			iter_97_1[2],
			var_97_1
		}
	end
end

function var_0_0.getActivityParameter(arg_98_0, arg_98_1)
	if arg_98_0.params[arg_98_1] then
		local var_98_0, var_98_1 = unpack(arg_98_0.params[arg_98_1])

		if not (var_98_1 > 0) or not (var_98_1 <= pg.TimeMgr.GetInstance():GetServerTime()) then
			return var_98_0
		end
	end
end

function var_0_0.IsShowFreeBuildMark(arg_99_0, arg_99_1)
	for iter_99_0, iter_99_1 in ipairs(arg_99_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BUILD_FREE)) do
		if iter_99_1 and not iter_99_1:isEnd() and iter_99_1.data1 > 0 and iter_99_1.stopTime - pg.TimeMgr.GetInstance():GetServerTime() < 259200 and tobool(arg_99_1) == (PlayerPrefs.GetString("Free_Build_Ticket_" .. iter_99_1.id, "") == pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d")) then
			return iter_99_1
		end
	end

	return false
end

function var_0_0.getBuildFreeActivityByBuildId(arg_100_0, arg_100_1)
	for iter_100_0, iter_100_1 in ipairs(arg_100_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BUILD_FREE)) do
		if underscore.any(iter_100_1:getConfig("config_data"), function(arg_101_0)
			return arg_101_0 == arg_100_1
		end) then
			return iter_100_1
		end
	end
end

function var_0_0.getBuildPoolActivity(arg_102_0, arg_102_1)
	if arg_102_1:IsActivity() then
		return arg_102_0:getActivityById(arg_102_1.activityId)
	end
end

function var_0_0.getEnterReadyActivity(arg_103_0)
	local var_103_0 = {
		[ActivityConst.ACTIVITY_TYPE_ZPROJECT] = function(arg_104_0)
			return true
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2] = function(arg_105_0)
			return arg_105_0:checkBattleTimeInBossAct()
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSSRUSH] = function(arg_106_0)
			return true
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE] = function(arg_107_0)
			return true
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE] = function(arg_108_0)
			return true
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB] = function(arg_109_0)
			return true
		end
	}
	local var_103_1 = {}

	for iter_103_0, iter_103_1 in pairs(arg_103_0.data) do
		if switch(iter_103_1:getConfig("type"), var_103_0, function(arg_110_0)
			return false
		end, iter_103_1) and not iter_103_1:isEnd() and tobool(iter_103_1:getConfig("config_client").entrance_bg) then
			table.insert(var_103_1, iter_103_1)
		end
	end

	table.sort(var_103_1, CompareFuncs({
		function(arg_111_0)
			return arg_111_0:getConfig("config_client").order or 1
		end,
		function(arg_112_0)
			return -arg_112_0.id
		end
	}))

	return var_103_1
end

function var_0_0.AtelierActivityAllSlotIsEmpty(arg_113_0)
	local var_113_0 = arg_113_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

	if not var_113_0 or var_113_0:isEnd() then
		return false
	end

	local var_113_1 = var_113_0:GetSlots()

	for iter_113_0, iter_113_1 in pairs(var_113_1) do
		if iter_113_1[1] ~= 0 then
			return false
		end
	end

	return true
end

function var_0_0.OwnAtelierActivityItemCnt(arg_114_0, arg_114_1, arg_114_2)
	local var_114_0 = arg_114_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

	if not var_114_0 or var_114_0:isEnd() then
		return false
	end

	local var_114_1 = var_114_0:GetItems()[arg_114_1]

	return var_114_1 and arg_114_2 <= var_114_1.count
end

function var_0_0.InitContinuousTime(arg_115_0, arg_115_1)
	arg_115_0.continuousOpeartionTime = arg_115_1
	arg_115_0.continuousOpeartionTotalTime = arg_115_1
end

function var_0_0.UseContinuousTime(arg_116_0)
	if not arg_116_0.continuousOpeartionTime then
		return
	end

	arg_116_0.continuousOpeartionTime = arg_116_0.continuousOpeartionTime - 1
end

function var_0_0.GetContinuousTime(arg_117_0)
	return arg_117_0.continuousOpeartionTime, arg_117_0.continuousOpeartionTotalTime
end

function var_0_0.AddBossRushAwards(arg_118_0, arg_118_1)
	arg_118_0.bossrushAwards = arg_118_0.bossrushAwards or {}

	table.insertto(arg_118_0.bossrushAwards, arg_118_1)
end

function var_0_0.PopBossRushAwards(arg_119_0)
	local var_119_0 = arg_119_0.bossrushAwards or {}

	arg_119_0.bossrushAwards = nil

	return var_119_0
end

function var_0_0.GetBossRushRuntime(arg_120_0, arg_120_1)
	if not arg_120_0.extraDatas[arg_120_1] then
		arg_120_0.extraDatas[arg_120_1] = {
			record = 0,
			diff = 1
		}
	end

	return arg_120_0.extraDatas[arg_120_1]
end

function var_0_0.GetActivityBossRuntime(arg_121_0, arg_121_1)
	if not arg_121_0.extraDatas[arg_121_1] then
		arg_121_0.extraDatas[arg_121_1] = {
			buffIds = {},
			spScore = {
				score = 0
			}
		}
	end

	return arg_121_0.extraDatas[arg_121_1]
end

function var_0_0.GetTaskActivities(arg_122_0)
	local var_122_0 = {}

	table.Foreach(Activity.GetType2Class(), function(arg_123_0, arg_123_1)
		if not isa(arg_123_1, ITaskActivity) then
			return
		end

		table.insertto(var_122_0, arg_122_0:getActivitiesByType(arg_123_0))
	end)

	return var_122_0
end

function var_0_0.setSurveyState(arg_124_0, arg_124_1)
	local var_124_0 = arg_124_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_SURVEY)

	if var_124_0 and not var_124_0:isEnd() then
		arg_124_0.surveyState = arg_124_1

		if arg_124_1 > 0 then
			arg_124_0:sendNotification(GAME.SURVEY_DONE, var_124_0)
		end
	end
end

function var_0_0.isSurveyDone(arg_125_0)
	local var_125_0 = arg_125_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_SURVEY)

	if var_125_0 and not var_125_0:isEnd() then
		return arg_125_0.surveyState and arg_125_0.surveyState > 0
	end
end

function var_0_0.isSurveyOpen(arg_126_0)
	local var_126_0 = arg_126_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_SURVEY)

	if var_126_0 and not var_126_0:isEnd() then
		local var_126_1 = var_126_0:getConfig("config_data")
		local var_126_2 = var_126_1[1]
		local var_126_3 = var_126_1[2]

		if var_126_2 == 1 then
			local var_126_4 = var_126_3 <= getProxy(PlayerProxy):getData().level
			local var_126_5 = var_126_0:getConfig("config_id")

			return var_126_4, var_126_5
		end
	end
end

function var_0_0.GetActBossLinkPTActID(arg_127_0, arg_127_1)
	local var_127_0 = table.Find(arg_127_0.data, function(arg_128_0, arg_128_1)
		if not ({
			[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = true,
			[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = true
		})[arg_128_1:getConfig("type")] then
			return
		end

		return arg_128_1:getDataConfig("link_id") == arg_127_1
	end)

	return var_127_0 and var_127_0.id
end

function var_0_0.CheckDailyEventRequest(arg_129_0, arg_129_1)
	if arg_129_1:CheckDailyEventRequest() then
		arg_129_0:sendNotification(GAME.SINGLE_EVENT_REFRESH, {
			actId = arg_129_1.id
		})
	end
end

function var_0_0.IsTipLoveLetterMail(arg_130_0)
	local var_130_0 = arg_130_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_LOVE_LETTER_MAIL)

	return var_130_0 and not var_130_0:isEnd() and var_130_0:readyToAchieve()
end

function var_0_0.GetBossRushActivities(arg_131_0, arg_131_1)
	local var_131_0 = getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BOSSRUSH)

	return _.select(var_131_0, function(arg_132_0)
		local var_132_0 = pg.activity_task_permanent[arg_132_0.id] ~= nil

		if arg_131_1 then
			return var_132_0 and not arg_132_0:isEnd()
		else
			return not var_132_0 and not arg_132_0:isEnd()
		end
	end)
end

function var_0_0.GetBossRushActivitity(arg_133_0, arg_133_1)
	return arg_133_0:GetBossRushActivities(arg_133_1)[1]
end

function var_0_0.GetBossRushActivityById(arg_134_0, arg_134_1)
	local var_134_0 = arg_134_0:getActivityById(arg_134_1)

	if var_134_0 and var_134_0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_BOSSRUSH and not var_134_0:isEnd() then
		return var_134_0
	end

	return nil
end

function var_0_0.GetBossActivityByChapterId(arg_135_0, arg_135_1)
	local var_135_0 = getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BOSSRUSH)

	for iter_135_0, iter_135_1 in ipairs(var_135_0) do
		if not iter_135_1:isEnd() then
			local var_135_1 = iter_135_1:getConfig("config_data")

			if table.contains(var_135_1, arg_135_1) then
				return iter_135_1
			end
		end
	end

	return nil
end

function var_0_0.GetFakeGiftPackActivity(arg_136_0, arg_136_1)
	for iter_136_0, iter_136_1 in ipairs(arg_136_0:getActivitiesByTypes({
		ActivityConst.ACTIVITY_TYPE_SKIN_FAKE_PACKAGE,
		ActivityConst.ACTIVITY_TYPE_TIMES_FAKE_PACKAGE
	})) do
		if switch(iter_136_1:getConfig("type"), {
			[ActivityConst.ACTIVITY_TYPE_SKIN_FAKE_PACKAGE] = function()
				return not iter_136_1:isEnd() and iter_136_1.data1 < 1 and underscore.any(iter_136_1:getConfig("config_data")[1], function(arg_138_0)
					return pg.ship_skin_template[arg_138_0].shop_id == arg_136_1.id
				end)
			end,
			[ActivityConst.ACTIVITY_TYPE_TIMES_FAKE_PACKAGE] = function()
				local var_139_0 = pg.activity_giftpackage[iter_136_1:getConfig("config_id")]

				return not iter_136_1:isEnd() and iter_136_1.data1 < var_139_0.limit_count and underscore.any(var_139_0.skin, function(arg_140_0)
					return pg.ship_skin_template[arg_140_0].shop_id == arg_136_1.id
				end) and not underscore.all(var_139_0.skin, function(arg_141_0)
					return getProxy(ShipSkinProxy):hasNonLimitSkin(arg_141_0)
				end)
			end
		}, function()
			return
		end) then
			return iter_136_1
		end
	end
end

function var_0_0.UpdatePTRank(arg_143_0, arg_143_1)
	local var_143_0 = {}

	for iter_143_0, iter_143_1 in ipairs(arg_143_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_PT_RANK)) do
		local var_143_1 = iter_143_1:GetPTDrop()

		if iter_143_1 and not iter_143_1:isEnd() then
			assert(not var_143_0[var_143_1.type .. "_" .. var_143_1.id])

			var_143_0[var_143_1.type .. "_" .. var_143_1.id] = iter_143_1
		end
	end

	for iter_143_2, iter_143_3 in ipairs(arg_143_1) do
		local var_143_2 = var_143_0[iter_143_3.type .. "_" .. iter_143_3.id]

		if var_143_2 then
			var_143_2.data1 = var_143_2.data1 + iter_143_3.count

			arg_143_0:updateActivity(var_143_2)
		end
	end
end

function var_0_0.GetShopActivityByRes(arg_144_0, arg_144_1)
	local var_144_0 = getProxy(ShopsProxy)

	for iter_144_0, iter_144_1 in ipairs(arg_144_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHOP)) do
		local var_144_1 = var_144_0:getActivityShopById(iter_144_1.id)

		if underscore.any(var_144_1:GetResList(), function(arg_145_0)
			return arg_145_0.type == arg_144_1.type and arg_145_0.id == arg_144_1.id
		end) then
			return iter_144_1
		end
	end

	return nil
end

function var_0_0.GetPTActivityByRes(arg_146_0, arg_146_1)
	if arg_146_1.type == DROP_TYPE_VITEM then
		local var_146_0 = arg_146_1:getConfig("link_id")

		return var_146_0 and arg_146_0:getActivityById(var_146_0) or nil
	else
		for iter_146_0, iter_146_1 in ipairs(arg_146_0:getActivitiesByTypes({
			ActivityConst.ACTIVITY_TYPE_PT_RANK,
			ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2
		})) do
			local var_146_1 = iter_146_1:GetPTDrop()

			if var_146_1 and var_146_1.type == arg_146_1.type and var_146_1.id == arg_146_1.id then
				return iter_146_1
			end
		end
	end

	return nil
end

return var_0_0
