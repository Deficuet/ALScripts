local var_0_0 = class("ManualsScene", import("..base.BaseUI"))

var_0_0.PAGE = {
	SUMMARY = "summary",
	GUIDE = "guide"
}

function var_0_0.getUIName(arg_1_0)
	return "ManualsUI"
end

function var_0_0.getResource(arg_2_0)
	local var_2_0 = {
		"ui/refluxui_atlas"
	}

	table.insertto(var_2_0, var_0_0.super.getResource(arg_2_0))

	return var_2_0
end

function var_0_0.init(arg_3_0)
	setText(arg_3_0.uiRemindText, i18n("manuals_dont_remind_today"))

	arg_3_0.pages = {
		[var_0_0.PAGE.SUMMARY] = RefluxSummaryView.New(arg_3_0.uiPageContainer, arg_3_0.event, arg_3_0.contextData),
		[var_0_0.PAGE.GUIDE] = RefluxGuideView.New(arg_3_0.uiPageContainer, arg_3_0.event, arg_3_0.contextData)
	}

	eachChild(arg_3_0.uiToggleContainer, function(arg_4_0)
		onToggle(arg_3_0, arg_4_0, function(arg_5_0)
			if arg_5_0 then
				local var_5_0 = tostring(arg_4_0.name)

				arg_3_0:SwitchPage(var_5_0)
			end
		end, SFX_PANEL)
	end)
end

function var_0_0.didEnter(arg_6_0)
	arg_6_0:OverlayPanel(arg_6_0._tf)
	onButton(arg_6_0, arg_6_0.uiBackBtn, function()
		arg_6_0:onBackPressed()
	end, SFX_CANCEL)
	onToggle(arg_6_0, arg_6_0.uiRemindToggle, function(arg_8_0)
		getProxy(RefluxProxy):SetStopRemind(arg_8_0)
	end)
	triggerToggle(arg_6_0.uiRemindToggle, getProxy(RefluxProxy):GetStopRemind())

	local var_6_0 = arg_6_0.contextData.curPageName or tostring(var_0_0.PAGE.SUMMARY)

	triggerToggle(arg_6_0.uiToggleContainer:Find(var_6_0), true)
end

function var_0_0.SwitchPage(arg_9_0, arg_9_1)
	arg_9_0.contextData.curPageName = arg_9_1

	for iter_9_0, iter_9_1 in pairs(arg_9_0.pages) do
		if iter_9_0 == arg_9_0.contextData.curPageName then
			iter_9_1:ExecuteAction("Show")
		else
			iter_9_1:ExecuteAction("Hide")
		end
	end
end

function var_0_0.willExit(arg_10_0)
	for iter_10_0, iter_10_1 in pairs(arg_10_0.pages) do
		iter_10_1:Destroy()

		iter_10_1 = nil
	end

	arg_10_0:UnOverlayPanel(arg_10_0._tf, arg_10_0._parentTf)
end

return var_0_0
