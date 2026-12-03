local var_0_0 = class("RefluxScene", import("..base.BaseUI"))

var_0_0.Sign = 1
var_0_0.Task = 2
var_0_0.PT = 3
var_0_0.Shop = 4
var_0_0.Summary = 5
var_0_0.Guide = 6

function var_0_0.getUIName(arg_1_0)
	return "RefluxUI"
end

function var_0_0.init(arg_2_0)
	arg_2_0:findUI()
	arg_2_0:initData()
	arg_2_0:addListener()
end

function var_0_0.didEnter(arg_3_0)
	arg_3_0:updateRedPotList()

	if not getProxy(RefluxProxy):isInRefluxTime() then
		arg_3_0:closeView()

		return
	end

	if not arg_3_0:tryOpenLetterView() then
		arg_3_0:tryAutoOpenLastView()
	end

	arg_3_0:updateDay()
	arg_3_0:OverlayPanel(arg_3_0._tf)
end

function var_0_0.willExit(arg_4_0)
	for iter_4_0, iter_4_1 in ipairs(arg_4_0.viewList) do
		if iter_4_1 and iter_4_1:GetLoaded() then
			iter_4_1:Destroy()
		end
	end

	if arg_4_0.letterView then
		arg_4_0.letterView:Destroy()

		arg_4_0.letterView = nil

		return
	end

	arg_4_0:UnOverlayPanel(arg_4_0._tf, arg_4_0._parentTf)
end

function var_0_0.onBackPressed(arg_5_0)
	if arg_5_0.letterView and arg_5_0.letterView:isShowing() then
		arg_5_0.letterView:Hide()

		return
	end

	arg_5_0:closeView()
end

function var_0_0.findUI(arg_6_0)
	arg_6_0.letterContainer = arg_6_0._tf:Find("PanelLetter")
	arg_6_0.panelContainer = arg_6_0._tf:Find("PanelContainer")
	arg_6_0.timeTF = arg_6_0._tf:Find("left/time")
	arg_6_0.remindTF = arg_6_0._tf:Find("left/remind")

	setText(arg_6_0.remindTF:Find("Text"), i18n("manuals_dont_remind_today"))

	arg_6_0.remindToggle = arg_6_0.remindTF:Find("toggle")

	local var_6_0 = arg_6_0._tf:Find("left/left_bar")

	arg_6_0.letterBtn = var_6_0:Find("letter")
	arg_6_0.signToggle = var_6_0:Find("view/tabs/sign")
	arg_6_0.taskToggle = var_6_0:Find("view/tabs/task")
	arg_6_0.ptToggle = var_6_0:Find("view/tabs/pt")
	arg_6_0.shopToggle = var_6_0:Find("view/tabs/shop")
	arg_6_0.summaryToggle = var_6_0:Find("view/tabs/summary")
	arg_6_0.guideToggle = var_6_0:Find("view/tabs/guide")
	arg_6_0.toggleList = {
		[var_0_0.Sign] = arg_6_0.signToggle,
		[var_0_0.Task] = arg_6_0.taskToggle,
		[var_0_0.PT] = arg_6_0.ptToggle,
		[var_0_0.Shop] = arg_6_0.shopToggle,
		[var_0_0.Summary] = arg_6_0.summaryToggle,
		[var_0_0.Guide] = arg_6_0.guideToggle
	}
	arg_6_0.redPotList = {
		[var_0_0.Sign] = arg_6_0.signToggle:Find("Red"),
		[var_0_0.Task] = arg_6_0.taskToggle:Find("Red"),
		[var_0_0.PT] = arg_6_0.ptToggle:Find("Red"),
		[var_0_0.Shop] = arg_6_0.shopToggle:Find("Red"),
		[var_0_0.Summary] = arg_6_0.summaryToggle:Find("Red"),
		[var_0_0.Guide] = arg_6_0.guideToggle:Find("Red")
	}
	arg_6_0.backBtn = var_6_0:Find("back")
	arg_6_0.dayText = arg_6_0._tf:Find("left/time/text")

	local var_6_1 = arg_6_0._tf:Find("left/time/icon")

	setText(var_6_1, i18n("reflux_word_1"))

	local var_6_2 = arg_6_0._tf:Find("left/time/icon1")

	setText(var_6_2, i18n("word_date"))
end

function var_0_0.initData(arg_7_0)
	arg_7_0.curViewIndex = 0
	arg_7_0.summaryView = RefluxSummaryView.New(arg_7_0.panelContainer, arg_7_0.event, arg_7_0.contextData)
	arg_7_0.guideView = RefluxGuideView.New(arg_7_0.panelContainer, arg_7_0.event, arg_7_0.contextData)
	arg_7_0.letterView = RefluxAnimationPlayer.New(pg.UIMgr.GetInstance().OverlayUITop)
	arg_7_0.signView = RefluxSignView.New(arg_7_0.panelContainer, arg_7_0.event, arg_7_0.contextData)
	arg_7_0.taskView = RefluxTaskView.New(arg_7_0.panelContainer, arg_7_0.event, arg_7_0.contextData)
	arg_7_0.ptView = RefluxPTView.New(arg_7_0.panelContainer, arg_7_0.event, arg_7_0.contextData)
	arg_7_0.shopView = RefluxShopView.New(arg_7_0.panelContainer, arg_7_0.event, arg_7_0.contextData)
	arg_7_0.viewList = {
		[var_0_0.Sign] = arg_7_0.signView,
		[var_0_0.Task] = arg_7_0.taskView,
		[var_0_0.PT] = arg_7_0.ptView,
		[var_0_0.Shop] = arg_7_0.shopView,
		[var_0_0.Summary] = arg_7_0.summaryView,
		[var_0_0.Guide] = arg_7_0.guideView
	}
end

function var_0_0.addListener(arg_8_0)
	onToggle(arg_8_0, arg_8_0.remindToggle, function(arg_9_0)
		getProxy(RefluxProxy):SetStopRemind(arg_9_0)
	end)
	triggerToggle(arg_8_0.remindToggle, getProxy(RefluxProxy):GetStopRemind())
	onButton(arg_8_0, arg_8_0.backBtn, function()
		arg_8_0:onBackPressed()
	end, SFX_CANCEL)
	onButton(arg_8_0, arg_8_0.letterBtn, function()
		arg_8_0:switchLetter()
	end, SFX_PANEL)
	onToggle(arg_8_0, arg_8_0.signToggle, function(arg_12_0)
		if arg_12_0 == true then
			arg_8_0:switchPage(var_0_0.Sign)
		end
	end, SFX_PANEL)
	onToggle(arg_8_0, arg_8_0.taskToggle, function(arg_13_0)
		if arg_13_0 == true then
			arg_8_0:switchPage(var_0_0.Task)
		end
	end, SFX_PANEL)
	onToggle(arg_8_0, arg_8_0.ptToggle, function(arg_14_0)
		if arg_14_0 == true then
			arg_8_0:switchPage(var_0_0.PT)
		end
	end, SFX_PANEL)
	onToggle(arg_8_0, arg_8_0.shopToggle, function(arg_15_0)
		if arg_15_0 == true then
			arg_8_0:switchPage(var_0_0.Shop)
			arg_8_0:updateRedPotList()
		end
	end, SFX_PANEL)
	onToggle(arg_8_0, arg_8_0.summaryToggle, function(arg_16_0)
		if arg_16_0 == true then
			arg_8_0:switchPage(var_0_0.Summary)
		end
	end, SFX_PANEL)
	onToggle(arg_8_0, arg_8_0.guideToggle, function(arg_17_0)
		if arg_17_0 == true then
			arg_8_0:switchPage(var_0_0.Guide)
		end
	end, SFX_PANEL)
end

function var_0_0.tryOpenLetterView(arg_18_0)
	return false
end

function var_0_0.TriggerToggle(arg_19_0, arg_19_1)
	triggerToggle(arg_19_0.toggleList[arg_19_1], true)
end

function var_0_0.IsManualsView(arg_20_0, arg_20_1)
	return arg_20_1 == var_0_0.Summary or arg_20_1 == var_0_0.Guide
end

function var_0_0.switchPage(arg_21_0, arg_21_1)
	local var_21_0 = arg_21_0:IsManualsView(arg_21_1)

	setActive(arg_21_0.timeTF, not var_21_0)
	setActive(arg_21_0.remindTF, var_21_0)

	if arg_21_0.curViewIndex ~= arg_21_1 then
		local var_21_1 = arg_21_0.viewList[arg_21_1]

		var_21_1:Load()
		var_21_1:ActionInvoke("Show")
		var_21_1:ActionInvoke("updateOutline")

		if arg_21_0.curViewIndex > 0 then
			arg_21_0.viewList[arg_21_0.curViewIndex]:Hide()
		end

		arg_21_0.curViewIndex = arg_21_1
		arg_21_0.contextData.lastViewIndex = arg_21_1
	end
end

function var_0_0.tryAutoOpenLastView(arg_22_0)
	if arg_22_0.contextData.lastViewIndex then
		triggerToggle(arg_22_0.toggleList[arg_22_0.contextData.lastViewIndex], true)
	elseif getProxy(RefluxProxy):isCanSign() then
		triggerToggle(arg_22_0.toggleList[var_0_0.Sign], true)
	else
		triggerToggle(arg_22_0.toggleList[var_0_0.Summary], true)
	end
end

function var_0_0.switchLetter(arg_23_0)
	local var_23_0 = getProxy(RefluxProxy):GetRefluxBgs()

	arg_23_0.letterView:ExecuteAction("Play4Review", var_23_0, function()
		arg_23_0.letterView:Hide()
	end)
end

function var_0_0.updateRedPotList(arg_25_0)
	local var_25_0 = RefluxTaskView.isAnyTaskCanGetAward()
	local var_25_1 = RefluxPTView.isAnyPTCanGetAward()
	local var_25_2 = RefluxShopView.isShowRedPot()

	setActive(arg_25_0.redPotList[var_0_0.Sign], false)
	setActive(arg_25_0.redPotList[var_0_0.Task], var_25_0)
	setActive(arg_25_0.redPotList[var_0_0.PT], var_25_1)
	setActive(arg_25_0.redPotList[var_0_0.Shop], var_25_2)
end

function var_0_0.updateDay(arg_26_0)
	local var_26_0 = getProxy(RefluxProxy)
	local var_26_1 = pg.TimeMgr.GetInstance()
	local var_26_2 = #pg.return_sign_template.all
	local var_26_3 = math.clamp(var_26_1:DiffDay(var_26_0.returnTimestamp, var_26_1:GetServerTime()), 0, var_26_2 - 1)

	setText(arg_26_0.dayText, var_26_2 - var_26_3)
end

return var_0_0
