local var_0_0 = class("PlayerVitaeEducateBaseCard", import("view.base.BaseEventLogic"))

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1, arg_2_2)
	var_0_0.super.Ctor(arg_2_0, arg_2_2)
	pg.DelegateInfo.New(arg_2_0)

	arg_2_0._tf = arg_2_1
	arg_2_0._go = arg_2_1.gameObject
end

function var_0_0.ShowOrHide(arg_3_0, arg_3_1)
	setActive(arg_3_0._tf, arg_3_1)

	if not arg_3_1 then
		arg_3_0:Clear()
	end
end

function var_0_0.Flush(arg_4_0)
	return
end

function var_0_0.Clear(arg_5_0)
	return
end

function var_0_0.Dispose(arg_6_0)
	pg.DelegateInfo.Dispose(arg_6_0)
	arg_6_0:Clear()
end

return var_0_0
