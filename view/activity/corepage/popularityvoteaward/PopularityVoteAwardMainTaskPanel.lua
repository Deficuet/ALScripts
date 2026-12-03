local var_0_0 = class("PopularityVoteAwardMainTaskPanel", import("view.base.BaseSubView"))
local var_0_1 = Vector2(23.7, 0)
local var_0_2 = Color.NewHex("#4172FF")
local var_0_3 = Color.NewHex("#5C83AC")

function var_0_0.getUIName(arg_1_0)
	return "PopularityVoteAwardTaskPanel"
end

function var_0_0.OnLoaded(arg_2_0)
	arg_2_0.uiTaskList = UIItemList.New(arg_2_0._tf:Find("frame/scrollrect/content"), arg_2_0._tf:Find("frame/scrollrect/content/tpl"))
	arg_2_0.uiPtList = UIItemList.New(arg_2_0._tf:Find("frame/award"), arg_2_0._tf:Find("frame/award/1"))
	arg_2_0.ptItemPositions = {}

	arg_2_0.uiPtList:each(function(arg_3_0, arg_3_1)
		arg_2_0.ptItemPositions[arg_3_0 + 1] = getAnchoredPosition(arg_3_1)
	end)

	arg_2_0.ptProgressText = arg_2_0._tf:Find("frame/Text/Text")
	arg_2_0.getAllPtBtn = arg_2_0._tf:Find("frame/get_all")

	setText(arg_2_0._tf:Find("frame/Text/label"), i18n("PopularityVoteAwardMainTaskPanel_pt_progress"))
end

function var_0_0.OnInit(arg_4_0)
	onButton(arg_4_0, arg_4_0._tf, function()
		arg_4_0:Hide()
	end, SFX_CANCEL)
	onButton(arg_4_0, arg_4_0._tf:Find("frame/title/close"), function()
		arg_4_0:Hide()
	end, SFX_CANCEL)
	onButton(arg_4_0, arg_4_0.getAllPtBtn, function()
		local var_7_0 = arg_4_0:GetCanGetTaskList()

		if not arg_4_0.ptData:AnyAwardCanGet() and #var_7_0 == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("main_mailMediator_notingToTake"))

			return
		end

		local function var_7_1()
			arg_4_0.ptData:Update(getProxy(ActivityProxy):RawGetActivityById(arg_4_0.ptData:GetId()))

			if arg_4_0.ptData:AnyAwardCanGet() then
				arg_4_0:emit(ActivityMediator.EVENT_PT_OPERATION, {
					cmd = 4,
					activity_id = arg_4_0.ptData:GetId(),
					arg1 = arg_4_0.ptData:GetCurrTarget()
				})
			end
		end

		if #var_7_0 > 0 then
			arg_4_0:emit(PopularityVoteAwardMainTaskMediator.ON_TASK_SUBMIT_ONESTEP, arg_4_0.taskAct.id, var_7_0, function(arg_9_0)
				if arg_9_0 then
					var_7_1()
				end
			end)
		else
			var_7_1()
		end
	end, SFX_CONFIRM)
end

function var_0_0.Show(arg_10_0, arg_10_1)
	var_0_0.super.Show(arg_10_0)
	pg.m02:registerMediator(PopularityVoteAwardMainTaskMediator.New(arg_10_0))

	local var_10_0 = arg_10_1:getConfig("config_client").pt_act
	local var_10_1 = arg_10_1:getConfig("config_client").task_act

	arg_10_0.ptAct = getProxy(ActivityProxy):RawGetActivityById(var_10_0)
	arg_10_0.taskAct = getProxy(ActivityProxy):RawGetActivityById(var_10_1)

	assert(arg_10_0.ptAct and arg_10_0.taskAct, "PopularityVoteAwardMainTaskPanel:Show ptAct or taskAct is nil")

	arg_10_0.ptData = ActivityPtData.New(arg_10_0.ptAct)

	arg_10_0:UpdateTaskList()
	arg_10_0:UpdatePtList()
end

function var_0_0.Hide(arg_11_0)
	var_0_0.super.Hide(arg_11_0)
	pg.m02:removeMediator(PopularityVoteAwardMainTaskMediator.__cname)
end

function var_0_0.UpdatePtList(arg_12_0)
	local var_12_0 = arg_12_0.ptData.targets

	arg_12_0.uiPtList:make(function(arg_13_0, arg_13_1, arg_13_2)
		if arg_13_0 == UIItemList.EventUpdate then
			arg_12_0:UpdatePtItem(arg_13_2, arg_13_1 + 1)
		end
	end)
	arg_12_0.uiPtList:align(#var_12_0)

	local var_12_1 = arg_12_0.ptData.count
	local var_12_2 = var_12_0[#var_12_0]

	setText(arg_12_0.ptProgressText, "<color=#4172ff>" .. var_12_1 .. "</color><color=#6e6e70>/" .. var_12_2 .. "</color>")
	arg_12_0:UpdateGetAllBtn()
end

function var_0_0.UpdateGetAllBtn(arg_14_0)
	setGray(arg_14_0.getAllPtBtn, not arg_14_0.ptData:AnyAwardCanGet() and #arg_14_0:GetCanGetTaskList() == 0)
end

function var_0_0.GetCanGetTaskList(arg_15_0)
	local var_15_0 = {}
	local var_15_1 = getProxy(TaskProxy)

	for iter_15_0, iter_15_1 in ipairs(arg_15_0.taskAct:getConfig("config_data")) do
		local var_15_2 = var_15_1:getTaskById(iter_15_1)

		if var_15_2 and var_15_2:isFinish() and not var_15_2:isReceive() then
			var_15_0[#var_15_0 + 1] = iter_15_1
		end
	end

	return var_15_0
end

function var_0_0.UpdatePtItem(arg_16_0, arg_16_1, arg_16_2)
	local var_16_0 = arg_16_1:Find("item")
	local var_16_1 = arg_16_1:Find("got")
	local var_16_2 = arg_16_1:Find("lock")
	local var_16_3 = arg_16_1:Find("Text")
	local var_16_4 = arg_16_1:Find("sel")
	local var_16_5 = arg_16_0.ptData.targets[arg_16_2]
	local var_16_6 = Drop.Create(arg_16_0.ptData.dropList[arg_16_2])
	local var_16_7 = arg_16_0.ptData:GetDroptItemState(arg_16_2)
	local var_16_8 = var_16_7 == ActivityPtData.STATE_CAN_GET
	local var_16_9 = arg_16_0.ptItemPositions[arg_16_2] or arg_16_0.ptItemPositions[1]

	setAnchoredPosition(arg_16_1, var_16_8 and var_16_9 + var_0_1 or var_16_9)
	updateDrop(var_16_0, var_16_6)
	setText(var_16_3, var_16_5)
	setTextColor(var_16_3, var_16_8 and var_0_2 or var_0_3)
	setActive(var_16_1, var_16_7 == ActivityPtData.STATE_GOT)
	setActive(var_16_2, var_16_7 == ActivityPtData.STATE_LOCK)
	setActive(var_16_4, var_16_8)
	onButton(arg_16_0, var_16_0, function()
		if arg_16_0.ptData:GetDroptItemState(arg_16_2) == ActivityPtData.STATE_CAN_GET then
			arg_16_0:emit(ActivityMediator.EVENT_PT_OPERATION, {
				cmd = 1,
				activity_id = arg_16_0.ptData:GetId(),
				arg1 = var_16_5
			})
		else
			arg_16_0:emit(BaseUI.ON_DROP, var_16_6)
		end
	end, SFX_PANEL)
end

function var_0_0.UpdateTaskList(arg_18_0)
	local var_18_0 = {}
	local var_18_1 = getProxy(TaskProxy)

	for iter_18_0, iter_18_1 in ipairs(arg_18_0.taskAct:getConfig("config_data")) do
		local var_18_2 = var_18_1:getTaskById(iter_18_1) or var_18_1:getFinishTaskById(iter_18_1)

		if var_18_2 then
			var_18_0[#var_18_0 + 1] = var_18_2
		end
	end

	arg_18_0.uiTaskList:make(function(arg_19_0, arg_19_1, arg_19_2)
		if arg_19_0 == UIItemList.EventUpdate then
			local var_19_0 = var_18_0[arg_19_1 + 1]

			arg_18_0:UpdateTaskItem(arg_19_2, var_19_0)
		end
	end)
	arg_18_0.uiTaskList:align(#var_18_0)
	arg_18_0:UpdateGetAllBtn()
end

function var_0_0.UpdateTaskItem(arg_20_0, arg_20_1, arg_20_2)
	setText(arg_20_1:Find("Text"), arg_20_2:getConfig("desc"))

	local var_20_0 = arg_20_2:getConfig("award_display")[1]
	local var_20_1 = Drop.Create(var_20_0)

	updateDrop(arg_20_1:Find("item"), var_20_1)

	local var_20_2 = arg_20_2:isReceive()
	local var_20_3 = arg_20_2:isFinish()

	setActive(arg_20_1:Find("got"), var_20_2)
	setActive(arg_20_1:Find("got"), var_20_2)
	setActive(arg_20_1:Find("finish"), var_20_2)
	setActive(arg_20_1:Find("get"), var_20_3 and not var_20_2)
	setActive(arg_20_1:Find("go"), not var_20_3)
	setFillAmount(arg_20_1:Find("progress/Image"), arg_20_2:getProgress() / arg_20_2:getConfig("target_num"))
	setText(arg_20_1:Find("progress/Text"), arg_20_2:getProgress() .. "/" .. arg_20_2:getConfig("target_num"))
	onButton(arg_20_0, arg_20_1:Find("go"), function()
		arg_20_0:emit(ActivityMediator.ON_TASK_GO, arg_20_2)
	end, SFX_PANEL)
	onButton(arg_20_0, arg_20_1:Find("get"), function()
		arg_20_0:emit(ActivityMediator.ON_TASK_SUBMIT, arg_20_2)
	end, SFX_PANEL)
	onButton(arg_20_0, arg_20_1:Find("item"), function()
		arg_20_0:emit(BaseUI.ON_DROP, var_20_1)
	end, SFX_PANEL)
end

function var_0_0.OnDestroy(arg_24_0)
	if arg_24_0:isShowing() then
		arg_24_0:Hide()
	end
end

return var_0_0
