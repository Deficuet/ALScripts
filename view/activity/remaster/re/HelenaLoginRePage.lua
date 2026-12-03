local var_0_0 = class("HelenaLoginRePage", import("view.activity.CorePage.CoreLoginTemplatePage"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	var_0_0.super.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	ActivityRemasterUtil.AdapterCoreScene(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
end

function var_0_0.OnDataSetting(arg_2_0)
	arg_2_0.nday = 0
	arg_2_0.taskProxy = getProxy(TaskProxy)
	arg_2_0.taskGroup = arg_2_0.activity:getConfig("config_data")
	arg_2_0.preStory = arg_2_0.activity:getConfig("config_client").firstStory

	if arg_2_0.preStory ~= nil then
		pg.NewStoryMgr.GetInstance():Play(arg_2_0.preStory)
	end

	return updateActivityTaskStatus(arg_2_0.activity)
end

function var_0_0.OnUpdateFlush(arg_3_0)
	arg_3_0.nday = arg_3_0.activity.data3

	arg_3_0:UpdateTime()
	arg_3_0:PlayStory()

	if arg_3_0.dayTF then
		setText(arg_3_0.dayTF, arg_3_0.nday .. "/" .. #arg_3_0.taskGroup)
	end

	arg_3_0.uilist:align(#arg_3_0.taskGroup[arg_3_0.nday])
end

function var_0_0.PlayStory(arg_4_0)
	local var_4_0 = arg_4_0.activity:getConfig("config_client").story
	local var_4_1 = arg_4_0.nday - 1

	if arg_4_0.nday < 8 then
		local var_4_2 = arg_4_0.taskGroup[arg_4_0.nday][1]
		local var_4_3 = arg_4_0.taskGroup[arg_4_0.nday][2]
		local var_4_4 = arg_4_0.taskProxy:getTaskById(var_4_2) or arg_4_0.taskProxy:getFinishTaskById(var_4_2)
		local var_4_5 = arg_4_0.taskProxy:getTaskById(var_4_3) or arg_4_0.taskProxy:getFinishTaskById(var_4_3)

		if var_4_4:getTaskStatus() == 2 and var_4_5:getTaskStatus() == 2 then
			var_4_1 = var_4_1 + 1
		end
	end

	if checkExist(var_4_0, {
		var_4_1
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(var_4_0[var_4_1][1])
	end
end

function var_0_0.GetProgressColor(arg_5_0)
	return "#466cd4", "#737373"
end

function var_0_0.UpdateTime(arg_6_0)
	ActivityRemasterUtil.UpdateTime(arg_6_0)
end

return var_0_0
