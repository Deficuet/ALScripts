local var_0_0 = class("StarsCityOmenPage", import("view.activity.CorePage.CoreLoginTemplatePage"))

function var_0_0.OnInit(arg_1_0)
	arg_1_0.bg = arg_1_0._tf:Find("bg")
	arg_1_0.dayTF = arg_1_0.bg:Find("total_progress/day")
	arg_1_0.maxDayTF = arg_1_0.bg:Find("total_progress/max_day")
	arg_1_0.item = arg_1_0.bg:Find("item")
	arg_1_0.items = arg_1_0.bg:Find("items")
	arg_1_0.uilist = UIItemList.New(arg_1_0.items, arg_1_0.item)
	arg_1_0.btnDetail = arg_1_0.bg:Find("btn_detail")
	arg_1_0.txtDetail = arg_1_0.btnDetail:Find("detail")
	arg_1_0.ruleTxt = arg_1_0.bg:Find("rule_get")
	arg_1_0.btnStory = arg_1_0.bg:Find("btn_story")
	arg_1_0.redPoint = arg_1_0.btnStory:Find("red")
	arg_1_0.scenario = arg_1_0:GetOutPostScenarioPage().New(arg_1_0._tf, arg_1_0.event)

	arg_1_0.scenario:SetCoreStoryPage(arg_1_0)
	arg_1_0.scenario:RegisterView(arg_1_0.coreActivityUI)

	arg_1_0.taskWindow = StarsCityOmenTaskWindow.New(arg_1_0._tf, arg_1_0.event)

	setActive(arg_1_0.item, false)

	arg_1_0.progressLabel = arg_1_0.bg:Find("total_progress/label")

	setText(arg_1_0.progressLabel, i18n("Outpost_20250904_Progress"))
	setText(arg_1_0.txtDetail, i18n("Outpost_20260514_Detail"))
	setText(arg_1_0.ruleTxt, i18n("Outpost_20260806_rule"))
end

function var_0_0.GetOutPostScenarioPage(arg_2_0)
	return OutPostScenarioPage_260806
end

function var_0_0.OnDataSetting(arg_3_0)
	arg_3_0.nday = 0
	arg_3_0.taskProxy = getProxy(TaskProxy)
	arg_3_0.taskGroup = arg_3_0.activity:getConfig("config_client").unlock_task

	return updateActivityTaskStatus(arg_3_0.activity)
end

function var_0_0.OnFirstFlush(arg_4_0)
	var_0_0.super.OnFirstFlush(arg_4_0)
	setActive(arg_4_0.maxTF, #arg_4_0.taskGroup)
	onButton(arg_4_0, arg_4_0.btnDetail, function()
		arg_4_0.taskWindow:ExecuteAction("Show", arg_4_0.activity)
	end, SFX_PANEL)
	onButton(arg_4_0, arg_4_0.btnStory, function()
		if arg_4_0.scenario then
			arg_4_0.scenario:Load()
			arg_4_0.scenario:SetActivity(arg_4_0.activity)
			arg_4_0.scenario:UpdateStoryTask()
			arg_4_0.scenario:ActionInvoke("UpdateView")
			arg_4_0:ShowScenarioLayer(true)

			local var_6_0 = Activity.GetPlayerActivyIDKey(arg_4_0.activity.id)

			PlayerPrefs.SetInt(var_6_0, 1)
			PlayerPrefs.Save()
			arg_4_0:refreshStoryPoint()
		end
	end, SFX_PANEL)
end

function var_0_0.ShowScenarioLayer(arg_7_0, arg_7_1)
	if arg_7_1 then
		arg_7_0.coreActivityUI:ActiveScenarioLayer(true)

		if arg_7_0.scenario then
			arg_7_0.scenario:ActionInvoke("Show")
		end
	else
		if arg_7_0.scenario then
			arg_7_0.scenario:Hide()
		end

		arg_7_0.coreActivityUI:ActiveScenarioLayer(false)
	end
end

function var_0_0.IsShowingPopWindow(arg_8_0)
	if arg_8_0.scenario then
		return arg_8_0.scenario:isShowing()
	end
end

function var_0_0.ClosePopWindow(arg_9_0)
	if arg_9_0.scenario then
		arg_9_0.scenario:Hide()
		arg_9_0:ShowScenarioLayer(false)
	end
end

function var_0_0.OnUpdateFlush(arg_10_0)
	local var_10_0 = #arg_10_0.taskGroup

	arg_10_0.nday = arg_10_0:getTaskIdx(arg_10_0.activity)

	arg_10_0:PlayStory()
	arg_10_0:refreshStoryPoint()

	if arg_10_0.dayTF then
		setText(arg_10_0.dayTF, "DAY " .. arg_10_0.nday)
		setText(arg_10_0.maxDayTF, "/" .. var_10_0)
	end

	arg_10_0.uilist:align(#arg_10_0.taskGroup[arg_10_0.nday])

	if arg_10_0.taskWindow:isShowing() then
		arg_10_0.taskWindow:ExecuteAction("Show", arg_10_0.activity)
	end
end

function var_0_0.UpdateTask(arg_11_0, arg_11_1, arg_11_2)
	local var_11_0 = arg_11_1 + 1
	local var_11_1 = arg_11_2:Find("item")
	local var_11_2 = arg_11_0.taskGroup[arg_11_0.nday][var_11_0]
	local var_11_3 = arg_11_0.taskProxy:getTaskById(var_11_2) or arg_11_0.taskProxy:getFinishTaskById(var_11_2)

	assert(var_11_3, "without this task by id: " .. var_11_2)

	local var_11_4 = Drop.Create(var_11_3:getConfig("award_display")[1])

	updateDrop(var_11_1, var_11_4)
	onButton(arg_11_0, var_11_1, function()
		arg_11_0:emit(BaseUI.ON_DROP, var_11_4)
	end, SFX_PANEL)

	local var_11_5 = var_11_3:getProgress()
	local var_11_6 = var_11_3:getConfig("target_num")

	setScrollText(arg_11_2:Find("mask/description"), var_11_3:getConfig("desc"))

	local var_11_7, var_11_8 = arg_11_0:GetProgressColor()
	local var_11_9

	var_11_9 = var_11_7 and setColorStr(var_11_5, var_11_7) or var_11_5

	local var_11_10

	var_11_10 = var_11_8 and setColorStr("/" .. var_11_6, var_11_8) or "/" .. var_11_6

	setText(arg_11_2:Find("progressText"), var_11_9 .. var_11_10)
	setSlider(arg_11_2:Find("progress"), 0, var_11_6, var_11_5)

	local var_11_11 = arg_11_2:Find("go_btn")
	local var_11_12 = arg_11_2:Find("get_btn")
	local var_11_13 = arg_11_2:Find("got_btn")

	arg_11_0:SetBtnLocal(arg_11_2)

	local var_11_14 = var_11_3:getTaskStatus()

	setActive(var_11_11, var_11_14 == 0)
	setActive(var_11_12, var_11_14 == 1)
	setActive(var_11_13, var_11_14 == 2)
	onButton(arg_11_0, var_11_11, function()
		arg_11_0:emit(ActivityMediator.ON_TASK_GO, var_11_3)
	end, SFX_PANEL)
	onButton(arg_11_0, var_11_12, function()
		local var_14_0 = {}
		local var_14_1 = var_11_3:getConfig("award_display")
		local var_14_2 = getProxy(PlayerProxy):getRawData()
		local var_14_3 = pg.gameset.urpt_chapter_max.description[1]
		local var_14_4 = LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(var_14_3)
		local var_14_5, var_14_6 = Task.StaticJudgeOverflow(var_14_2.gold, var_14_2.oil, var_14_4, true, true, var_14_1)

		if var_14_5 then
			table.insert(var_14_0, function(arg_15_0)
				pg.MsgboxMgr.GetInstance():ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = var_14_6,
					onYes = arg_15_0
				})
			end)
		end

		seriesAsync(var_14_0, function()
			arg_11_0:emit(ActivityMediator.ON_TASK_SUBMIT, var_11_3)
		end)
	end, SFX_PANEL)
end

function var_0_0.getTaskIdx(arg_17_0, arg_17_1)
	local var_17_0 = 1
	local var_17_1 = arg_17_1:getNDay()
	local var_17_2 = #arg_17_0.taskGroup
	local var_17_3 = math.min(var_17_1, var_17_2)
	local var_17_4 = true

	for iter_17_0 = 1, var_17_3 do
		if not var_17_4 then
			break
		end

		var_17_0 = iter_17_0

		if iter_17_0 < var_17_3 then
			for iter_17_1, iter_17_2 in ipairs(arg_17_0.taskGroup[iter_17_0]) do
				if not arg_17_0:isTaskFinished(iter_17_2) then
					var_17_4 = false

					break
				end
			end
		end
	end

	return math.min(var_17_0, var_17_2)
end

function var_0_0.isTaskFinished(arg_18_0, arg_18_1)
	if not arg_18_0.taskProxy then
		arg_18_0.taskProxy = getProxy(TaskProxy)
	end

	local var_18_0 = arg_18_0.taskProxy:getTaskById(arg_18_1) or arg_18_0.taskProxy:getFinishTaskById(arg_18_1)

	return var_18_0 and var_18_0:getTaskStatus() == 2
end

function var_0_0.refreshStoryPoint(arg_19_0)
	local var_19_0 = Activity.GetPlayerActivyIDKey(arg_19_0.activity.id)
	local var_19_1 = PlayerPrefs.GetInt(var_19_0, 0) == 0

	setActive(arg_19_0.redPoint, var_19_1)
end

function var_0_0.GetProgressColor(arg_20_0)
	return "#FFFFFF", "#C3C3C3"
end

function var_0_0.SetBtnLocal(arg_21_0, arg_21_1)
	local var_21_0 = arg_21_1:Find("get_btn")
	local var_21_1 = arg_21_1:Find("go_btn")
	local var_21_2 = arg_21_1:Find("got_btn")

	setText(var_21_0:Find("Text"), i18n("LiquorFloorTaskUI_get"))
	setText(var_21_1:Find("Text"), i18n("LiquorFloorTaskUI_go"))
	setText(var_21_2:Find("Text"), i18n("LiquorFloorTaskUI_got"))
end

function var_0_0.OnHideFlush(arg_22_0)
	if arg_22_0.taskWindow:isShowing() then
		arg_22_0.taskWindow:Hide()
	end
end

function var_0_0.OnDestroy(arg_23_0)
	if arg_23_0.taskWindow then
		arg_23_0.taskWindow:Hide()
		arg_23_0.taskWindow:Destroy()

		arg_23_0.taskWindow = nil
	end

	if arg_23_0.scenario then
		if arg_23_0.scenario:isShowing() then
			arg_23_0.scenario:Hide()
		end

		arg_23_0.scenario:Destroy()
	end
end

return var_0_0
