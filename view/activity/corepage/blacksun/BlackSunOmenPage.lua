local var_0_0 = class("BlackSunOmenPage", import("view.activity.CorePage.StarsCity.StarsCityOmenPage"))

function var_0_0.OnInit(arg_1_0)
	var_0_0.super.OnInit(arg_1_0)

	arg_1_0.redPoint = arg_1_0.btnStory:Find("red")
	arg_1_0.rpEffect = arg_1_0.btnStory:Find("glow")
	arg_1_0.taskWindow = BlackSunOmenTaskWindow.New(arg_1_0._tf, arg_1_0.event)
end

function var_0_0.GetOutPostScenarioPage(arg_2_0)
	return BlackSunScenarioPage
end

function var_0_0.GetProgressColor(arg_3_0)
	return "#f26949", "#977872"
end

function var_0_0.OnUpdateFlush(arg_4_0)
	var_0_0.super.OnUpdateFlush(arg_4_0)
	arg_4_0:refreshStoryPoint()
end

function var_0_0.refreshStoryPoint(arg_5_0)
	if not arg_5_0.redPoint then
		return
	end

	setActive(arg_5_0.redPoint, ActivitySpStoryNode.HasReadableStory(arg_5_0.activity))

	if not arg_5_0.rpEffect then
		return
	end

	setActive(arg_5_0.rpEffect, ActivitySpStoryNode.HasReadableStory(arg_5_0.activity))
end

function var_0_0.SetBtnLocal(arg_6_0, arg_6_1)
	return
end

return var_0_0
