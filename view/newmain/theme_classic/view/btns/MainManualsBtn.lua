local var_0_0 = class("MainManualsBtn", import(".MainBaseSpcailActBtn"))

function var_0_0.GetContainer(arg_1_0)
	return arg_1_0.root.parent:Find("link_top/layout")
end

function var_0_0.InShowTime(arg_2_0)
	return not getProxy(RefluxProxy):isActive() and getProxy(PlayerProxy):getRawData().level >= 10
end

function var_0_0.GetUIName(arg_3_0)
	return "MainUIManualsBtn"
end

function var_0_0.OnClick(arg_4_0)
	arg_4_0.event:emit(NewMainMediator.GO_SCENE, SCENE.MANUALS)
end

function var_0_0.OnRegister(arg_5_0)
	arg_5_0.redDotUI = arg_5_0._tf:Find("tip")

	setActive(arg_5_0.redDotUI, false)
end

return var_0_0
