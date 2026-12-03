local var_0_0 = class("PopularityVoteAwardMainPage", import("view.activity.CorePage.CoreActivityPage"))
local var_0_1 = 164
local var_0_2 = 1073
local var_0_3 = 2000
local var_0_4 = Vector3(0.52, 0.52, 1)
local var_0_5 = Vector3(0.42, 0.42, 1)
local var_0_6 = Vector2(85, 80)
local var_0_7 = Vector2(88, 74)
local var_0_8 = 0.1

function var_0_0.OnInit(arg_1_0)
	arg_1_0.items = arg_1_0._tf:Find("main/display")
	arg_1_0.ptAwardTr = arg_1_0._tf:Find("main/task/item")
	arg_1_0.ptAwardGotTr = cloneTplTo(arg_1_0.items:GetChild(0):Find("item/got"), arg_1_0.ptAwardTr, "got")
	arg_1_0.taskOrPtTip = arg_1_0._tf:Find("main/task/tip")
	arg_1_0.taskPanel = PopularityVoteAwardMainTaskPanel.New(arg_1_0._tf.parent.parent, arg_1_0.event)

	onButton(arg_1_0, arg_1_0._tf:Find("main/task"), function()
		arg_1_0.taskPanel:ExecuteAction("Show", arg_1_0.activity)
	end, SFX_CANCEL)
end

function var_0_0.OnDataSetting(arg_3_0)
	arg_3_0.taskProxy = getProxy(TaskProxy)
	arg_3_0.taskList = arg_3_0.activity:getConfig("config_data")
	arg_3_0.totalCnt = #arg_3_0.taskList
end

function var_0_0.GetPageLink(arg_4_0)
	return {
		arg_4_0.activity:getConfig("config_client").pt_act
	}
end

function var_0_0.OnFirstFlush(arg_5_0)
	arg_5_0.index = arg_5_0.totalCnt
	arg_5_0.itemPivotOffsets = {}

	for iter_5_0 = 1, arg_5_0.totalCnt do
		local var_5_0 = arg_5_0.taskProxy:getTaskVO(arg_5_0.taskList[iter_5_0]) or arg_5_0.taskProxy:getFinishTaskById(arg_5_0.taskList[iter_5_0])

		if var_5_0 and not var_5_0:isReceive() then
			arg_5_0.index = iter_5_0

			break
		end
	end

	for iter_5_1 = 1, arg_5_0.items.childCount do
		local var_5_1 = arg_5_0.items:GetChild(iter_5_1 - 1)

		onButton(arg_5_0, var_5_1, function()
			arg_5_0:SelectPage(iter_5_1)
		end, SFX_PANEL)
		arg_5_0:UpdateTaskAwardState(var_5_1, iter_5_1)

		local var_5_2 = var_5_1:Find("item")
		local var_5_3 = var_5_2.pivot
		local var_5_4 = var_5_2.rect
		local var_5_5 = var_5_2.localScale
		local var_5_6 = Vector2((0.5 - var_5_3.x) * var_5_4.width * var_5_5.x, (0.5 - var_5_3.y) * var_5_4.height * var_5_5.y)

		var_5_2.pivot = Vector2(0.5, 0.5)
		arg_5_0.itemPivotOffsets[iter_5_1] = var_5_6

		arg_5_0:UpdateItemDisplay(iter_5_1, false)
		onButton(arg_5_0, var_5_2, function()
			local var_7_0 = arg_5_0.taskList[arg_5_0.index]
			local var_7_1 = arg_5_0.taskProxy:getTaskVO(var_7_0)

			if var_7_1:isReceive() or not var_7_1:isFinish() then
				return
			end

			arg_5_0:emit(ActivityMediator.ON_TASK_SUBMIT, var_7_1)
		end, SFX_CONFIRM)
	end

	setText(arg_5_0._tf:Find("main/Text"), i18n("PopularityVoteAwardMainPage_desc"))
end

function var_0_0.SelectPage(arg_8_0, arg_8_1)
	if arg_8_0.index == arg_8_1 then
		return
	end

	arg_8_0.index = arg_8_1

	arg_8_0:ClearTweens()

	arg_8_0.LTList = {}

	for iter_8_0 = 1, arg_8_0.items.childCount do
		arg_8_0:UpdateItemDisplay(iter_8_0, true)
	end

	arg_8_0:UpdateTaskAwardState(arg_8_0.items:GetChild(arg_8_1 - 1), arg_8_1)
end

function var_0_0.OnUpdateFlush(arg_9_0)
	local var_9_0 = arg_9_0.activity:getConfig("config_client").pt_act
	local var_9_1 = getProxy(ActivityProxy):RawGetActivityById(var_9_0)
	local var_9_2 = ActivityPtData.New(var_9_1)

	arg_9_0:UpdatePtAward(var_9_2)
	arg_9_0:UpdateTaskOrPtTip()

	if arg_9_0.taskPanel:isShowing() then
		arg_9_0.taskPanel.ptAct = var_9_1
		arg_9_0.taskPanel.ptData = var_9_2

		arg_9_0.taskPanel:UpdatePtList()
	end

	for iter_9_0 = 1, arg_9_0.items.childCount do
		arg_9_0:UpdateTaskAwardState(arg_9_0.items:GetChild(iter_9_0 - 1), iter_9_0)
	end
end

function var_0_0.UpdatePtAward(arg_10_0, arg_10_1)
	local var_10_0

	for iter_10_0 in ipairs(arg_10_1.targets) do
		if not arg_10_1:IsGotLevelAward(iter_10_0) then
			var_10_0 = iter_10_0

			break
		end
	end

	local var_10_1 = arg_10_1.dropList[var_10_0 or #arg_10_1.targets]

	if var_10_1 then
		updateDrop(arg_10_0.ptAwardTr, Drop.Create(var_10_1))
	end

	setActive(arg_10_0.ptAwardGotTr, var_10_0 == nil)
end

function var_0_0.UpdateTaskOrPtTip(arg_11_0)
	local var_11_0 = arg_11_0.activity:getConfig("config_client")
	local var_11_1 = getProxy(ActivityProxy)
	local var_11_2 = var_11_1:RawGetActivityById(var_11_0.pt_act)
	local var_11_3 = var_11_1:RawGetActivityById(var_11_0.task_act)
	local var_11_4 = var_11_2 and var_11_2:readyToAchieve() or var_11_3 and var_11_3:readyToAchieve() or false

	SetActive(arg_11_0.taskOrPtTip, var_11_4)
end

function var_0_0.UpdateItemDisplay(arg_12_0, arg_12_1, arg_12_2)
	local var_12_0 = arg_12_0.items:GetChild(arg_12_1 - 1)
	local var_12_1 = var_12_0:GetComponent(typeof(LayoutElement))
	local var_12_2 = arg_12_1 == arg_12_0.index
	local var_12_3 = var_12_1.preferredWidth
	local var_12_4 = var_12_2 and var_0_2 or var_0_1

	if arg_12_2 and var_12_3 == var_12_4 then
		return
	end

	local var_12_5 = var_12_0:Find("item")
	local var_12_6 = var_12_0:Find("Image")
	local var_12_7 = var_12_0:Find("main")
	local var_12_8 = var_12_2 and 0 or 1
	local var_12_9 = var_12_2 and 1 or 0
	local var_12_10 = var_12_2 and var_0_4 or var_0_5
	local var_12_11 = var_12_2 and var_0_6 or var_0_7
	local var_12_12 = arg_12_0.itemPivotOffsets[arg_12_1]
	local var_12_13 = {
		x = var_12_11.x + var_12_12.x,
		y = var_12_11.y + var_12_12.y
	}

	if not arg_12_2 then
		var_12_1.preferredWidth = var_12_4

		setImageAlpha(var_12_6, var_12_8)
		setImageAlpha(var_12_7, var_12_9)

		var_12_5.localScale = var_12_10

		setAnchoredPosition(var_12_5, var_12_13)

		return
	end

	local var_12_14 = math.abs(var_12_4 - var_12_3) / var_0_3
	local var_12_15 = var_12_5.anchoredPosition

	table.insert(arg_12_0.LTList, LeanTween.scale(go(var_12_5), var_12_10, math.min(var_12_14, var_0_8)):setEase(LeanTweenType.easeOutSine).uniqueId)
	table.insert(arg_12_0.LTList, LeanTween.value(go(var_12_0), var_12_3, var_12_4, var_12_14):setEase(LeanTweenType.easeOutSine):setOnUpdate(System.Action_float(function(arg_13_0)
		var_12_1.preferredWidth = arg_13_0

		local var_13_0 = (arg_13_0 - var_12_3) / (var_12_4 - var_12_3)

		setAnchoredPosition(var_12_5, {
			x = var_12_15.x + (var_12_13.x - var_12_15.x) * var_13_0,
			y = var_12_15.y + (var_12_13.y - var_12_15.y) * var_13_0
		})
	end)).uniqueId)
	table.insert(arg_12_0.LTList, LeanTween.alpha(var_12_6, var_12_8, var_12_14):setEase(LeanTweenType.easeOutSine).uniqueId)
	table.insert(arg_12_0.LTList, LeanTween.alpha(var_12_7, var_12_9, var_12_14).uniqueId)
end

function var_0_0.UpdateTaskAwardState(arg_14_0, arg_14_1, arg_14_2)
	local var_14_0 = arg_14_1:Find("item")
	local var_14_1 = arg_14_0.taskProxy:getTaskVO(arg_14_0.taskList[arg_14_2])
	local var_14_2 = {}

	var_14_2.type, var_14_2.id, var_14_2.count = unpack(var_14_1:getConfig("award_display")[1])

	updateDrop(var_14_0, var_14_2)

	local var_14_3 = var_14_1:isReceive()

	setActive(var_14_0:Find("got"), var_14_3)
	setActive(var_14_0:Find("red"), not var_14_3)
end

function var_0_0.ClearTweens(arg_15_0)
	for iter_15_0, iter_15_1 in ipairs(arg_15_0.LTList or {}) do
		LeanTween.cancel(iter_15_1)
	end
end

function var_0_0.IsShowingPopWindow(arg_16_0)
	return arg_16_0.taskPanel:isShowing()
end

function var_0_0.ClosePopWindow(arg_17_0)
	arg_17_0.taskPanel:Hide()
end

function var_0_0.OnDestroy(arg_18_0)
	if arg_18_0.taskPanel then
		if arg_18_0.taskPanel:isShowing() then
			arg_18_0.taskPanel:Hide()
		end

		arg_18_0.taskPanel:Destroy()
	end

	arg_18_0.taskPanel = nil

	arg_18_0:ClearTweens()
end

return var_0_0
