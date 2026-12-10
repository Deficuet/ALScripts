local var_0_0 = class("PlayerSecondSummaryInfoScene", import("...base.BaseUI"))

function var_0_0.getUIName(arg_1_0)
	return "PlayerSecondSummaryUI"
end

function var_0_0.loaderInfo(arg_2_0)
	return "summary", AutoLoader
end

function var_0_0.setActivity(arg_3_0, arg_3_1)
	arg_3_0.activityVO = arg_3_1
end

function var_0_0.setPlayer(arg_4_0, arg_4_1)
	arg_4_0.palyerVO = arg_4_1
end

function var_0_0.setSummaryInfo(arg_5_0, arg_5_1)
	arg_5_0.summaryInfoVO = arg_5_1
end

function var_0_0.init(arg_6_0)
	arg_6_0.backBtn = arg_6_0._tf:Find("bg/back_btn")
	arg_6_0.pageContainer = arg_6_0._tf:Find("bg/main/pages")
	arg_6_0.pageFootContainer = arg_6_0._tf:Find("bg/main/foots")

	GetOrAddComponent(arg_6_0.pageFootContainer, typeof(CanvasGroup))
	setCanvasGroupAlpha(arg_6_0.pageFootContainer, 0)
end

function var_0_0.didEnter(arg_7_0)
	if arg_7_0.summaryInfoVO then
		arg_7_0:initSummaryInfo()
	else
		arg_7_0:emit(PlayerSummaryInfoMediator.GET_PLAYER_SUMMARY_INFO)
	end

	onButton(arg_7_0, arg_7_0.backBtn, function()
		if arg_7_0:inAnim() then
			return
		end

		arg_7_0:closeView()
	end, SFX_CANCEL)
end

function var_0_0.inAnim(arg_9_0)
	return arg_9_0.inAniming or arg_9_0.currPage and arg_9_0.pages[arg_9_0.currPage]:inAnim()
end

function var_0_0.initSummaryInfo(arg_10_0)
	arg_10_0.loadingPage = SecondSummaryPage1.New(arg_10_0.pageContainer:Find("page1"))

	arg_10_0.loadingPage:Init(arg_10_0.summaryInfoVO)

	arg_10_0.pages = {}

	local function var_10_0(arg_11_0, arg_11_1, arg_11_2)
		setActive(arg_11_0, false)

		local var_11_0 = arg_11_1.New(arg_11_0)

		table.insert(arg_10_0.pages, var_11_0)
		var_11_0:Init(arg_11_2)
	end

	var_10_0(arg_10_0.pageContainer:Find("page2"), SecondSummaryPage2, arg_10_0.summaryInfoVO)
	var_10_0(arg_10_0.pageContainer:Find("page3"), SecondSummaryPage3, arg_10_0.summaryInfoVO)
	var_10_0(arg_10_0.pageContainer:Find("page6"), SecondSummaryPage6, arg_10_0.summaryInfoVO)

	local var_10_1 = arg_10_0.pageContainer:Find("page4")

	setActive(var_10_1, false)

	local var_10_2 = 0

	if #arg_10_0.summaryInfoVO.medalList > 0 then
		var_10_2 = math.floor((#arg_10_0.summaryInfoVO.medalList - 1) / SecondSummaryPage4.PerPageCount) + 1
	end

	for iter_10_0 = 1, var_10_2 do
		var_10_0(cloneTplTo(var_10_1, arg_10_0.pageContainer, "page4_1_" .. iter_10_0), SecondSummaryPage4, setmetatable({
			pageType = SecondSummaryPage4.PageTypeFurniture,
			samePage = iter_10_0,
			activityVO = arg_10_0.activityVO
		}, {
			__index = arg_10_0.summaryInfoVO
		}))
	end

	local var_10_3 = 0

	if #arg_10_0.summaryInfoVO.iconFrameList > 0 then
		var_10_3 = math.floor((#arg_10_0.summaryInfoVO.iconFrameList - 1) / SecondSummaryPage4.PerPageCount) + 1
	end

	for iter_10_1 = 1, var_10_3 do
		var_10_0(cloneTplTo(var_10_1, arg_10_0.pageContainer, "page4_2_" .. iter_10_1), SecondSummaryPage4, setmetatable({
			pageType = SecondSummaryPage4.PageTypeIconFrame,
			samePage = iter_10_1,
			activityVO = arg_10_0.activityVO
		}, {
			__index = arg_10_0.summaryInfoVO
		}))
	end

	var_10_0(arg_10_0.pageContainer:Find("page5"), SecondSummaryPage5, arg_10_0.summaryInfoVO)
	onButton(arg_10_0, arg_10_0.pageContainer:Find("page5/share"), function()
		pg.ShareMgr.GetInstance():Share(pg.ShareMgr.TypeSecondSummary)
	end, SFX_CONFIRM)
	seriesAsync({
		function(arg_13_0)
			arg_10_0.inAniming = true

			arg_10_0.loadingPage:Show(arg_13_0)
		end,
		function(arg_14_0)
			arg_10_0.inAniming = false

			arg_10_0.loadingPage:Hide()
			arg_14_0()
		end
	}, function()
		arg_10_0:registerDrag()
		arg_10_0:registerFootEvent(1)
	end)
end

function var_0_0.registerFootEvent(arg_16_0, arg_16_1)
	local var_16_0 = UIItemList.New(arg_16_0.pageFootContainer, arg_16_0.pageFootContainer:Find("dot"))

	var_16_0:make(function(arg_17_0, arg_17_1, arg_17_2)
		local var_17_0 = arg_17_1 + 1

		if arg_17_0 == UIItemList.EventUpdate then
			onToggle(arg_16_0, arg_17_2, function(arg_18_0)
				if arg_18_0 then
					arg_16_0.pages[var_17_0]:Show()

					arg_16_0.currPage = var_17_0
				else
					arg_16_0.pages[var_17_0]:Hide()
				end
			end)
		end
	end)
	var_16_0:align(#arg_16_0.pages)
	setCanvasGroupAlpha(arg_16_0.pageFootContainer, 1)
	triggerToggle(arg_16_0.pageFootContainer:GetChild(arg_16_1 - 1), true)
end

function var_0_0.registerDrag(arg_19_0)
	arg_19_0:addVerticalDrag(arg_19_0._tf:Find("bg"), function()
		arg_19_0:updatePageFoot(arg_19_0.currPage - 1)
	end, function()
		arg_19_0:updatePageFoot(arg_19_0.currPage + 1)
	end)
end

function var_0_0.updatePageFoot(arg_22_0, arg_22_1)
	if arg_22_0:inAnim() or not arg_22_0.pages[arg_22_1] then
		return
	end

	triggerToggle(arg_22_0.pageFootContainer:GetChild(arg_22_1 - 1), true)
end

function var_0_0.addVerticalDrag(arg_23_0, arg_23_1, arg_23_2, arg_23_3)
	local var_23_0 = GetOrAddComponent(arg_23_1, "EventTriggerListener")
	local var_23_1
	local var_23_2 = 0
	local var_23_3 = 50

	var_23_0:AddBeginDragFunc(function(arg_24_0, arg_24_1)
		var_23_2 = 0
		var_23_1 = arg_24_1.position
	end)
	var_23_0:AddDragFunc(function(arg_25_0, arg_25_1)
		var_23_2 = arg_25_1.position.x - var_23_1.x
	end)
	var_23_0:AddDragEndFunc(function(arg_26_0, arg_26_1)
		if var_23_2 < -var_23_3 then
			if arg_23_3 then
				arg_23_3()
			end
		elseif var_23_2 > var_23_3 and arg_23_2 then
			arg_23_2()
		end
	end)
end

function var_0_0.willExit(arg_27_0)
	for iter_27_0, iter_27_1 in pairs(arg_27_0.pages) do
		iter_27_1:Dispose()
	end

	arg_27_0.pages = nil
	arg_27_0.currPage = nil
end

return var_0_0
