local var_0_0 = class("RequestPackage")

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4, arg_1_5)
	arg_1_0.path = arg_1_1
	arg_1_0.name = arg_1_2
	arg_1_0.type = arg_1_3
	arg_1_0.async = arg_1_4
	arg_1_0.onLoaded = arg_1_5
end

function var_0_0.SetLoadResultCallback(arg_2_0, arg_2_1)
	arg_2_0.loadResultCallback = arg_2_1
end

function var_0_0.Start(arg_3_0, arg_3_1)
	if arg_3_0.isStop then
		return
	end

	arg_3_0:OnStart(function(arg_4_0)
		local var_4_0 = arg_4_0 ~= nil

		if not arg_3_0.isStop then
			existCall(arg_3_1, var_4_0)
		end

		if var_4_0 then
			arg_3_0:Loaded(arg_4_0)
		else
			arg_3_0:Clear()
		end
	end)
end

function var_0_0.Loaded(arg_5_0, arg_5_1)
	arg_5_0.isLoaded = true
	arg_5_0.target = arg_5_1

	if arg_5_0.isStop then
		arg_5_0:Return()
	else
		arg_5_0:OnLoaded()
		existCall(arg_5_0.onLoaded, arg_5_0.target, arg_5_0)
	end
end

function var_0_0.Return(arg_6_0)
	arg_6_0:OnReturn()
	arg_6_0:Clear()
end

function var_0_0.Stop(arg_7_0)
	arg_7_0.isStop = true

	if arg_7_0.isLoaded then
		arg_7_0:Return()
	end
end

function var_0_0.Clear(arg_8_0)
	table.clear(arg_8_0)
end

function var_0_0.OnStart(arg_9_0, arg_9_1)
	arg_9_0.path, arg_9_0.name = HXSet.autoHxShiftPath(arg_9_0.path, arg_9_0.name)

	pg.PoolMgr.GetInstance():GetPoolAsset(arg_9_0.path, arg_9_0.name, arg_9_0.type, arg_9_0.async, arg_9_1)
end

function var_0_0.OnLoaded(arg_10_0)
	return
end

function var_0_0.OnReturn(arg_11_0)
	pg.PoolMgr.GetInstance():ReturnPoolAsset(arg_11_0.path, arg_11_0.name, arg_11_0.target)
end

return var_0_0
