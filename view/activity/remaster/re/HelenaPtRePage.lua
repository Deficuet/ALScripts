local var_0_0 = class("HelenaPtRePage", import("view.activity.CorePage.CorePageNewPtTemplatePage"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	var_0_0.super.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	ActivityRemasterUtil.AdapterCoreScene(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
end

function var_0_0.UpdateAward(arg_2_0, arg_2_1, arg_2_2)
	local var_2_0 = arg_2_1 + 1
	local var_2_1 = arg_2_0.awardList[var_2_0].drop

	updateDrop(arg_2_2:Find("icon"), var_2_1)
	setText(arg_2_2:Find("pt"), arg_2_0.awardList[var_2_0].target)

	local var_2_2 = var_2_0 <= arg_2_0.ptData:GetLevel()
	local var_2_3 = not var_2_2 and var_2_0 <= arg_2_0.ptData:GetMaxAvailableTargetIndex()
	local var_2_4 = not var_2_2 and not var_2_3

	setActive(arg_2_2:Find("got"), var_2_2)
	setActive(arg_2_2:Find("get"), var_2_3)
	setActive(arg_2_2:Find("lock"), not var_2_3)
	setActive(arg_2_2:Find("lock/lock"), var_2_4)
	onButton(arg_2_0, arg_2_2, function()
		arg_2_0:emit(BaseUI.ON_DROP, var_2_1)
	end, SFX_PANEL)
end

function var_0_0.OnFirstFlush(arg_4_0)
	var_0_0.super.OnFirstFlush(arg_4_0)
	arg_4_0:UpdateTime()
end

function var_0_0.UpdateTime(arg_5_0)
	ActivityRemasterUtil.UpdateTime(arg_5_0)
end

return var_0_0
