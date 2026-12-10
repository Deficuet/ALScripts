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
		arg_1_0.data = {}
		arg_1_0.params = {}
		arg_1_0.hxList = {}
		arg_1_0.stopList = {}

		if arg_2_0.hx_list then
			for iter_2_0, iter_2_1 in ipairs(arg_2_0.hx_list) do
				table.insert(arg_1_0.hxList, iter_2_1)
			end
		end

		for iter_2_2, iter_2_3 in ipairs(arg_2_0.activity_list) do
			if not pg.activity_template[iter_2_3.id] then
				Debugger.LogError("活动acvitity_template不存在: " .. iter_2_3.id)
			else
				local var_2_0 = Activity.Create(iter_2_3)
				local var_2_1 = var_2_0:getConfig("type")

				if var_2_1 == ActivityConst.ACTIVITY_TYPE_PARAMETER then
					arg_1_0:addActivityParameter(var_2_0)
				elseif var_2_1 == ActivityConst.ACTIVITY_TYPE_EVENT_SINGLE then
					arg_1_0:CheckDailyEventRequest(var_2_0)
				else
					arg_1_0:CheckCreateActivityFleet(var_2_0, iter_2_3)
				end

				arg_1_0.data[iter_2_3.id] = var_2_0

				if var_2_0.stopTime > 0 then
					table.insert(arg_1_0.stopList, {
						var_2_0.stopTime,
						var_2_0.id
					})
					table.sort(arg_1_0.stopList, CompareFuncs({
						function(arg_3_0)
							return arg_3_0[1]
						end
					}))
				end
			end
		end

		local var_2_2 = arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_CHALLENGE)

		if var_2_2 and not var_2_2:isEnd() then
			arg_1_0:sendNotification(GAME.CHALLENGE2_INFO, {})
		end

		local var_2_3 = arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_TASK_LIST_MONITOR)

		if var_2_3 and not var_2_3:isEnd() and var_2_3.data1 == 0 then
			arg_1_0:monitorTaskList(var_2_3)
		end

		pg.ShipFlagMgr.GetInstance():UpdateFlagShips("inElite")
		;(function()
			local var_4_0 = arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

			if not var_4_0 then
				return
			end

			arg_1_0:sendNotification(GAME.REQUEST_ATELIER, var_4_0.id)
		end)()

		local var_2_4 = arg_1_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_COLLECTION_EVENT)

		if var_2_4 and not var_2_4:isEnd() then
			getProxy(EventProxy):CheckAddActivityEvent()
		end

		BuffHelper.GetAllBuff()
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

	return (_.select(var_56_3, function(arg_60_0)
		local var_60_0 = arg_60_0.channel

		if var_60_0 and type(var_60_0) == "table" and #var_60_0 > 0 then
			return table.contains(var_60_0, var_56_4)
		end

		return true
	end))
end

function var_0_0.getActiveBannerByType(arg_61_0, arg_61_1)
	local var_61_0 = pg.activity_banner.get_id_list_by_type[arg_61_1]

	if not var_61_0 then
		return nil
	end

	for iter_61_0, iter_61_1 in ipairs(var_61_0) do
		local var_61_1 = pg.activity_banner[iter_61_1]

		if pg.TimeMgr.GetInstance():inTime(var_61_1.time) then
			return var_61_1
		end
	end

	return nil
end

function var_0_0.getNoticeBannerDisplays(arg_62_0)
	return _.map(pg.activity_banner_notice.all, function(arg_63_0)
		return pg.activity_banner_notice[arg_63_0]
	end)
end

function var_0_0.findNextAutoActivity(arg_64_0, arg_64_1)
	local var_64_0
	local var_64_1 = pg.TimeMgr.GetInstance()
	local var_64_2 = var_64_1:GetServerTime()
	local var_64_3 = arg_64_1 and arg_64_1 ~= "" and arg_64_0:getCorePanelActivities(arg_64_1) or arg_64_0:getPanelActivities()

	for iter_64_0, iter_64_1 in ipairs(var_64_3) do
		if not iter_64_1.autoActionForbidden then
			local var_64_4 = iter_64_1:getConfig("type")

			if var_64_4 == ActivityConst.ACTIVITY_TYPE_7DAYSLOGIN then
				local var_64_5 = iter_64_1:getConfig("config_client")

				if var_64_5 and var_64_5.manulSign == true then
					-- block empty
				else
					local var_64_6 = iter_64_1:getConfig("config_id")
					local var_64_7 = pg.activity_7_day_sign[var_64_6].front_drops

					if iter_64_1.data1 < #var_64_7 and not var_64_1:IsSameDay(var_64_2, iter_64_1.data2) and var_64_2 > iter_64_1.data2 then
						var_64_0 = iter_64_1

						break
					end
				end
			elseif var_64_4 == ActivityConst.ACTIVITY_TYPE_PROGRESSLOGIN then
				local var_64_8 = getProxy(ChapterProxy)

				if iter_64_1.data1 < 7 and not var_64_1:IsSameDay(var_64_2, iter_64_1.data2) or iter_64_1.data1 == 7 and not iter_64_1.achieved and var_64_8:isClear(204) then
					var_64_0 = iter_64_1

					break
				end
			elseif var_64_4 == ActivityConst.ACTIVITY_TYPE_MONTHSIGN then
				local var_64_9 = pg.TimeMgr.GetInstance():STimeDescS(var_64_2, "*t")

				iter_64_1:setSpecialData("reMonthSignDay", nil)

				if var_64_9.year ~= iter_64_1.data1 or var_64_9.month ~= iter_64_1.data2 then
					iter_64_1.data1 = var_64_9.year
					iter_64_1.data2 = var_64_9.month
					iter_64_1.data1_list = {}
					var_64_0 = iter_64_1

					break
				elseif not table.contains(iter_64_1.data1_list, var_64_9.day) then
					var_64_0 = iter_64_1

					break
				elseif var_64_9.day > #iter_64_1.data1_list and pg.activity_month_sign[iter_64_1.data2].resign_count > iter_64_1.data3 then
					for iter_64_2 = var_64_9.day, 1, -1 do
						if not table.contains(iter_64_1.data1_list, iter_64_2) then
							iter_64_1:setSpecialData("reMonthSignDay", iter_64_2)

							break
						end
					end

					var_64_0 = iter_64_1
				end
			elseif iter_64_1.id == ActivityConst.SHADOW_PLAY_ID and iter_64_1.clientData1 == 0 then
				local var_64_10 = iter_64_1:getConfig("config_data")[1]
				local var_64_11 = getProxy(TaskProxy)
				local var_64_12 = var_64_11:getTaskById(var_64_10) or var_64_11:getFinishTaskById(var_64_10)

				if var_64_12 and not var_64_12:isReceive() then
					var_64_0 = iter_64_1

					break
				end
			end
		end
	end

	if not var_64_0 then
		for iter_64_3, iter_64_4 in pairs(arg_64_0.data) do
			if not iter_64_4:isShow() and iter_64_4:getConfig("type") == ActivityConst.ACTIVITY_TYPE_7DAYSLOGIN then
				local var_64_13 = iter_64_4:getConfig("config_id")
				local var_64_14 = pg.activity_7_day_sign[var_64_13].front_drops

				if iter_64_4.data1 < #var_64_14 and not var_64_1:IsSameDay(var_64_2, iter_64_4.data2) and var_64_2 > iter_64_4.data2 then
					var_64_0 = iter_64_4

					break
				end
			end
		end
	end

	return var_64_0
end

function var_0_0.findRefluxAutoActivity(arg_65_0)
	local var_65_0 = arg_65_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_REFLUX)

	if var_65_0 and not var_65_0:isEnd() and not var_65_0.autoActionForbidden then
		local var_65_1 = pg.TimeMgr.GetInstance()

		if var_65_0.data1_list[2] < #pg.return_sign_template.all and not var_65_1:IsSameDay(var_65_1:GetServerTime(), var_65_0.data1_list[1]) then
			return 1
		end
	end
end

function var_0_0.existRefluxAwards(arg_66_0)
	local var_66_0 = arg_66_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_REFLUX)

	if var_66_0 and not var_66_0:isEnd() then
		local var_66_1 = pg.return_pt_template

		for iter_66_0 = #var_66_1.all, 1, -1 do
			local var_66_2 = var_66_1.all[iter_66_0]
			local var_66_3 = var_66_1[var_66_2]

			if var_66_0.data3 >= var_66_3.pt_require and var_66_2 > var_66_0.data4 then
				return true
			end
		end

		local var_66_4 = getProxy(TaskProxy)
		local var_66_5 = _(var_66_0:getConfig("config_data")[7]):chain():map(function(arg_67_0)
			return arg_67_0[2]
		end):flatten():map(function(arg_68_0)
			return var_66_4:getTaskById(arg_68_0) or var_66_4:getFinishTaskById(arg_68_0) or false
		end):filter(function(arg_69_0)
			return not not arg_69_0
		end):value()

		if _.any(var_66_5, function(arg_70_0)
			return arg_70_0:getTaskStatus() == 1
		end) then
			return true
		end
	end
end

function var_0_0.getActivityById(arg_71_0, arg_71_1)
	return Clone(arg_71_0.data[arg_71_1])
end

function var_0_0.RawGetActivityById(arg_72_0, arg_72_1)
	return arg_72_0.data[arg_72_1]
end

function var_0_0.updateActivity(arg_73_0, arg_73_1)
	assert(arg_73_0.data[arg_73_1.id], "activity should exist" .. arg_73_1.id)
	assert(isa(arg_73_1, Activity), "activity should instance of Activity")

	local var_73_0 = arg_73_0.data[arg_73_1.id]

	if isa(arg_73_1, CrusingActivity) or isa(arg_73_1, Hei5Activity) then
		local var_73_1 = arg_73_1:GetUpdateToastData(var_73_0)

		if var_73_1 then
			pg.ToastMgr.GetInstance():ShowToast(pg.ToastMgr.TYPE_CRUSING, var_73_1)
		end
	end

	arg_73_0.data[arg_73_1.id] = arg_73_1

	arg_73_0:sendNotification(var_0_0.ACTIVITY_UPDATED, arg_73_1:clone())
	arg_73_0:sendNotification(GAME.SYN_GRAFTING_ACTIVITY, {
		id = arg_73_1.id
	})
	BuffHelper.GenBuffsForActivity(arg_73_1)
end

function var_0_0.addActivity(arg_74_0, arg_74_1)
	assert(arg_74_0.data[arg_74_1.id] == nil, "activity already exist" .. arg_74_1.id)
	assert(isa(arg_74_1, Activity), "activity should instance of Activity")

	arg_74_0.data[arg_74_1.id] = arg_74_1

	arg_74_0:sendNotification(var_0_0.ACTIVITY_ADDED, arg_74_1:clone())

	if arg_74_1.stopTime > 0 then
		table.insert(arg_74_0.stopList, {
			arg_74_1.stopTime,
			arg_74_1.id
		})
		table.sort(arg_74_0.stopList, CompareFuncs({
			function(arg_75_0)
				return arg_75_0[1]
			end
		}))
	end
end

function var_0_0.deleteActivityById(arg_76_0, arg_76_1)
	assert(arg_76_0.data[arg_76_1], "activity should exist" .. arg_76_1)

	arg_76_0.data[arg_76_1] = nil

	arg_76_0:sendNotification(var_0_0.ACTIVITY_DELETED, arg_76_1)

	local var_76_0 = table.getIndex(arg_76_0.stopList, function(arg_77_0)
		return arg_77_0[2] == arg_76_1
	end)

	if var_76_0 then
		table.remove(arg_76_0.stopList, var_76_0)
	end
end

function var_0_0.IsActivityNotEnd(arg_78_0, arg_78_1)
	return arg_78_0.data[arg_78_1] and not arg_78_0.data[arg_78_1]:isEnd()
end

function var_0_0.readyToAchieveByType(arg_79_0, arg_79_1)
	local var_79_0 = false
	local var_79_1 = arg_79_0:getActivitiesByType(arg_79_1)

	for iter_79_0, iter_79_1 in ipairs(var_79_1) do
		if iter_79_1:readyToAchieve() then
			var_79_0 = true

			break
		end
	end

	return var_79_0
end

function var_0_0.getBuildActivityCfgByID(arg_80_0, arg_80_1)
	local var_80_0 = arg_80_0:getActivitiesByTypes({
		ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1,
		ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD
	})

	for iter_80_0, iter_80_1 in ipairs(var_80_0) do
		if not iter_80_1:isEnd() then
			local var_80_1 = iter_80_1:getConfig("config_client")

			if var_80_1 and var_80_1.id == arg_80_1 then
				return var_80_1
			end
		end
	end

	return nil
end

function var_0_0.getNoneActBuildActivityCfgByID(arg_81_0, arg_81_1)
	local var_81_0 = arg_81_0:getActivitiesByTypes({
		ActivityConst.ACTIVITY_TYPE_BUILD
	})

	for iter_81_0, iter_81_1 in ipairs(var_81_0) do
		if not iter_81_1:isEnd() then
			local var_81_1 = iter_81_1:getConfig("config_client")

			if var_81_1 and var_81_1.id == arg_81_1 then
				return var_81_1
			end
		end
	end

	return nil
end

function var_0_0.getBuffShipList(arg_82_0)
	local var_82_0 = {}
	local var_82_1 = arg_82_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHIP_BUFF)

	_.each(var_82_1, function(arg_83_0)
		if arg_83_0 and not arg_83_0:isEnd() then
			local var_83_0 = arg_83_0:getConfig("config_id")
			local var_83_1 = pg.activity_expup_ship[var_83_0]

			if not var_83_1 then
				return
			end

			local var_83_2 = var_83_1.expup

			for iter_83_0, iter_83_1 in pairs(var_83_2) do
				var_82_0[iter_83_1[1]] = iter_83_1[2]
			end
		end
	end)

	return var_82_0
end

function var_0_0.getVirtualItemNumber(arg_84_0, arg_84_1)
	local var_84_0 = arg_84_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)

	if var_84_0 and not var_84_0:isEnd() then
		return var_84_0.data1KeyValueList[1][arg_84_1] and var_84_0.data1KeyValueList[1][arg_84_1] or 0
	end

	return 0
end

function var_0_0.removeVitemById(arg_85_0, arg_85_1, arg_85_2)
	local var_85_0 = arg_85_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)

	assert(var_85_0, "vbagType invalid")

	if var_85_0 and not var_85_0:isEnd() then
		var_85_0.data1KeyValueList[1][arg_85_1] = var_85_0.data1KeyValueList[1][arg_85_1] - arg_85_2
	end

	arg_85_0:updateActivity(var_85_0)
end

function var_0_0.addVitemById(arg_86_0, arg_86_1, arg_86_2)
	local var_86_0 = arg_86_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG) or arg_86_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_HOLIDAY_VILLA)

	var_86_0 = var_86_0 or arg_86_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_CITY_REBUILD)

	assert(var_86_0, "vbagType invalid")

	if var_86_0 and not var_86_0:isEnd() then
		if not var_86_0.data1KeyValueList[1][arg_86_1] then
			var_86_0.data1KeyValueList[1][arg_86_1] = 0
		end

		var_86_0.data1KeyValueList[1][arg_86_1] = var_86_0.data1KeyValueList[1][arg_86_1] + arg_86_2
	end

	arg_86_0:updateActivity(var_86_0)

	local var_86_1 = Item.getConfigData(arg_86_1).link_id

	if var_86_1 ~= 0 then
		local var_86_2 = arg_86_0:getActivityById(var_86_1)

		if var_86_2 and not var_86_2:isEnd() then
			PlayerResChangeCommand.UpdateActivity(var_86_2, arg_86_2)
		end
	end
end

function var_0_0.monitorTaskList(arg_87_0, arg_87_1)
	if arg_87_1 and not arg_87_1:isEnd() and arg_87_1:getConfig("type") == ActivityConst.ACTIVITY_TYPE_TASK_LIST_MONITOR then
		local var_87_0 = arg_87_1:getConfig("config_data")[1] or {}

		if getProxy(TaskProxy):isReceiveTasks(var_87_0) then
			arg_87_0:sendNotification(GAME.ACTIVITY_OPERATION, {
				cmd = 1,
				activity_id = arg_87_1.id
			})
		end
	end
end

function var_0_0.CheckCreateActivityFleet(arg_88_0, arg_88_1, arg_88_2)
	switch(arg_88_1:getConfig("type"), {
		[ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2] = function()
			if arg_88_1:checkBattleTimeInBossAct() then
				arg_88_0:InitActtivityFleet(arg_88_1, arg_88_2)
			end

			arg_88_0:InitActivityBossData(arg_88_1)
		end,
		[ActivityConst.ACTIVITY_TYPE_CHALLENGE] = function()
			arg_88_0:InitActtivityFleet(arg_88_1, arg_88_2)
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSSRUSH] = ActivityConst.ACTIVITY_TYPE_CHALLENGE,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE] = ActivityConst.ACTIVITY_TYPE_CHALLENGE,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE] = ActivityConst.ACTIVITY_TYPE_CHALLENGE,
		[ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB] = ActivityConst.ACTIVITY_TYPE_CHALLENGE
	})
end

function var_0_0.InitActtivityFleet(arg_91_0, arg_91_1, arg_91_2)
	getProxy(FleetProxy):addActivityFleet(arg_91_1, arg_91_2.group_list)
end

function var_0_0.InitActivityBossData(arg_92_0, arg_92_1)
	local var_92_0 = pg.activity_event_worldboss[arg_92_1:getConfig("config_id")]

	if not var_92_0 then
		return
	end

	local var_92_1 = arg_92_1.data1KeyValueList

	for iter_92_0, iter_92_1 in pairs(var_92_0.normal_expedition_drop_num or {}) do
		for iter_92_2, iter_92_3 in pairs(iter_92_1[1]) do
			local var_92_2 = iter_92_1[2]
			local var_92_3 = var_92_1[1][iter_92_3] or 0

			var_92_1[1][iter_92_3] = math.max(var_92_2 - var_92_3, 0)
			var_92_1[2][iter_92_3] = var_92_1[2][iter_92_3] or 0
		end
	end
end

function var_0_0.RegisterRequestTime(arg_93_0, arg_93_1, arg_93_2)
	if not arg_93_1 or arg_93_1 <= 0 then
		return
	end

	arg_93_0.requestTime[arg_93_1] = arg_93_2
end

function var_0_0.addActivityParameter(arg_94_0, arg_94_1)
	local var_94_0 = arg_94_1:getConfig("config_data")
	local var_94_1 = arg_94_1.stopTime

	for iter_94_0, iter_94_1 in ipairs(var_94_0) do
		arg_94_0.params[iter_94_1[1]] = {
			iter_94_1[2],
			var_94_1
		}
	end
end

function var_0_0.getActivityParameter(arg_95_0, arg_95_1)
	if arg_95_0.params[arg_95_1] then
		local var_95_0, var_95_1 = unpack(arg_95_0.params[arg_95_1])

		if not (var_95_1 > 0) or not (var_95_1 <= pg.TimeMgr.GetInstance():GetServerTime()) then
			return var_95_0
		end
	end
end

function var_0_0.IsShowFreeBuildMark(arg_96_0, arg_96_1)
	for iter_96_0, iter_96_1 in ipairs(arg_96_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BUILD_FREE)) do
		if iter_96_1 and not iter_96_1:isEnd() and iter_96_1.data1 > 0 and iter_96_1.stopTime - pg.TimeMgr.GetInstance():GetServerTime() < 259200 and tobool(arg_96_1) == (PlayerPrefs.GetString("Free_Build_Ticket_" .. iter_96_1.id, "") == pg.TimeMgr.GetInstance():CurrentSTimeDesc("%Y/%m/%d")) then
			return iter_96_1
		end
	end

	return false
end

function var_0_0.getBuildFreeActivityByBuildId(arg_97_0, arg_97_1)
	for iter_97_0, iter_97_1 in ipairs(arg_97_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BUILD_FREE)) do
		if underscore.any(iter_97_1:getConfig("config_data"), function(arg_98_0)
			return arg_98_0 == arg_97_1
		end) then
			return iter_97_1
		end
	end
end

function var_0_0.getBuildPoolActivity(arg_99_0, arg_99_1)
	if arg_99_1:IsActivity() then
		return arg_99_0:getActivityById(arg_99_1.activityId)
	end
end

function var_0_0.getEnterReadyActivity(arg_100_0)
	local var_100_0 = {
		[ActivityConst.ACTIVITY_TYPE_ZPROJECT] = function(arg_101_0)
			return true
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2] = function(arg_102_0)
			return arg_102_0:checkBattleTimeInBossAct()
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSSRUSH] = function(arg_103_0)
			return true
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE] = function(arg_104_0)
			return true
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSSSINGLE_VARIABLE] = function(arg_105_0)
			return true
		end,
		[ActivityConst.ACTIVITY_TYPE_BOSS_RUSH_DAL_COLLAB] = function(arg_106_0)
			return true
		end
	}
	local var_100_1 = {}

	for iter_100_0, iter_100_1 in pairs(arg_100_0.data) do
		if switch(iter_100_1:getConfig("type"), var_100_0, function(arg_107_0)
			return false
		end, iter_100_1) and not iter_100_1:isEnd() and tobool(iter_100_1:getConfig("config_client").entrance_bg) then
			table.insert(var_100_1, iter_100_1)
		end
	end

	table.sort(var_100_1, CompareFuncs({
		function(arg_108_0)
			return arg_108_0:getConfig("config_client").order or 1
		end,
		function(arg_109_0)
			return -arg_109_0.id
		end
	}))

	return var_100_1
end

function var_0_0.AtelierActivityAllSlotIsEmpty(arg_110_0)
	local var_110_0 = arg_110_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

	if not var_110_0 or var_110_0:isEnd() then
		return false
	end

	local var_110_1 = var_110_0:GetSlots()

	for iter_110_0, iter_110_1 in pairs(var_110_1) do
		if iter_110_1[1] ~= 0 then
			return false
		end
	end

	return true
end

function var_0_0.OwnAtelierActivityItemCnt(arg_111_0, arg_111_1, arg_111_2)
	local var_111_0 = arg_111_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

	if not var_111_0 or var_111_0:isEnd() then
		return false
	end

	local var_111_1 = var_111_0:GetItems()[arg_111_1]

	return var_111_1 and arg_111_2 <= var_111_1.count
end

function var_0_0.InitContinuousTime(arg_112_0, arg_112_1)
	arg_112_0.continuousOpeartionTime = arg_112_1
	arg_112_0.continuousOpeartionTotalTime = arg_112_1
end

function var_0_0.UseContinuousTime(arg_113_0)
	if not arg_113_0.continuousOpeartionTime then
		return
	end

	arg_113_0.continuousOpeartionTime = arg_113_0.continuousOpeartionTime - 1
end

function var_0_0.GetContinuousTime(arg_114_0)
	return arg_114_0.continuousOpeartionTime, arg_114_0.continuousOpeartionTotalTime
end

function var_0_0.AddBossRushAwards(arg_115_0, arg_115_1)
	arg_115_0.bossrushAwards = arg_115_0.bossrushAwards or {}

	table.insertto(arg_115_0.bossrushAwards, arg_115_1)
end

function var_0_0.PopBossRushAwards(arg_116_0)
	local var_116_0 = arg_116_0.bossrushAwards or {}

	arg_116_0.bossrushAwards = nil

	return var_116_0
end

function var_0_0.GetBossRushRuntime(arg_117_0, arg_117_1)
	if not arg_117_0.extraDatas[arg_117_1] then
		arg_117_0.extraDatas[arg_117_1] = {
			record = 0,
			diff = 1
		}
	end

	return arg_117_0.extraDatas[arg_117_1]
end

function var_0_0.GetActivityBossRuntime(arg_118_0, arg_118_1)
	if not arg_118_0.extraDatas[arg_118_1] then
		arg_118_0.extraDatas[arg_118_1] = {
			buffIds = {},
			spScore = {
				score = 0
			}
		}
	end

	return arg_118_0.extraDatas[arg_118_1]
end

function var_0_0.GetTaskActivities(arg_119_0)
	local var_119_0 = {}

	table.Foreach(Activity.GetType2Class(), function(arg_120_0, arg_120_1)
		if not isa(arg_120_1, ITaskActivity) then
			return
		end

		table.insertto(var_119_0, arg_119_0:getActivitiesByType(arg_120_0))
	end)

	return var_119_0
end

function var_0_0.setSurveyState(arg_121_0, arg_121_1)
	local var_121_0 = arg_121_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_SURVEY)

	if var_121_0 and not var_121_0:isEnd() then
		arg_121_0.surveyState = arg_121_1

		if arg_121_1 > 0 then
			arg_121_0:sendNotification(GAME.SURVEY_DONE, var_121_0)
		end
	end
end

function var_0_0.isSurveyDone(arg_122_0)
	local var_122_0 = arg_122_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_SURVEY)

	if var_122_0 and not var_122_0:isEnd() then
		return arg_122_0.surveyState and arg_122_0.surveyState > 0
	end
end

function var_0_0.isSurveyOpen(arg_123_0)
	local var_123_0 = arg_123_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_SURVEY)

	if var_123_0 and not var_123_0:isEnd() then
		local var_123_1 = var_123_0:getConfig("config_data")
		local var_123_2 = var_123_1[1]
		local var_123_3 = var_123_1[2]

		if var_123_2 == 1 then
			local var_123_4 = var_123_3 <= getProxy(PlayerProxy):getData().level
			local var_123_5 = var_123_0:getConfig("config_id")

			return var_123_4, var_123_5
		end
	end
end

function var_0_0.GetActBossLinkPTActID(arg_124_0, arg_124_1)
	local var_124_0 = table.Find(arg_124_0.data, function(arg_125_0, arg_125_1)
		if not ({
			[ActivityConst.ACTIVITY_TYPE_PT_BUFF] = true,
			[ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2] = true
		})[arg_125_1:getConfig("type")] then
			return
		end

		return arg_125_1:getDataConfig("link_id") == arg_124_1
	end)

	return var_124_0 and var_124_0.id
end

function var_0_0.CheckDailyEventRequest(arg_126_0, arg_126_1)
	if arg_126_1:CheckDailyEventRequest() then
		arg_126_0:sendNotification(GAME.SINGLE_EVENT_REFRESH, {
			actId = arg_126_1.id
		})
	end
end

function var_0_0.IsTipLoveLetterMail(arg_127_0)
	local var_127_0 = arg_127_0:getActivityByType(ActivityConst.ACTIVITY_TYPE_LOVE_LETTER_MAIL)

	return var_127_0 and not var_127_0:isEnd() and var_127_0:readyToAchieve()
end

function var_0_0.GetBossRushActivities(arg_128_0, arg_128_1)
	local var_128_0 = getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BOSSRUSH)

	return _.select(var_128_0, function(arg_129_0)
		local var_129_0 = pg.activity_task_permanent[arg_129_0.id] ~= nil

		if arg_128_1 then
			return var_129_0 and not arg_129_0:isEnd()
		else
			return not var_129_0 and not arg_129_0:isEnd()
		end
	end)
end

function var_0_0.GetBossRushActivitity(arg_130_0, arg_130_1)
	return arg_130_0:GetBossRushActivities(arg_130_1)[1]
end

function var_0_0.GetBossRushActivityById(arg_131_0, arg_131_1)
	local var_131_0 = arg_131_0:getActivityById(arg_131_1)

	if var_131_0 and var_131_0:getConfig("type") == ActivityConst.ACTIVITY_TYPE_BOSSRUSH and not var_131_0:isEnd() then
		return var_131_0
	end

	return nil
end

function var_0_0.GetBossActivityByChapterId(arg_132_0, arg_132_1)
	local var_132_0 = getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_BOSSRUSH)

	for iter_132_0, iter_132_1 in ipairs(var_132_0) do
		if not iter_132_1:isEnd() then
			local var_132_1 = iter_132_1:getConfig("config_data")

			if table.contains(var_132_1, arg_132_1) then
				return iter_132_1
			end
		end
	end

	return nil
end

function var_0_0.GetFakeGiftPackActivity(arg_133_0, arg_133_1)
	for iter_133_0, iter_133_1 in ipairs(arg_133_0:getActivitiesByTypes({
		ActivityConst.ACTIVITY_TYPE_SKIN_FAKE_PACKAGE,
		ActivityConst.ACTIVITY_TYPE_TIMES_FAKE_PACKAGE
	})) do
		if switch(iter_133_1:getConfig("type"), {
			[ActivityConst.ACTIVITY_TYPE_SKIN_FAKE_PACKAGE] = function()
				return not iter_133_1:isEnd() and iter_133_1.data1 < 1 and underscore.any(iter_133_1:getConfig("config_data")[1], function(arg_135_0)
					return pg.ship_skin_template[arg_135_0].shop_id == arg_133_1.id
				end)
			end,
			[ActivityConst.ACTIVITY_TYPE_TIMES_FAKE_PACKAGE] = function()
				local var_136_0 = pg.activity_giftpackage[iter_133_1:getConfig("config_id")]

				return not iter_133_1:isEnd() and iter_133_1.data1 < var_136_0.limit_count and underscore.any(var_136_0.skin, function(arg_137_0)
					return pg.ship_skin_template[arg_137_0].shop_id == arg_133_1.id
				end) and not underscore.all(var_136_0.skin, function(arg_138_0)
					return getProxy(ShipSkinProxy):hasNonLimitSkin(arg_138_0)
				end)
			end
		}, function()
			return
		end) then
			return iter_133_1
		end
	end
end

function var_0_0.UpdatePTRank(arg_140_0, arg_140_1)
	local var_140_0 = {}

	for iter_140_0, iter_140_1 in ipairs(arg_140_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_PT_RANK)) do
		local var_140_1 = iter_140_1:GetPTDrop()

		if iter_140_1 and not iter_140_1:isEnd() then
			assert(not var_140_0[var_140_1.type .. "_" .. var_140_1.id])

			var_140_0[var_140_1.type .. "_" .. var_140_1.id] = iter_140_1
		end
	end

	for iter_140_2, iter_140_3 in ipairs(arg_140_1) do
		local var_140_2 = var_140_0[iter_140_3.type .. "_" .. iter_140_3.id]

		if var_140_2 then
			var_140_2.data1 = var_140_2.data1 + iter_140_3.count

			arg_140_0:updateActivity(var_140_2)
		end
	end
end

function var_0_0.GetShopActivityByRes(arg_141_0, arg_141_1)
	local var_141_0 = getProxy(ShopsProxy)

	for iter_141_0, iter_141_1 in ipairs(arg_141_0:getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SHOP)) do
		local var_141_1 = var_141_0:getActivityShopById(iter_141_1.id)

		if underscore.any(var_141_1:GetResList(), function(arg_142_0)
			return arg_142_0.type == arg_141_1.type and arg_142_0.id == arg_141_1.id
		end) then
			return iter_141_1
		end
	end

	return nil
end

function var_0_0.GetPTActivityByRes(arg_143_0, arg_143_1)
	if arg_143_1.type == DROP_TYPE_VITEM then
		local var_143_0 = arg_143_1:getConfig("link_id")

		return var_143_0 and arg_143_0:getActivityById(var_143_0) or nil
	else
		for iter_143_0, iter_143_1 in ipairs(arg_143_0:getActivitiesByTypes({
			ActivityConst.ACTIVITY_TYPE_PT_RANK,
			ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2
		})) do
			local var_143_1 = iter_143_1:GetPTDrop()

			if var_143_1 and var_143_1.type == arg_143_1.type and var_143_1.id == arg_143_1.id then
				return iter_143_1
			end
		end
	end

	return nil
end

return var_0_0
