local var_0_0 = class("BasePanel")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	assert(arg_2_1)

	arg_2_0._go = arg_2_1
	arg_2_0._tf = arg_2_1.transform

	function arg_2_0.emit()
		assert(false, "can not emit event beforce attach to a parent ui.")
	end

	bindComponent(arg_2_0, arg_2_0._go)
	arg_2_0:init()
end

function var_0_0.init(arg_4_0)
	return
end

function var_0_0.attach(arg_5_0, arg_5_1)
	assert(arg_5_1)

	arg_5_0.exited = false
	arg_5_0.parent = arg_5_1
	arg_5_0.contextData = arg_5_1.contextData

	function arg_5_0.emit(arg_6_0, arg_6_1, ...)
		if arg_6_0.parent then
			arg_6_0.parent:emit(arg_6_1, ...)
		end
	end

	function arg_5_0.bind(arg_7_0, ...)
		if arg_7_0.parent then
			return arg_7_0.parent:bind(...)
		end
	end

	function arg_5_0.disconnect(arg_8_0, arg_8_1)
		if arg_8_0.parent then
			arg_8_0.parent:disconnect(arg_8_1)
		end
	end

	setActive(arg_5_0._go, true)
	pg.DelegateInfo.New(arg_5_0)
end

function var_0_0.detach(arg_9_0)
	if not arg_9_0.exited then
		setActive(arg_9_0._go, false)
		pg.DelegateInfo.Dispose(arg_9_0)
		arg_9_0:clear()
		bindComponent(arg_9_0, arg_9_0._go, true)

		arg_9_0.parent = nil
		arg_9_0.emit = nil
		arg_9_0.bind = nil
		arg_9_0.disconnect = nil
		arg_9_0.exited = true
	end
end

function var_0_0.getTpl(arg_10_0, arg_10_1, arg_10_2)
	local var_10_0 = arg_10_2:Find(arg_10_1)

	var_10_0:SetParent(arg_10_0._tf, false)
	SetActive(var_10_0, false)

	return var_10_0
end

function var_0_0.clear(arg_11_0)
	return
end

return var_0_0
