local var_0_0 = class("HelenaMainRePage", import("view.activity.CorePage.DAL.DALMainPage"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	var_0_0.super.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	ActivityRemasterUtil.AdapterCoreScene(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
end

function var_0_0.OnInit(arg_2_0)
	arg_2_0.AD = arg_2_0._tf:Find("bg")
	arg_2_0.list = arg_2_0.AD:Find("list")
	arg_2_0.build = arg_2_0.list:Find("buildbtn")
	arg_2_0.build_bgtime = arg_2_0.build:Find("time_bg")
	arg_2_0.build_time = arg_2_0.build_bgtime:Find("time")
	arg_2_0.fight = arg_2_0.list:Find("fightbtn")
	arg_2_0.Manual = arg_2_0.AD:Find("Manualbtn")

	SetActive(arg_2_0.build_bgtime, false)
	setText(arg_2_0.fight:Find("fight"), i18n("yumia_main_tip_2"))
	setText(arg_2_0.build:Find("build"), i18n("yumia_main_tip_1"))
	setText(arg_2_0.Manual:Find("Manual"), i18n("fengfanV3_20251023_jinianshouce"))
end

function var_0_0.OnFirstFlush(arg_3_0)
	var_0_0.super.OnFirstFlush(arg_3_0)
	onButton(arg_3_0, arg_3_0.Manual, function()
		local var_4_0 = Context.New({
			mediator = MedalAlbumTemplateMediator,
			viewComponent = TianqiongMedalAlbumView
		})

		arg_3_0:emit(ActivityMediator.ON_ADD_SUBLAYER, var_4_0)
	end)
	arg_3_0:UpdateTime()
end

function var_0_0.updateUI(arg_5_0)
	setActive(arg_5_0.build_bgtime, false)
	onButton(arg_5_0, arg_5_0.build, function()
		arg_5_0:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GETBOAT, {
			page = BuildShipScene.PAGE_BUILD,
			projectName = BuildShipScene.PROJECTS.ACTIVITY
		})
	end)
	onButton(arg_5_0, arg_5_0.fight, function()
		arg_5_0:emit(ActivityMediator.SPECIAL_BATTLE_OPERA)
	end)
end

function var_0_0.UpdateTime(arg_8_0)
	ActivityRemasterUtil.UpdateTime(arg_8_0)
end

return var_0_0
