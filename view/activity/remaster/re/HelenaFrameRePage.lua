local var_0_0 = class("HelenaFrameRePage", import("view.activity.CorePage.CoreNewFrameTemplatePage"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	var_0_0.super.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	ActivityRemasterUtil.AdapterCoreScene(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
end

function var_0_0.OnInit(arg_2_0)
	arg_2_0.super.OnInit(arg_2_0)

	arg_2_0.battleBtn = arg_2_0.bg:Find("switcher/phase2/task_bg_2/battle_btn")
	arg_2_0.getBtn = arg_2_0.bg:Find("switcher/phase2/task_bg_2/get_btn")
	arg_2_0.gotBtn = arg_2_0.bg:Find("switcher/phase2/task_bg_2/got_btn")
	arg_2_0.switchBtn = arg_2_0._tf:Find("AD/switcher/switch_btn")
	arg_2_0.gotTag = arg_2_0._tf:Find("AD/switcher/phase2/task_bg_2/Image/got")
	arg_2_0.bar = arg_2_0._tf:Find("AD/switcher/phase2/task_bg_2/Image/barContent/bar")
	arg_2_0.cur = arg_2_0._tf:Find("AD/switcher/phase2/task_bg_2/Image/step")
	arg_2_0.target = arg_2_0._tf:Find("AD/switcher/phase2/task_bg_2/Image/progress")
	arg_2_0.phase1 = arg_2_0._tf:Find("AD/switcher/phase1")
	arg_2_0.phase2 = arg_2_0._tf:Find("AD/switcher/phase2")

	setText(arg_2_0._tf:Find("AD/switcher/phase2/task_bg_2/battle_btn/Text"), i18n("other_world_task_go"))
	setText(arg_2_0._tf:Find("AD/switcher/phase2/task_bg_2/get_btn/Text"), i18n("other_world_task_get"))
	setText(arg_2_0._tf:Find("AD/switcher/phase2/task_bg_2/got_btn/Text"), i18n("other_world_task_got"))
end

function var_0_0.OnFirstFlush(arg_3_0)
	onButton(arg_3_0, arg_3_0.battleBtn, function()
		arg_3_0:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK)
	end, SFX_PANEL)
	onButton(arg_3_0, arg_3_0.getBtn, function()
		arg_3_0:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = arg_3_0.activity.id
		})
	end, SFX_PANEL)
	arg_3_0:UpdateTime()

	arg_3_0.inPhase2 = arg_3_0.timeStamp and pg.TimeMgr.GetInstance():GetServerTime() - arg_3_0.timeStamp > 0
end

function var_0_0.OnUpdateFlush(arg_6_0)
	var_0_0.super.OnUpdateFlush(arg_6_0)

	local var_6_0 = arg_6_0.activity.data1
	local var_6_1 = arg_6_0.avatarConfig.target

	var_6_0 = var_6_1 < var_6_0 and var_6_1 or var_6_0

	local var_6_2 = var_6_0 / var_6_1

	setText(arg_6_0.cur, (var_6_2 >= 1 and setColorStr(var_6_0, "#FCE87A") or setColorStr(var_6_0, "#FCE87A")) .. setColorStr("/" .. var_6_1, "#FFFFFF"))
	setActive(arg_6_0.target, false)
	setActive(arg_6_0.phase1, false)
	setActive(arg_6_0.phase2, true)
end

function var_0_0.Switch(arg_7_0, arg_7_1)
	arg_7_0.isSwitching = true

	if arg_7_1 then
		quickPlayAnimation(arg_7_0.bg:Find("switcher"), "anim_HelenaFramePage_switcher")
	else
		quickPlayAnimation(arg_7_0.bg:Find("switcher"), "anim_HelenaFramePage_switcher2")
	end

	arg_7_0.isSwitching = nil

	setToggleEnabled(arg_7_0.switchBtn, true)
end

function var_0_0.UpdateTime(arg_8_0)
	ActivityRemasterUtil.UpdateTime(arg_8_0)
end

return var_0_0
