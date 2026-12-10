local var_0_0 = class("CourtYardBaseSubPage")

var_0_0.STATES = {
	DESTROY = 5,
	NONE = 1,
	LOADING = 2,
	INITED = 4,
	LOADED = 3
}

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1, arg_2_2)
	arg_2_0.contextData = arg_2_2
	arg_2_0.parent = arg_2_1
	arg_2_0._parentTf = arg_2_1._tf
	arg_2_0._go = nil
	arg_2_0._tf = nil
	arg_2_0._state = var_0_0.STATES.NONE
	arg_2_0._funcQueue = {}
end

function var_0_0.Load(arg_3_0)
	if arg_3_0._state ~= var_0_0.STATES.NONE then
		return
	end

	arg_3_0._state = var_0_0.STATES.LOADING

	pg.UIMgr.GetInstance():LoadingOn()

	arg_3_0.requestUI = arg_3_0:GetLoader():GetPrefab("ui/" .. arg_3_0:getUIName(), "", true, function(arg_4_0)
		if arg_3_0._state == var_0_0.STATES.DESTROY then
			pg.UIMgr.GetInstance():LoadingOff()

			return
		else
			arg_3_0:Loaded(arg_4_0)
			arg_3_0:Init()
		end
	end)
end

function var_0_0.Loaded(arg_5_0, arg_5_1)
	pg.UIMgr.GetInstance():LoadingOff()

	if arg_5_0._state ~= var_0_0.STATES.LOADING then
		return
	end

	arg_5_0._state = var_0_0.STATES.LOADED
	arg_5_0._go = arg_5_1
	arg_5_0._tf = tf(arg_5_1)

	pg.DelegateInfo.New(arg_5_0)
	SetParent(arg_5_0._tf, arg_5_0._parentTf, false)
	arg_5_0:OnLoaded()
end

function var_0_0.Init(arg_6_0)
	if arg_6_0._state ~= var_0_0.STATES.LOADED then
		return
	end

	arg_6_0._state = var_0_0.STATES.INITED

	arg_6_0:OnInit()
	arg_6_0:HandleFuncQueue()
end

function var_0_0.Destroy(arg_7_0)
	if arg_7_0._state == var_0_0.STATES.DESTROY then
		return
	end

	if arg_7_0._state == var_0_0.STATES.LOADING then
		pg.UIMgr.GetInstance():LoadingOff()
	end

	local var_7_0 = arg_7_0:GetLoaded()

	arg_7_0._state = var_0_0.STATES.DESTROY

	if not var_7_0 then
		return
	end

	pg.DelegateInfo.Dispose(arg_7_0)
	arg_7_0:OnDestroy()

	arg_7_0._tf = nil

	if arg_7_0.requestUI then
		arg_7_0:GetLoader():CancelRequest(arg_7_0.requestUI)

		arg_7_0.requestUI = nil
	end
end

function var_0_0.setAutoLoaderRegister(arg_8_0, arg_8_1)
	local var_8_0, var_8_1 = arg_8_0:loaderInfo()

	if arg_8_1 then
		arg_8_0._loader = arg_8_0._loader or pg.AutoLoaderMgr.GetInstance():GetAutoLoader(var_8_0, var_8_1)
	else
		var_8_0 = var_8_0 or tostring(arg_8_0._loader)

		pg.AutoLoaderMgr.GetInstance():ReleaseAutoLoader(var_8_0)
	end
end

function var_0_0.loaderInfo(arg_9_0)
	return nil, AutoLoader
end

function var_0_0.HandleFuncQueue(arg_10_0)
	if arg_10_0._state == var_0_0.STATES.INITED then
		while #arg_10_0._funcQueue > 0 do
			local var_10_0 = table.remove(arg_10_0._funcQueue, 1)

			var_10_0.func(unpack(var_10_0.params, 1, var_10_0.params.len))
		end
	end
end

function var_0_0.Reset(arg_11_0)
	arg_11_0._state = var_0_0.STATES.NONE
end

function var_0_0.ActionInvoke(arg_12_0, arg_12_1, ...)
	assert(arg_12_0[arg_12_1], "func not exist >>>" .. arg_12_1)

	arg_12_0._funcQueue[#arg_12_0._funcQueue + 1] = {
		funcName = arg_12_1,
		func = arg_12_0[arg_12_1],
		params = {
			len = 1 + select("#", ...),
			arg_12_0,
			...
		}
	}

	arg_12_0:HandleFuncQueue()
end

function var_0_0.CallbackInvoke(arg_13_0, arg_13_1, ...)
	arg_13_0._funcQueue[#arg_13_0._funcQueue + 1] = {
		func = arg_13_1,
		params = packEx(...)
	}

	arg_13_0:HandleFuncQueue()
end

function var_0_0.ExecuteAction(arg_14_0, arg_14_1, ...)
	arg_14_0:Load()
	arg_14_0:ActionInvoke(arg_14_1, ...)
end

function var_0_0.GetLoaded(arg_15_0)
	return arg_15_0._state >= var_0_0.STATES.LOADED
end

function var_0_0.CheckState(arg_16_0, arg_16_1)
	return arg_16_0._state == arg_16_1
end

function var_0_0.Show(arg_17_0)
	setActive(arg_17_0._tf, true)
end

function var_0_0.Hide(arg_18_0)
	setActive(arg_18_0._tf, false)
end

function var_0_0.isShowing(arg_19_0)
	return arg_19_0._tf and isActive(arg_19_0._tf)
end

function var_0_0.Emit(arg_20_0, arg_20_1, ...)
	arg_20_0.parent:Emit(arg_20_1, ...)
end

function var_0_0.getTpl(arg_21_0, arg_21_1, arg_21_2)
	local var_21_0 = arg_21_2:Find(arg_21_1)

	var_21_0:SetParent(arg_21_0._tf, false)
	SetActive(var_21_0, false)

	return var_21_0
end

function var_0_0.getUIName(arg_22_0)
	return nil
end

function var_0_0.OnLoaded(arg_23_0)
	return
end

function var_0_0.OnInit(arg_24_0)
	return
end

function var_0_0.OnDestroy(arg_25_0)
	return
end

return var_0_0
