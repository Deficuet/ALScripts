local var_0_0 = class("BlackSunScenarioPage", import("view.activity.CorePage.CoreScenarioTemplatePage"))

var_0_0.LINE_COLOR = {
	"939393",
	"9963c7",
	"ee1210"
}
var_0_0.TITLE_COLOR = {
	"cdcdcd",
	"ffffff",
	"ffffff"
}
var_0_0.TITLE_ALPHA = {
	1,
	1,
	1
}

function var_0_0.getUIName(arg_1_0)
	return "BlackSunScenarioPage"
end

function var_0_0.OnInit(arg_2_0)
	var_0_0.super.OnInit(arg_2_0)
	setText(arg_2_0.top:Find("top/deco/Text"), i18n("261210_story_title"))
	setText(arg_2_0.top:Find("top/deco/Text/Text_1"), i18n("261210_story_title_en"))
end

function var_0_0.UpdateStory(arg_3_0, arg_3_1)
	var_0_0.super.UpdateStory(arg_3_0, arg_3_1)

	local var_3_0 = arg_3_0.storyReadCount
	local var_3_1 = arg_3_0.storyReadMax
	local var_3_2 = "<color=#ffffff>" .. var_3_0 .. "</color><color=#ffb9b9>/" .. var_3_1 .. "</color>"

	setText(arg_3_0.progressText, var_3_2)
end

return var_0_0
