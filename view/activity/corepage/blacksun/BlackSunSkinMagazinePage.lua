local var_0_0 = class("BlackSunSkinMagazinePage", import("view.activity.CorePage.CoreActivityPage"))

var_0_0.SHOW_AFTER_PAGE = 1
var_0_0.SHOW_BEFORE_PAGE = 2
var_0_0.DURATION_PARAMETER = 2000
var_0_0.gotLenAfter = {
	755,
	158
}
var_0_0.gotLenBefore = {
	535,
	120
}

function var_0_0.OnInit(arg_1_0)
	arg_1_0.beforeItemList = arg_1_0._tf:Find("AD/items_before")
	arg_1_0.afterItemList = arg_1_0._tf:Find("AD/items_after")
	arg_1_0.countTf = arg_1_0._tf:Find("AD/task/count")
	arg_1_0.awardTf = arg_1_0._tf:Find("AD/task/IconTpl")
	arg_1_0.btnGroup = arg_1_0._tf:Find("AD/btn_group")
	arg_1_0.goAfter = arg_1_0.btnGroup:Find("go_after")
	arg_1_0.goBefore = arg_1_0.btnGroup:Find("go_before")
	arg_1_0.goBeforeMask = arg_1_0.goBefore:Find("mask")
	arg_1_0.notEnd = arg_1_0.btnGroup:Find("not_end")
	arg_1_0.notEndText = arg_1_0.notEnd:Find("Text")
	arg_1_0.ruleAfter = arg_1_0._tf:Find("AD/task/rule1")
	arg_1_0.ruleBefore = arg_1_0._tf:Find("AD/task/rule2")
	arg_1_0.pageIndexes = {}
	arg_1_0.LTList = {}
end

function var_0_0.OnDataSetting(arg_2_0)
	arg_2_0.taskProxy = getProxy(TaskProxy)

	arg_2_0:RefreshData()
end

function var_0_0.GetPageLink(arg_3_0)
	return {
		arg_3_0.activity:getConfig("config_client").sub_act_id
	}
end

function var_0_0.GetTodayTimesByAct(arg_4_0, arg_4_1)
	if arg_4_1 == nil or arg_4_1:isEnd() then
		return 0
	end

	local var_4_0 = pg.TimeMgr.GetInstance()
	local var_4_1 = var_4_0:GetServerTime()

	if var_4_1 < arg_4_1:getStartTime() then
		return 0
	end

	local var_4_2 = var_4_0:DiffDay(arg_4_1:getStartTime(), var_4_1) + 1

	return (math.min(var_4_2 * arg_4_1:getConfig("config_id"), #arg_4_1:getConfig("config_data")))
end

function var_0_0.GetUsedCount(arg_5_0, arg_5_1)
	if arg_5_1 == nil then
		return 0
	end

	local var_5_0 = 0

	for iter_5_0, iter_5_1 in ipairs(arg_5_1:getConfig("config_data")) do
		if arg_5_0.taskProxy:getFinishTaskById(iter_5_1) then
			var_5_0 = var_5_0 + 1
		end
	end

	return math.max(arg_5_1:getData1(), var_5_0)
end

function var_0_0.GetAllUsed(arg_6_0)
	return arg_6_0:GetUsedCount(arg_6_0.activity) + arg_6_0:GetUsedCount(arg_6_0.beforeActivity)
end

function var_0_0.GetIndex(arg_7_0, arg_7_1)
	local var_7_0 = arg_7_1:getConfig("config_data")
	local var_7_1 = #var_7_0

	for iter_7_0 = 1, #var_7_0 do
		if not arg_7_0.taskProxy:getFinishTaskById(var_7_0[iter_7_0]) then
			var_7_1 = iter_7_0

			break
		end
	end

	return var_7_1
end

function var_0_0.GetShowPage(arg_8_0)
	if arg_8_0.beforeActivity ~= nil then
		local var_8_0 = pg.TimeMgr.GetInstance()
		local var_8_1 = not arg_8_0.beforeActivity:isEnd() and var_8_0:GetServerTime() >= arg_8_0.beforeActivity:getStartTime()
		local var_8_2 = arg_8_0:GetUsedCount(arg_8_0.activity) >= #arg_8_0.activity:getConfig("config_data")

		if var_8_1 and var_8_2 then
			return var_0_0.SHOW_BEFORE_PAGE
		end
	end

	return var_0_0.SHOW_AFTER_PAGE
end

function var_0_0.RefreshData(arg_9_0)
	local var_9_0 = getProxy(ActivityProxy)
	local var_9_1 = arg_9_0.activity:getConfig("config_client").sub_act_id

	arg_9_0.activity = var_9_0:getActivityById(arg_9_0.activity.id) or arg_9_0.activity
	arg_9_0.beforeActivity = var_9_0:getActivityById(var_9_1)

	local var_9_2 = arg_9_0:GetShowPage()

	if arg_9_0._availablePage ~= var_9_2 then
		arg_9_0._availablePage = var_9_2
		arg_9_0._showPage = var_9_2
	end

	arg_9_0.afterRemainCnt = math.max(arg_9_0:GetTodayTimesByAct(arg_9_0.activity) - arg_9_0:GetUsedCount(arg_9_0.activity), 0)
	arg_9_0.beforeRemainCnt = math.max(arg_9_0:GetTodayTimesByAct(arg_9_0.beforeActivity) - arg_9_0:GetUsedCount(arg_9_0.beforeActivity), 0)

	if arg_9_0._showPage == var_0_0.SHOW_BEFORE_PAGE then
		arg_9_0.currentActivity = arg_9_0.beforeActivity
		arg_9_0.currentItemList = arg_9_0.beforeItemList
		arg_9_0.remainCnt = arg_9_0.beforeRemainCnt
	elseif arg_9_0._showPage == var_0_0.SHOW_AFTER_PAGE then
		arg_9_0.currentActivity = arg_9_0.activity
		arg_9_0.currentItemList = arg_9_0.afterItemList
		arg_9_0.remainCnt = arg_9_0.afterRemainCnt
	end

	arg_9_0._index = arg_9_0.pageIndexes[arg_9_0._showPage] or arg_9_0:GetIndex(arg_9_0.currentActivity)
	arg_9_0.pageIndexes[arg_9_0._showPage] = arg_9_0._index
end

function var_0_0.OnFirstFlush(arg_10_0)
	onButton(arg_10_0, arg_10_0.goAfter, function()
		arg_10_0:SwitchPage(var_0_0.SHOW_AFTER_PAGE)
	end, SFX_PANEL)
	onButton(arg_10_0, arg_10_0.goBefore, function()
		arg_10_0:SwitchPage(var_0_0.SHOW_BEFORE_PAGE)
	end, SFX_PANEL)
	setText(arg_10_0.notEndText, i18n("BlackSunSkinMagazinePage_tip"))
	setText(arg_10_0.goBeforeMask:Find("Text"), i18n("BlackSunSkinMagazinePage_tip_readAll"))
	setText(arg_10_0.awardTf:Find("get/tip/Text"), i18n("SkinMagazinePage2_tip"))
end

function var_0_0.OnUpdateFlush(arg_13_0)
	arg_13_0:OnDataSetting()
	arg_13_0:StopItemTweens()

	local var_13_0 = pg.TimeMgr.GetInstance()
	local var_13_1 = arg_13_0.beforeActivity ~= nil and not arg_13_0.beforeActivity:isEnd() and var_13_0:GetServerTime() >= arg_13_0.beforeActivity:getStartTime()

	setActive(arg_13_0.beforeItemList, arg_13_0._showPage == var_0_0.SHOW_BEFORE_PAGE)
	setActive(arg_13_0.afterItemList, arg_13_0._showPage == var_0_0.SHOW_AFTER_PAGE)
	setActive(arg_13_0.goAfter, arg_13_0._showPage == var_0_0.SHOW_BEFORE_PAGE)
	setActive(arg_13_0.goBefore, arg_13_0._showPage == var_0_0.SHOW_AFTER_PAGE and var_13_1)
	setActive(arg_13_0.goBeforeMask, arg_13_0._availablePage == var_0_0.SHOW_AFTER_PAGE)
	setActive(arg_13_0.notEnd, arg_13_0._showPage == var_0_0.SHOW_AFTER_PAGE and not var_13_1)
	setActive(arg_13_0.ruleBefore, arg_13_0._showPage == var_0_0.SHOW_BEFORE_PAGE)
	setActive(arg_13_0.ruleAfter, arg_13_0._showPage == var_0_0.SHOW_AFTER_PAGE)
	arg_13_0:UpdateItemList(arg_13_0.currentActivity, arg_13_0.currentItemList)
	arg_13_0:UpdateDrop(arg_13_0.currentActivity)

	if not arg_13_0.playingStory then
		local var_13_2 = {}

		arg_13_0:UpdateStories(arg_13_0.activity, var_13_2)

		if arg_13_0.beforeActivity ~= nil then
			arg_13_0:UpdateStories(arg_13_0.beforeActivity, var_13_2)
		end

		if #var_13_2 > 0 then
			arg_13_0.playingStory = true

			pg.NewStoryMgr.GetInstance():SeriesPlay(var_13_2, function()
				arg_13_0.playingStory = false
			end)
		end
	end
end

function var_0_0.SwitchPage(arg_15_0, arg_15_1)
	arg_15_0:RefreshData()

	if arg_15_1 == var_0_0.SHOW_BEFORE_PAGE and arg_15_0._availablePage ~= var_0_0.SHOW_BEFORE_PAGE then
		return
	end

	arg_15_0._showPage = arg_15_1

	arg_15_0:OnUpdateFlush()
end

function var_0_0.UpdateDrop(arg_16_0, arg_16_1)
	local var_16_0 = arg_16_1:getConfig("config_data")[arg_16_0._index]
	local var_16_1 = var_16_0 and arg_16_0.taskProxy:getTaskVO(var_16_0)

	setActive(arg_16_0.awardTf, var_16_1 ~= nil)
	setText(arg_16_0.countTf, arg_16_0.remainCnt)

	if not var_16_1 then
		return
	end

	local var_16_2 = Drop.Create(var_16_1:getConfig("award_display")[1])

	updateDrop(arg_16_0.awardTf, var_16_2)

	local var_16_3 = arg_16_0.taskProxy:getFinishTaskById(var_16_0) ~= nil

	setActive(arg_16_0.awardTf:Find("got"), var_16_3)
	setActive(arg_16_0.awardTf:Find("get"), arg_16_0.remainCnt > 0 and not var_16_3 and var_16_1:isFinish())
	onButton(arg_16_0, arg_16_0.awardTf:Find("get"), function()
		arg_16_0:RefreshData()

		local var_17_0 = arg_16_0.taskProxy:getTaskById(var_16_0)

		if arg_16_0.currentActivity.id ~= arg_16_1.id or arg_16_0.remainCnt <= 0 or not var_17_0 then
			arg_16_0:OnUpdateFlush()

			return
		end

		arg_16_0:emit(ActivityMediator.ON_TASK_SUBMIT, var_17_0, function(arg_18_0)
			if arg_18_0 then
				local var_18_0 = getProxy(ActivityProxy)
				local var_18_1 = var_18_0:getActivityById(arg_16_1.id)
				local var_18_2 = arg_16_0:GetUsedCount(var_18_1)

				if var_18_1.data1 ~= var_18_2 then
					var_18_1.data1 = var_18_2

					var_18_0:updateActivity(var_18_1)
				end

				arg_16_0:RefreshData()
			end
		end)
	end, SFX_CONFIRM)
	onButton(arg_16_0, arg_16_0.awardTf, function()
		arg_16_0:emit(BaseUI.ON_DROP, var_16_2)
	end)
end

function var_0_0.UpdateItemList(arg_20_0, arg_20_1, arg_20_2, arg_20_3)
	local var_20_0 = arg_20_1:getConfig("config_data")
	local var_20_1 = arg_20_2 == arg_20_0.afterItemList and var_0_0.gotLenAfter or var_0_0.gotLenBefore

	for iter_20_0 = 1, arg_20_2.childCount do
		local var_20_2 = arg_20_2:GetChild(iter_20_0 - 1)
		local var_20_3 = var_20_0[iter_20_0]

		setActive(var_20_2, true)

		local var_20_4 = var_20_2:Find("expand")
		local var_20_5 = var_20_2:Find("close")
		local var_20_6 = var_20_2:GetComponent(typeof(LayoutElement))
		local var_20_7 = iter_20_0 == arg_20_0._index
		local var_20_8 = var_20_6.preferredWidth
		local var_20_9 = var_20_7 and var_20_4.rect.width or var_20_5.rect.width
		local var_20_10 = var_20_7 and 0 or 1

		var_20_4:GetComponent(typeof(Image)).raycastTarget = var_20_7
		var_20_5:GetComponent(typeof(Image)).raycastTarget = not var_20_7

		if not var_20_4.gameObject.activeSelf then
			setImageAlpha(var_20_4, 0)
		end

		if not var_20_5.gameObject.activeSelf then
			setImageAlpha(var_20_5, 0)
		end

		setActive(var_20_4, true)
		setActive(var_20_5, true)

		if arg_20_3 and var_20_8 ~= var_20_9 then
			local var_20_11 = math.abs(var_20_9 - var_20_8) / var_0_0.DURATION_PARAMETER

			table.insert(arg_20_0.LTList, LeanTween.value(go(var_20_2), var_20_8, var_20_9, var_20_11):setEase(LeanTweenType.easeOutSine):setOnUpdate(System.Action_float(function(arg_21_0)
				var_20_6.preferredWidth = arg_21_0
			end)).uniqueId)
			setImageAlpha(var_20_5, var_20_10)
			table.insert(arg_20_0.LTList, LeanTween.alpha(var_20_4, 1 - var_20_10, var_20_11):setEase(LeanTweenType.easeOutSine).uniqueId)
		else
			var_20_6.preferredWidth = var_20_9

			setImageAlpha(var_20_5, var_20_10)
			setImageAlpha(var_20_4, 1 - var_20_10)
		end

		local var_20_12 = var_20_2:Find("got")

		setSizeDelta(var_20_12, {
			x = var_20_7 and var_20_1[1] or var_20_1[2]
		})
		setActive(var_20_12, arg_20_0.taskProxy:getFinishTaskById(var_20_3) ~= nil)
		onButton(arg_20_0, var_20_2, function()
			arg_20_0:SelectItem(iter_20_0)
		end, SFX_PANEL)
	end
end

function var_0_0.SelectItem(arg_23_0, arg_23_1)
	if arg_23_0._index == arg_23_1 then
		return
	end

	arg_23_0:StopItemTweens()

	arg_23_0._index = arg_23_1
	arg_23_0.pageIndexes[arg_23_0._showPage] = arg_23_1

	arg_23_0:UpdateItemList(arg_23_0.currentActivity, arg_23_0.currentItemList, true)
	arg_23_0:UpdateDrop(arg_23_0.currentActivity)
end

function var_0_0.UpdateStories(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = arg_24_1:getConfig("config_client")
	local var_24_1 = pg.NewStoryMgr.GetInstance()

	local function var_24_2(arg_25_0)
		if type(arg_25_0) == "string" then
			arg_25_0 = {
				arg_25_0
			}
		end

		for iter_25_0, iter_25_1 in ipairs(arg_25_0 or {}) do
			if not var_24_1:IsPlayed(iter_25_1) and not table.contains(arg_24_2, iter_25_1) then
				table.insert(arg_24_2, iter_25_1)
			end
		end
	end

	local var_24_3 = arg_24_1:getConfig("config_data")
	local var_24_4 = #var_24_3 > 0 and arg_24_0:GetUsedCount(arg_24_1) >= #var_24_3

	if arg_24_1.id == arg_24_0.currentActivity.id or var_24_4 then
		var_24_2(var_24_0.first_story)
	end

	for iter_24_0, iter_24_1 in ipairs(var_24_3) do
		if arg_24_0.taskProxy:getFinishTaskById(iter_24_1) and var_24_0.story then
			var_24_2(var_24_0.story[iter_24_0])
		end
	end

	if var_24_4 then
		var_24_2(var_24_0.end_story)
	end
end

function var_0_0.StopItemTweens(arg_26_0)
	for iter_26_0, iter_26_1 in ipairs(arg_26_0.LTList) do
		LeanTween.cancel(iter_26_1)
	end

	arg_26_0.LTList = {}
end

function var_0_0.OnShowFlush(arg_27_0)
	if arg_27_0.activity then
		arg_27_0:OnUpdateFlush()
	end
end

function var_0_0.OnHideFlush(arg_28_0)
	arg_28_0:StopItemTweens()
end

function var_0_0.OnDestroy(arg_29_0)
	arg_29_0:StopItemTweens()
end

return var_0_0
