local var_0_0 = class("BlackSunCoreActivityUI", import("view.activity.CorePage.CoreActivityMainScene"))

function var_0_0.getUIName(arg_1_0)
	return "BlackSunCoreActivityUI"
end

var_0_0.optionsPath = {
	"adapt/TopPage/top/btn_home"
}

function var_0_0.init(arg_2_0, ...)
	arg_2_0.topPage = arg_2_0._tf:Find("adapt/TopPage")
	arg_2_0.btnBack = arg_2_0.topPage:Find("top/btn_back")
	arg_2_0.btnSkin = arg_2_0._tf:Find("adapt/btn_skin")
	arg_2_0.btnDown = arg_2_0._tf:Find("adapt/btnDown")
	arg_2_0.btnUp = arg_2_0._tf:Find("adapt/btnUp")
	arg_2_0.windowList = {}
	arg_2_0.pageContainer = arg_2_0._tf:Find("page_list")
	arg_2_0.awardWindow = AwardWindow.New(arg_2_0._tf, arg_2_0.event)
	arg_2_0.chargeTipWindow = ChargeTipWindow.New(arg_2_0._tf, arg_2_0.event)

	setText(arg_2_0._tf:Find("adapt/TopPage/top/deco/Text"), i18n("HelenaCoreActivity_title"))
	setText(arg_2_0._tf:Find("adapt/TopPage/top/deco/Text/Text_1"), i18n("HelenaCoreActivity_title2"))

	local var_2_0

	arg_2_0.tabRect = arg_2_0._tf:Find("adapt/tabRect")
	arg_2_0.tabs = arg_2_0._tf:Find("adapt/tabRect/content")
	arg_2_0.tabTpl = arg_2_0.tabs:GetChild(0)
	arg_2_0.tabsList = UIItemList.New(arg_2_0.tabs, arg_2_0.tabTpl)

	arg_2_0.tabsList:make(function(arg_3_0, arg_3_1, arg_3_2)
		if arg_3_0 == UIItemList.EventUpdate then
			local var_3_0 = arg_2_0.activities[arg_3_1 + 1]

			if not var_3_0 or var_3_0:isEnd() then
				setActive(arg_3_2, false)
			elseif not arg_2_0.pageDic[var_3_0.id] then
				warning(string.format("without page in act:", var_3_0.id))
			else
				arg_2_0:OnToggleName(arg_3_2, var_3_0)

				if arg_2_0.pageDic[var_3_0.id] ~= nil then
					local var_3_1 = var_3_0:readyToAchieve()

					if arg_2_0:IsImageTgName() and arg_2_0:ShowTipRelyTabPic() then
						setActive(arg_3_2:Find("on/imgName/tip"), var_3_1)
						setActive(arg_3_2:Find("off/imgName/tip"), var_3_1)
					else
						setActive(arg_3_2:Find("tip"), var_3_1)
					end

					onToggle(arg_2_0, arg_3_2, function(arg_4_0)
						if arg_4_0 then
							if var_2_0 ~= var_3_0.id then
								arg_2_0:selectActivity(var_3_0)
							end

							var_2_0 = var_3_0.id
						end

						setActive(arg_3_2:Find("off"), not arg_4_0)
						setActive(arg_3_2:Find("on"), arg_4_0)
					end, SFX_PANEL)
				end
			end
		end
	end)

	arg_2_0.switchCount = 0
	arg_2_0.tabsOriginPos = arg_2_0.tabs.localPosition
	arg_2_0.tabScrollRect = arg_2_0.tabRect:GetComponent(typeof(ScrollRect))
end

function var_0_0.didEnter(arg_5_0)
	if arg_5_0.btnDown then
		onButton(arg_5_0, arg_5_0.btnDown, function()
			arg_5_0:ScrollTabs(1)
		end, SFX_PANEL)
	end

	if arg_5_0.btnUp then
		onButton(arg_5_0, arg_5_0.btnUp, function()
			arg_5_0:ScrollTabs(-1)
		end, SFX_PANEL)
	end

	if arg_5_0.tabScrollRect then
		onScroll(arg_5_0, arg_5_0.tabRect, function()
			arg_5_0:updateTabBtn()
		end)
	end

	var_0_0.super.didEnter(arg_5_0)
end

function var_0_0.willExit(arg_9_0)
	LeanTween.cancel(go(arg_9_0.tabs))

	if var_0_0.super.willExit then
		var_0_0.super.willExit(arg_9_0)
	end
end

function var_0_0.IsImageTgName(arg_10_0)
	return true
end

function var_0_0.ActiveScenarioLayer(arg_11_0, arg_11_1)
	arg_11_0.contextData.activeScenario = arg_11_1
end

function var_0_0.setActivities(arg_12_0, arg_12_1)
	arg_12_0.activities = underscore.filter(arg_12_1 or {}, function(arg_13_0)
		return not arg_13_0:isEnd()
	end)
	arg_12_0.shareData = arg_12_0.shareData or ActivityShareData.New()
	arg_12_0.pageDic = arg_12_0.pageDic or {}

	for iter_12_0, iter_12_1 in ipairs(arg_12_0.activities) do
		arg_12_0:instanceActivityPage(iter_12_1)
	end

	table.sort(arg_12_0.activities, CompareFuncs({
		function(arg_14_0)
			return arg_14_0:getShowPriority()
		end,
		function(arg_15_0)
			return -arg_15_0.id
		end
	}))
	arg_12_0:flushTabs()
end

function var_0_0.verifyTabs(arg_16_0, arg_16_1)
	local var_16_0 = arg_16_0:getActivityIndex(arg_16_1) or arg_16_0:getActivityIndex(arg_16_0:GetActiveActivity()) or 1

	if var_16_0 > arg_16_0.tabs.childCount then
		return
	end

	arg_16_0:ScrollTabToVisible(var_16_0)
	triggerToggle(arg_16_0.tabs:GetChild(var_16_0 - 1), true)
end

function var_0_0.ScrollTabToVisible(arg_17_0, arg_17_1)
	local var_17_0 = arg_17_0:GetTabLayoutGroup()
	local var_17_1 = arg_17_0:GetTabStep()
	local var_17_2 = (arg_17_0.tabScrollRect and arg_17_0.tabScrollRect.viewport or arg_17_0.tabRect).rect.height
	local var_17_3 = arg_17_0:GetScrollOffset()
	local var_17_4 = var_17_0.padding.top + (arg_17_1 - 1) * var_17_1
	local var_17_5 = var_17_4 + var_17_1 - var_17_0.spacing
	local var_17_6

	if var_17_4 < var_17_3 then
		var_17_6 = (arg_17_1 - 1) * var_17_1
	elseif var_17_5 > var_17_3 + var_17_2 then
		var_17_6 = var_17_5 - var_17_2
	end

	if var_17_6 then
		arg_17_0:ScrollToOffset(var_17_6, false)
	end
end

function var_0_0.flushTabs(arg_18_0)
	local var_18_0 = arg_18_0:GetActiveTabCount()

	arg_18_0.tabsList:align(var_18_0)
	arg_18_0:ScrollToOffset(arg_18_0:GetScrollOffset(), false)
end

function var_0_0.GetMaxShowTabCount(arg_19_0)
	if not arg_19_0.maxShowTabCount then
		local var_19_0 = arg_19_0:GetTabLayoutGroup()
		local var_19_1 = (arg_19_0.tabScrollRect and arg_19_0.tabScrollRect.viewport or arg_19_0.tabRect).rect.height - var_19_0.padding.top

		arg_19_0.maxShowTabCount = math.max(1, math.floor((var_19_1 + var_19_0.spacing) / arg_19_0:GetTabStep()))
	end

	return arg_19_0.maxShowTabCount
end

function var_0_0.GetActiveTabCount(arg_20_0)
	return table.getCount(arg_20_0.activities or {})
end

function var_0_0.GetTabLayoutGroup(arg_21_0)
	return arg_21_0.tabs:GetComponent(typeof(UnityEngine.UI.HorizontalOrVerticalLayoutGroup))
end

function var_0_0.GetTabStep(arg_22_0)
	return arg_22_0.tabTpl:GetComponent("LayoutElement").preferredHeight + arg_22_0:GetTabLayoutGroup().spacing
end

function var_0_0.GetScrollOffset(arg_23_0)
	return arg_23_0.tabs.localPosition.y - arg_23_0.tabsOriginPos.y
end

function var_0_0.GetMaxScrollOffset(arg_24_0)
	local var_24_0 = arg_24_0:GetActiveTabCount()

	if arg_24_0.tabScrollRect then
		local var_24_1 = arg_24_0:GetTabLayoutGroup()
		local var_24_2 = math.max(0, var_24_0 * arg_24_0:GetTabStep() - var_24_1.spacing) + var_24_1.padding.top + var_24_1.padding.bottom
		local var_24_3 = arg_24_0.tabScrollRect.viewport or arg_24_0.tabRect

		return math.max(0, var_24_2 - var_24_3.rect.height)
	else
		return (math.max(1, var_24_0 - arg_24_0:GetMaxShowTabCount() + 1) - 1) * arg_24_0:GetTabStep()
	end
end

function var_0_0.ScrollTabs(arg_25_0, arg_25_1)
	local var_25_0 = arg_25_0:GetTabStep()
	local var_25_1 = arg_25_0:GetScrollOffset()
	local var_25_2 = 1
	local var_25_3

	if arg_25_1 > 0 then
		var_25_3 = (math.ceil((var_25_1 + var_25_2) / var_25_0) + 1) * var_25_0
	else
		var_25_3 = (math.ceil((var_25_1 - var_25_2) / var_25_0) - 1) * var_25_0
	end

	arg_25_0:ScrollToOffset(var_25_3, true)
end

function var_0_0.ScrollToOffset(arg_26_0, arg_26_1, arg_26_2)
	arg_26_1 = math.clamp(arg_26_1, 0, arg_26_0:GetMaxScrollOffset())

	local var_26_0 = arg_26_0.tabsOriginPos.y + arg_26_1

	if arg_26_0.tabScrollRect then
		arg_26_0.tabScrollRect:StopMovement()
	end

	local var_26_1 = go(arg_26_0.tabs)

	LeanTween.cancel(var_26_1)

	if arg_26_2 then
		LeanTween.moveLocalY(var_26_1, var_26_0, 0.2):setEase(LeanTweenType.easeOutQuad):setOnComplete(System.Action(function()
			arg_26_0:updateTabBtn()
		end))
	else
		local var_26_2 = arg_26_0.tabs.localPosition

		arg_26_0.tabs.localPosition = Vector3(var_26_2.x, var_26_0, var_26_2.z)
	end

	arg_26_0:updateTabBtn()
end

function var_0_0.updateTabBtn(arg_28_0)
	local var_28_0 = 1
	local var_28_1 = arg_28_0:GetScrollOffset()
	local var_28_2 = arg_28_0:GetMaxScrollOffset()

	setActive(arg_28_0.btnUp, var_28_0 < var_28_1)
	setActive(arg_28_0.btnDown, var_28_1 < var_28_2 - var_28_0)
end

function var_0_0.ShowTipRelyTabPic(arg_29_0)
	return true
end

return var_0_0
