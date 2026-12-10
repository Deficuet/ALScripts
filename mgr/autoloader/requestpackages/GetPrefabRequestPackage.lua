local var_0_0 = class("GetPrefabRequestPackage", import(".RequestPackage"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4)
	arg_1_0.path = arg_1_1
	arg_1_0.name = arg_1_2
	arg_1_0.async = arg_1_3
	arg_1_0.onLoaded = arg_1_4
end

function var_0_0.OnStart(arg_2_0, arg_2_1)
	arg_2_0.path, arg_2_0.name = HXSet.autoHxShiftPath(arg_2_0.path, arg_2_0.name)

	pg.PoolMgr.GetInstance():GetPoolAsset(arg_2_0.path, arg_2_0.name, typeof(GameObject), arg_2_0.async, arg_2_1)
end

function var_0_0.OnLoaded(arg_3_0)
	local var_3_0 = arg_3_0.target

	if string.find(arg_3_0.path, "emoji/") == 1 then
		local var_3_1 = var_3_0:GetComponent(typeof(CriManaEffectUI))

		if var_3_1 then
			var_3_1:Pause(false)
		end
	end
end

function var_0_0.OnReturn(arg_4_0)
	local var_4_0 = arg_4_0.target

	if string.find(arg_4_0.path, "emoji/") == 1 then
		local var_4_1 = var_4_0:GetComponent(typeof(CriManaEffectUI))

		if var_4_1 then
			var_4_1:Pause(true)
		end
	end

	pg.PoolMgr.GetInstance():ReturnPoolAsset(arg_4_0.path, arg_4_0.name, arg_4_0.target)
end

return var_0_0
