local var_0_0 = class("BlackSunOmenTaskWindow", import("view.activity.CorePage.ShadowCity.ShadowCityOmenTaskWindow"))

function var_0_0.getUIName(arg_1_0)
	return "BlackSunOmenTaskWindow"
end

function var_0_0.UpdateTaskItem(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	var_0_0.super.UpdateTaskItem(arg_2_0, arg_2_1, arg_2_2, arg_2_3)

	local var_2_0 = arg_2_2 + 1
	local var_2_1 = arg_2_0.taskGroup[arg_2_1][var_2_0]
	local var_2_2 = arg_2_0.taskProxy:getTaskById(var_2_1) or arg_2_0.taskProxy:getFinishTaskById(var_2_1)
	local var_2_3 = pg.task_data_template[var_2_1]
	local var_2_4 = var_2_2 and var_2_2:getProgress() or 0
	local var_2_5 = var_2_3.target_num
	local var_2_6, var_2_7 = var_0_0:GetProgressColor()

	var_2_4 = var_2_6 and setColorStr(var_2_4, var_2_6) or var_2_4
	var_2_5 = var_2_7 and setColorStr(var_2_5, var_2_7) or var_2_5

	setText(arg_2_3:Find("progressText"), var_2_4 .. "/" .. var_2_5)
end

function var_0_0.GetProgressColor(arg_3_0)
	return "#f26949", "#977872"
end

return var_0_0
