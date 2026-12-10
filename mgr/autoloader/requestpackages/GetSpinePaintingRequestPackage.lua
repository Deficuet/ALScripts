local var_0_0 = class("GetSpinePaintingRequestPackage", import(".RequestPackage"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0.name = arg_1_1
	arg_1_0.async = arg_1_2
	arg_1_0.onLoaded = arg_1_3
end

function var_0_0.OnStart(arg_2_0, arg_2_1)
	local var_2_0, var_2_1 = HXSet.autoHxShiftPath("spinePainting/" .. arg_2_0.name, "")

	pg.PoolMgr.GetInstance():GetPoolAsset(var_2_0, var_2_1, typeof(GameObject), arg_2_0.async, arg_2_1)
end

function var_0_0.OnLoaded(arg_3_0)
	arg_3_0.target:SetActive(true)
end

function var_0_0.OnReturn(arg_4_0)
	local var_4_0 = arg_4_0.target

	setActiveViaLayer(var_4_0, true)
	var_4_0:SetActive(false)

	local var_4_1, var_4_2 = HXSet.autoHxShiftPath("spinePainting/" .. arg_4_0.name, "")

	pg.PoolMgr.GetInstance():ReturnPoolAsset(var_4_1, var_4_2, var_4_0)
end

return var_0_0
