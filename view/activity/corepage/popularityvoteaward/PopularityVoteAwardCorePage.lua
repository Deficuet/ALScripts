local var_0_0 = class("PopularityVoteAwardCorePage", import("view.activity.CorePage.CoreActivityMainScene"))

function var_0_0.getUIName(arg_1_0)
	return "PopularityVoteAwardCoreUI"
end

function var_0_0.init(arg_2_0, ...)
	var_0_0.super.init(arg_2_0, ...)
	arg_2_0.tabsList:make(function(arg_3_0, arg_3_1, arg_3_2)
		if arg_3_0 == UIItemList.EventUpdate then
			local var_3_0 = underscore.detect(arg_2_0.activities, function(arg_4_0)
				return tostring(arg_4_0:getConfig("is_show")) == arg_3_2.name
			end)

			if not var_3_0 or var_3_0:isEnd() then
				setActive(arg_3_2, false)
			elseif not arg_2_0.pageDic[var_3_0.id] then
				warning(string.format("without page in act:", var_3_0.id))
			else
				arg_2_0:OnToggleName(arg_3_2, var_3_0)

				local var_3_1 = arg_2_0.pageDic[var_3_0.id]
				local var_3_2 = arg_3_2:Find("tip")
				local var_3_3 = var_3_1:IsShowReminder()

				if var_3_3 == nil then
					setActive(var_3_2, var_3_0:readyToAchieve())
				else
					setActive(var_3_2, var_3_3)
				end

				onToggle(arg_2_0, arg_3_2, function(arg_5_0)
					if arg_5_0 then
						arg_2_0:selectActivity(var_3_0)
					end
				end, SFX_PANEL)
			end
		end
	end)
	setText(arg_2_0._tf:Find("adapt/top/deco/Text"), i18n("ActivityRemasterCoreActivityAdaptUI_TITLE"))
	setText(arg_2_0._tf:Find("adapt/top/deco/Text/Text_1"), "ACTIVITY")
end

return var_0_0
