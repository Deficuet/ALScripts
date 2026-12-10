pg = pg or {}

local var_0_0 = pg

var_0_0.PushNotificationMgr = singletonClass("PushNotificationMgr")

local var_0_1 = var_0_0.PushNotificationMgr

var_0_1.PUSH_TYPE_EVENT = 1
var_0_1.PUSH_TYPE_GOLD = 2
var_0_1.PUSH_TYPE_OIL = 3
var_0_1.PUSH_TYPE_BACKYARD = 4
var_0_1.PUSH_TYPE_SCHOOL = 5
var_0_1.PUSH_TYPE_CLASS = 6
var_0_1.PUSH_TYPE_TECHNOLOGY = 7
var_0_1.PUSH_TYPE_BLUEPRINT = 8
var_0_1.PUSH_TYPE_COMMANDER = 9
var_0_1.PUSH_TYPE_GUILD_MISSION_FORMATION = 10

local var_0_2 = {}

function var_0_1.Init(arg_1_0)
	var_0_2 = {}

	for iter_1_0, iter_1_1 in ipairs(var_0_0.push_data_template.all) do
		local var_1_0 = var_0_0.push_data_template[iter_1_1]
		local var_1_1 = PlayerPrefs.GetInt("push_setting_" .. var_1_0.id)

		var_0_2[var_1_0.id] = var_1_1 == 0
	end
end

function var_0_1.Reset(arg_2_0)
	var_0_2 = {}

	for iter_2_0, iter_2_1 in ipairs(var_0_0.push_data_template.all) do
		local var_2_0 = var_0_0.push_data_template[iter_2_1]

		PlayerPrefs.SetInt("push_setting_" .. var_2_0.id, 0)

		var_0_2[var_2_0.id] = true
	end
end

function var_0_1.setSwitch(arg_3_0, arg_3_1, arg_3_2)
	if not var_0_0.push_data_template[arg_3_1] then
		return
	end

	var_0_2[arg_3_1] = arg_3_2

	PlayerPrefs.SetInt("push_setting_" .. arg_3_1, arg_3_2 and 0 or 1)
end

function var_0_1.isEnabled(arg_4_0, arg_4_1)
	return var_0_2[arg_4_1]
end

local var_0_3 = {}

function var_0_1.Push(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	local var_5_0 = arg_5_3 - var_0_0.TimeMgr.GetInstance():GetServerTime()
	local var_5_1 = os.time() + var_5_0

	arg_5_0:log(arg_5_1, arg_5_2, var_5_1)

	local var_5_2 = {
		title = arg_5_1,
		content = arg_5_2,
		offsetSecond = var_5_0
	}

	table.insert(var_0_3, var_5_2)
end

function var_0_1.PushCache(arg_6_0)
	for iter_6_0, iter_6_1 in ipairs(var_0_3) do
		local var_6_0 = iter_6_0
		local var_6_1 = iter_6_1.title
		local var_6_2 = iter_6_1.content
		local var_6_3 = iter_6_1.offsetSecond * 1000

		YSNormalTool.NotificationTool.ScheduleNotification(var_6_0, var_6_1, var_6_2, var_6_3, "ys_icon_notification")
	end
end

function var_0_1.cancelAll(arg_7_0)
	originalPrint("取消通知")
	YSNormalTool.NotificationTool.CancelAllNotification()

	var_0_3 = {}
end

function var_0_1.PushAll(arg_8_0)
	local var_8_0 = getProxy(PlayerProxy)

	if var_8_0 and var_8_0:getInited() then
		if not PUSH_NOTIFICATION_TEST_TAG then
			arg_8_0:cancelAll()
		end

		if var_0_2[var_0_1.PUSH_TYPE_EVENT] then
			arg_8_0:PushEvent()
		end

		if var_0_2[var_0_1.PUSH_TYPE_GOLD] then
			arg_8_0:PushGold()
		end

		if var_0_2[var_0_1.PUSH_TYPE_OIL] then
			arg_8_0:PushOil()
		end

		if var_0_2[var_0_1.PUSH_TYPE_BACKYARD] then
			arg_8_0:PushBackyard()
		end

		if var_0_2[var_0_1.PUSH_TYPE_SCHOOL] then
			arg_8_0:PushSchool()
		end

		if var_0_2[var_0_1.PUSH_TYPE_TECHNOLOGY] then
			arg_8_0:PushTechnlogy()
		end

		if var_0_2[var_0_1.PUSH_TYPE_BLUEPRINT] then
			arg_8_0:PushBluePrint()
		end

		if var_0_2[var_0_1.PUSH_TYPE_COMMANDER] then
			arg_8_0:PushCommander()
		end

		if var_0_2[var_0_1.PUSH_TYPE_GUILD_MISSION_FORMATION] then
			arg_8_0:PushGuildMissionFormation()
		end

		arg_8_0:PushCache()
	end
end

function var_0_1.PushEvent(arg_9_0)
	local var_9_0 = getProxy(EventProxy):getActiveEvents()
	local var_9_1 = var_0_0.push_data_template[arg_9_0.PUSH_TYPE_EVENT]

	for iter_9_0, iter_9_1 in ipairs(var_9_0) do
		local var_9_2 = string.gsub(var_9_1.content, "$1", iter_9_1.template.title)

		arg_9_0:Push(var_9_1.title, var_9_2, iter_9_1.finishTime)
	end
end

function var_0_1.PushGold(arg_10_0)
	local var_10_0 = getProxy(NavalAcademyProxy):GetGoldVO()
	local var_10_1 = var_10_0:bindConfigTable()
	local var_10_2 = var_10_0:GetLevel()
	local var_10_3 = var_10_1[var_10_2].store
	local var_10_4 = var_10_1[var_10_2].production
	local var_10_5 = var_10_1[var_10_2].hour_time
	local var_10_6 = getProxy(PlayerProxy).data
	local var_10_7 = var_10_6.resUpdateTm
	local var_10_8 = var_10_6.goldField

	if var_10_8 < var_10_3 then
		local var_10_9 = var_10_7 + (var_10_3 - var_10_8) / var_10_4 * 60 * 60 / 3

		if var_10_9 > var_0_0.TimeMgr.GetInstance():GetServerTime() then
			local var_10_10 = var_0_0.push_data_template[arg_10_0.PUSH_TYPE_GOLD]

			arg_10_0:Push(var_10_10.title, var_10_10.content, var_10_9)
		end
	end
end

function var_0_1.PushOil(arg_11_0)
	local var_11_0 = getProxy(NavalAcademyProxy):GetOilVO()
	local var_11_1 = var_11_0:bindConfigTable()
	local var_11_2 = var_11_0:GetLevel()
	local var_11_3 = var_11_1[var_11_2].store
	local var_11_4 = var_11_1[var_11_2].production
	local var_11_5 = var_11_1[var_11_2].hour_time
	local var_11_6 = getProxy(PlayerProxy).data
	local var_11_7 = var_11_6.resUpdateTm
	local var_11_8 = var_11_6.oilField

	if var_11_8 < var_11_3 then
		local var_11_9 = var_11_7 + (var_11_3 - var_11_8) / var_11_4 * 60 * 60 / 3

		if var_11_9 > var_0_0.TimeMgr.GetInstance():GetServerTime() then
			local var_11_10 = var_0_0.push_data_template[arg_11_0.PUSH_TYPE_OIL]

			arg_11_0:Push(var_11_10.title, var_11_10.content, var_11_9)
		end
	end
end

function var_0_1.PushBackyard(arg_12_0)
	local var_12_0 = getProxy(DormProxy):getRawData():getFoodLeftTime()

	if var_12_0 > var_0_0.TimeMgr.GetInstance():GetServerTime() then
		local var_12_1 = var_0_0.push_data_template[arg_12_0.PUSH_TYPE_BACKYARD]

		arg_12_0:Push(var_12_1.title, var_12_1.content, var_12_0)
	end
end

function var_0_1.PushSchool(arg_13_0)
	local var_13_0 = getProxy(NavalAcademyProxy):getStudents()
	local var_13_1 = var_0_0.push_data_template[arg_13_0.PUSH_TYPE_SCHOOL]
	local var_13_2 = getProxy(BayProxy):getData()

	for iter_13_0, iter_13_1 in ipairs(var_13_0) do
		if iter_13_1.finishTime > var_0_0.TimeMgr.GetInstance():GetServerTime() then
			local var_13_3 = var_13_2[iter_13_1.shipId]
			local var_13_4 = iter_13_1:getSkillId(var_13_3)
			local var_13_5 = var_13_3.skills[var_13_4]
			local var_13_6 = var_13_3:getName()
			local var_13_7 = getSkillName(iter_13_1:getSkillId(var_13_3))
			local var_13_8 = string.gsub(var_13_1.content, "$1", var_13_6)
			local var_13_9 = string.gsub(var_13_8, "$2", var_13_7)

			arg_13_0:Push(var_13_1.title, var_13_9, iter_13_1.finishTime)
		end
	end
end

function var_0_1.PushTechnlogy(arg_14_0)
	local var_14_0 = var_0_0.push_data_template[var_0_1.PUSH_TYPE_TECHNOLOGY]
	local var_14_1 = getProxy(TechnologyProxy)

	if var_14_0 and var_14_1 then
		local var_14_2 = var_14_1:getPlanningTechnologys()

		if #var_14_2 > 0 and not var_14_2[#var_14_2]:isFinish() then
			arg_14_0:Push(var_14_0.title, var_14_0.content, var_14_2[#var_14_2].time)
		end
	end
end

function var_0_1.PushBluePrint(arg_15_0)
	local var_15_0 = var_0_0.push_data_template[var_0_1.PUSH_TYPE_BLUEPRINT]
	local var_15_1 = getProxy(TechnologyProxy)
	local var_15_2 = getProxy(TaskProxy)

	if var_15_0 and var_15_1 and var_15_2 then
		local var_15_3 = var_15_1:getBuildingBluePrint()

		if var_15_3 then
			local var_15_4 = var_15_3:getTaskIds()

			for iter_15_0, iter_15_1 in ipairs(var_15_4) do
				local var_15_5 = var_15_3:getTaskOpenTimeStamp(iter_15_1)

				if var_15_5 > var_0_0.TimeMgr.GetInstance():GetServerTime() then
					local var_15_6 = var_15_2:getTaskById(iter_15_1) or var_15_2:getFinishTaskById(iter_15_1)
					local var_15_7 = var_15_2:isFinishPrevTasks(iter_15_1)

					if not var_15_6 and var_15_7 then
						local var_15_8 = var_15_3:getShipVO()
						local var_15_9 = string.gsub(var_15_0.content, "$1", var_15_8:getConfig("name"))

						arg_15_0:Push(var_15_0.title, var_15_9, var_15_5)
					end
				end
			end
		end
	end
end

function var_0_1.PushCommander(arg_16_0)
	local var_16_0 = var_0_0.push_data_template[var_0_1.PUSH_TYPE_COMMANDER]
	local var_16_1 = getProxy(CommanderProxy)

	if var_16_0 and var_16_1 then
		local var_16_2 = var_16_1:getBoxes()

		for iter_16_0, iter_16_1 in pairs(var_16_2) do
			if iter_16_1:getState() == CommanderBox.STATE_STARTING then
				local var_16_3 = var_16_0.content

				arg_16_0:Push(var_16_0.title, var_16_3, iter_16_1.finishTime)

				break
			end
		end
	end
end

function var_0_1.PushGuildMissionFormation(arg_17_0)
	local var_17_0 = getProxy(GuildProxy):getRawData()

	if not var_17_0 then
		return
	end

	local var_17_1 = var_17_0:GetActiveEvent()

	if not var_17_1 or var_17_1 and not var_17_1:IsParticipant() then
		return
	end

	local var_17_2 = var_17_1:GetUnlockMission()

	if not var_17_2 then
		return
	end

	local var_17_3 = var_17_2:GetNextFormationTime()

	if var_17_3 <= var_0_0.TimeMgr.GetInstance():GetServerTime() then
		return
	end

	local var_17_4 = var_0_0.push_data_template[var_0_1.PUSH_TYPE_GUILD_MISSION_FORMATION]

	arg_17_0:Push(var_17_4.title, var_17_4.content, var_17_3)
end

function var_0_1.log(arg_18_0, arg_18_1, arg_18_2, arg_18_3)
	local var_18_0 = arg_18_3 - os.time()
	local var_18_1 = var_0_0.TimeMgr.GetInstance():CTimeDescC(arg_18_3)

	originalPrint(var_18_1, "-", arg_18_1, " - ", arg_18_2, " - ", var_18_0, "s后推送")
end
