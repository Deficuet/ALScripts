local var_0_0 = class("MsgboxSubPanel", BaseSubPanel)

function var_0_0.Load(arg_1_0)
	if arg_1_0._state ~= var_0_0.STATES.NONE then
		return
	end

	arg_1_0._state = var_0_0.STATES.LOADING

	arg_1_0:setAutoLoaderRegister(true)
	pg.UIMgr.GetInstance():LoadingOn()
	arg_1_0._loader:GetPrefab("ui/" .. arg_1_0:getUIName(), "", false, function(arg_2_0)
		arg_1_0:Loaded(arg_2_0)
		arg_1_0:Init()
	end)
end

function var_0_0.SetWindowSize(arg_3_0, arg_3_1)
	setSizeDelta(arg_3_0.viewParent._window, arg_3_1)
end

function var_0_0.UpdateView(arg_4_0, arg_4_1)
	arg_4_0:PreRefresh(arg_4_1)
	arg_4_0:OnRefresh(arg_4_1)
	arg_4_0:PostRefresh(arg_4_1)
end

function var_0_0.PreRefresh(arg_5_0, arg_5_1)
	arg_5_0.viewParent:commonSetting(arg_5_1)
	arg_5_0:Show()
end

function var_0_0.PostRefresh(arg_6_0, arg_6_1)
	arg_6_0.viewParent:Loaded(arg_6_1)
end

function var_0_0.OnRefresh(arg_7_0, arg_7_1)
	return
end

function var_0_0.closeView(arg_8_0)
	pg.MsgboxMgr.GetInstance():hide()
end

return var_0_0
