local var_0_0 = class("BlackSunURExchangeMsgBox", import("view.base.BaseSubView"))

var_0_0.ACTIVITY_ID = 51217

function var_0_0.getUIName(arg_1_0)
	return "BlackSunURExchangeMsgBox"
end

function var_0_0.OnLoaded(arg_2_0)
	arg_2_0.tip = findTF(arg_2_0._tf, "window/bg/tip/text")
	arg_2_0.btnGo = findTF(arg_2_0._tf, "window/btnGo")
end

function var_0_0.OnInit(arg_3_0)
	onButton(arg_3_0, arg_3_0.btnGo, function()
		arg_3_0.onClose = nil

		arg_3_0:Hide()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = var_0_0.ACTIVITY_ID
		})
	end, SFX_PANEL)
	onButton(arg_3_0, arg_3_0._tf, function()
		arg_3_0:Hide()
	end, SFX_CANCEL)
	setText(arg_3_0.tip, i18n("kongxiang_activity_end_prompt"))
end

function var_0_0.Show(arg_6_0, arg_6_1)
	var_0_0.super.Show(arg_6_0)

	arg_6_0.onClose = arg_6_1

	pg.UIMgr.GetInstance():BlurPanel(arg_6_0._tf)
end

function var_0_0.Hide(arg_7_0)
	if not arg_7_0:isShowing() then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(arg_7_0._tf, arg_7_0._parentTf)
	var_0_0.super.Hide(arg_7_0)

	local var_7_0 = arg_7_0.onClose

	arg_7_0.onClose = nil

	if var_7_0 then
		var_7_0()
	end
end

function var_0_0.OnDestroy(arg_8_0)
	arg_8_0.onClose = nil
end

return var_0_0
