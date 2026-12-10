local var_0_0 = class("ActivitySpStoryNode", import("model.vo.BaseVO"))

function var_0_0.bindConfigTable(arg_1_0)
	return pg.activity_sp_story
end

var_0_0.NODE_TYPE = {
	BATTLE = 2,
	UNRELEASED = 99,
	STORY = 1,
	OPTION_BRANCH = 3
}

function var_0_0.GetType(arg_2_0)
	return arg_2_0:getConfig("story_type")
end

function var_0_0.GetStoryName(arg_3_0)
	return arg_3_0:getConfig("story")
end

function var_0_0.GetDisplayName(arg_4_0)
	return arg_4_0:getConfig("name")
end

function var_0_0.GetPreNodes(arg_5_0)
	local var_5_0 = arg_5_0:getConfig("pre_event")

	if type(var_5_0) ~= "table" then
		return {}
	end

	return var_5_0
end

function var_0_0.IsOptionNode(arg_6_0)
	local var_6_0 = arg_6_0:GetUnlockConditions()
	local var_6_1

	_.each(var_6_0, function(arg_7_0)
		if arg_7_0[1] == var_0_0.CONDITION.PRE_OPTION then
			var_6_1 = true
		end
	end)

	return var_6_1
end

function var_0_0.GetPreEvent(arg_8_0)
	local var_8_0 = arg_8_0:GetUnlockConditions()
	local var_8_1 = _.detect(var_8_0, function(arg_9_0)
		return arg_9_0[1] == var_0_0.CONDITION.PRE_PASSED or arg_9_0[1] == var_0_0.CONDITION.PRE_OPTION
	end)

	if var_8_1 and var_8_1[2] and var_8_1[2] > 0 then
		return var_8_1[2]
	end

	return 0
end

var_0_0.CONDITION = {
	TASK_FINISHED = 6,
	PRE_PASSED = 4,
	PT = 3,
	PASSCHAPTER = 2,
	PRE_OPTION = 5,
	TIME = 1
}

function var_0_0.GetUnlockConditions(arg_10_0)
	local var_10_0 = arg_10_0:getConfig("lock")

	if type(var_10_0) ~= "table" then
		return {}
	end

	return var_10_0
end

function var_0_0.GetUnlockDesc(arg_11_0)
	return arg_11_0:getConfig("unlock_conditions")
end

function var_0_0.GetCleanBG(arg_12_0)
	return arg_12_0:getConfig("change_background")
end

function var_0_0.GetCleanBGM(arg_13_0)
	return arg_13_0:getConfig("change_bgm")
end

function var_0_0.GetCleanAnimator(arg_14_0)
	local var_14_0 = arg_14_0:getConfig("change_prefab")

	if var_14_0 == "" then
		var_14_0 = nil
	end

	return var_14_0
end

function var_0_0.IsRecrew(arg_15_0)
	local var_15_0 = arg_15_0:getConfig("label_key")

	if type(var_15_0) ~= "table" then
		return nil
	end

	local var_15_1 = StoryStep.GetGlobalFlagKey(var_15_0.flagID) .. var_15_0.flagIndex

	if not PlayerPrefs.HasKey(var_15_1) then
		return false
	end

	return PlayerPrefs.GetInt(var_15_1) > 0
end

var_0_0.STATUS = {
	ACTIVE = 2,
	INACTIVE = 1,
	READED = 3
}

function var_0_0.CalcNodesStatus(arg_16_0, arg_16_1)
	local var_16_0 = var_0_0.STATUS
	local var_16_1 = 0
	local var_16_2 = 0
	local var_16_3 = false
	local var_16_4 = pg.NewStoryMgr.GetInstance()
	local var_16_5 = getProxy(TaskProxy)
	local var_16_6 = {}

	for iter_16_0, iter_16_1 in ipairs(arg_16_0) do
		var_16_6[iter_16_1:GetConfigID()] = {}
	end

	for iter_16_2, iter_16_3 in ipairs(arg_16_0) do
		local var_16_7 = iter_16_3:GetConfigID()
		local var_16_8 = true
		local var_16_9 = var_16_0.INACTIVE
		local var_16_10 = iter_16_3:GetStoryName()
		local var_16_11 = false

		if var_16_10 and var_16_10 ~= "" then
			var_16_11 = var_16_4:IsPlayed(var_16_10)
			var_16_1 = var_16_1 + (var_16_11 and 1 or 0)
			var_16_2 = var_16_2 + 1
		end

		if not var_16_11 then
			local var_16_12 = {}

			for iter_16_4, iter_16_5 in ipairs(iter_16_3:GetUnlockConditions()) do
				local var_16_13 = true

				if iter_16_5[1] == var_0_0.CONDITION.TIME then
					var_16_13 = pg.TimeMgr.GetInstance():parseTimeFromConfig(iter_16_5[2]) <= pg.TimeMgr.GetInstance():GetServerTime()
				elseif iter_16_5[1] == var_0_0.CONDITION.PASSCHAPTER then
					var_16_13 = iter_16_4.all(iter_16_5[2], function(arg_17_0)
						return getProxy(ChapterProxy):getChapterById(arg_17_0, true):isClear()
					end)
				elseif iter_16_5[1] == var_0_0.CONDITION.PT then
					local var_16_14 = iter_16_5[2][1]
					local var_16_15 = iter_16_5[2][2]
					local var_16_16 = iter_16_5[2][3]
					local var_16_17 = 0

					if var_16_14 == DROP_TYPE_RESOURCE then
						var_16_17 = getProxy(PlayerProxy):getRawData():getResource(var_16_15)
					elseif var_16_14 == DROP_TYPE_ITEM then
						var_16_17 = getProxy(BagProxy):getItemCountById(var_16_15)
					end

					var_16_13 = var_16_16 <= var_16_17
					var_16_6[var_16_7].reuqire = var_16_16
				elseif iter_16_5[1] == var_0_0.CONDITION.PRE_PASSED then
					local var_16_18 = var_16_6[iter_16_3:GetPreEvent()]

					var_16_13 = var_16_18 ~= nil and var_16_18.status == var_16_0.READED
				elseif iter_16_5[1] == var_0_0.CONDITION.TASK_FINISHED then
					local var_16_19 = var_16_5:getFinishTaskById(iter_16_5[2]) ~= nil

					var_16_13 = var_16_19
					var_16_6[var_16_7].hasTaskCondition = true
					var_16_6[var_16_7].taskConditionFinished = var_16_19

					if not var_16_19 and iter_16_5[3] and iter_16_5[3] ~= "" then
						var_16_6[var_16_7].taskConditionTextKey = iter_16_5[3]
					end
				end

				table.insert(var_16_12, var_16_13)

				var_16_8 = var_16_8 and var_16_13
			end

			var_16_6[var_16_7].conditionFinishedList = var_16_12
		end

		if var_16_11 then
			var_16_9 = var_16_0.READED
		elseif var_16_8 then
			var_16_9 = var_16_0.ACTIVE
		end

		var_16_6[var_16_7].status = var_16_9

		if var_16_9 == var_16_0.ACTIVE then
			var_16_3 = true

			if arg_16_1 then
				break
			end
		end
	end

	return var_16_6, var_16_1, var_16_2, var_16_3
end

function var_0_0.HasReadableStory(arg_18_0)
	if not arg_18_0 then
		return false
	end

	local var_18_0 = arg_18_0:getConfig("config_client").storys

	if not var_18_0 then
		return false
	end

	local var_18_1 = {}

	for iter_18_0, iter_18_1 in ipairs(var_18_0) do
		table.insert(var_18_1, var_0_0.New({
			configId = iter_18_1
		}))
	end

	local var_18_2, var_18_3, var_18_4, var_18_5 = var_0_0.CalcNodesStatus(var_18_1, true)

	return var_18_5
end

function var_0_0.GetOptionBranchByStoryName(arg_19_0, arg_19_1)
	local var_19_0 = pg.activity_sp_story
	local var_19_1

	for iter_19_0, iter_19_1 in pairs(var_19_0) do
		if iter_19_1.story == arg_19_0 then
			var_19_1 = iter_19_0
		end
	end

	local var_19_2

	for iter_19_2, iter_19_3 in pairs(var_19_0) do
		if iter_19_3.lock then
			_.each(iter_19_3.lock, function(arg_20_0)
				if arg_20_0[1] == var_0_0.CONDITION.PRE_OPTION and arg_20_0[2] == var_19_1 and arg_20_0[3] == arg_19_1 then
					var_19_2 = iter_19_3
				end
			end)
		end
	end

	return var_19_2
end

return var_0_0
