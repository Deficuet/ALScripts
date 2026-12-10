local var_0_0 = class("CoreStoryTemplatePage", import("view.activity.CorePage.CoreActivityPage"))

function var_0_0.OnInit(arg_1_0)
	arg_1_0.bg = arg_1_0._tf:Find("bg_story")
	arg_1_0.ad = arg_1_0._tf:Find("AD")
	arg_1_0.goBtn = arg_1_0._tf:Find("AD/go_btn")
	arg_1_0.scenario = CoreScenarioTemplatePage.New(arg_1_0._tf)

	arg_1_0.scenario:SetCoreStoryPage(arg_1_0)

	arg_1_0.currentBG = nil
end

function var_0_0.OnFirstFlush(arg_2_0)
	onButton(arg_2_0, arg_2_0.goBtn, function()
		arg_2_0.scenario:Load()
		arg_2_0.scenario:SetActivity(arg_2_0.activity)
		arg_2_0.scenario:UpdateStoryTask()
		arg_2_0.scenario:ActionInvoke("UpdateView")
		arg_2_0:ShowScenarioLayer(true)
	end, SFX_PANEL)
end

function var_0_0.OnShowFlush(arg_4_0)
	var_0_0.super.OnShowFlush(arg_4_0)

	if arg_4_0.coreActivityUI.contextData.activeScenario then
		arg_4_0.scenario.needFocusStory = true

		triggerButton(arg_4_0.goBtn)
	end
end

function var_0_0.SwitchBG(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	if not arg_5_1 or #arg_5_1 <= 0 then
		existCall(arg_5_2)

		return
	elseif arg_5_3 then
		-- block empty
	elseif table.equal(arg_5_0.currentBG, arg_5_1) then
		return
	end

	arg_5_0.currentBG = arg_5_1

	SetActive(arg_5_0.bg, true)
	arg_5_0._loader:GetImageSprite("bg/" .. arg_5_1[1].BG, "", arg_5_0.bg, false)
end

function var_0_0.ShowScenarioLayer(arg_6_0, arg_6_1)
	if arg_6_1 then
		arg_6_0.scenario:ActionInvoke("Show")
		arg_6_0.coreActivityUI:ActiveScenarioLayer(true)
		SetActive(arg_6_0.ad, false)
		SetActive(arg_6_0.bg, true)
	else
		arg_6_0.scenario:Hide()
		arg_6_0.coreActivityUI:ActiveScenarioLayer(false)
		SetActive(arg_6_0.ad, true)
		SetActive(arg_6_0.bg, false)
	end
end

function var_0_0.IsShowingPopWindow(arg_7_0)
	return arg_7_0.scenario:isShowing()
end

function var_0_0.ClosePopWindow(arg_8_0)
	arg_8_0.scenario:Hide()
	arg_8_0:ShowScenarioLayer(false)
end

return var_0_0
