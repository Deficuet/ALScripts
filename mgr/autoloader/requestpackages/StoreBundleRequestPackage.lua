local var_0_0 = class("StoreBundleRequestPackage", import(".RequestPackage"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0.path = arg_1_1
	arg_1_0.onLoaded = arg_1_2
end

function var_0_0.OnStart(arg_2_0, arg_2_1)
	AssetBundleHelper.StoreAssetBundle(arg_2_0.path, function(arg_3_0)
		arg_2_1(arg_3_0 or nil)
	end)
end

function var_0_0.OnLoaded(arg_4_0)
	return
end

function var_0_0.OnReturn(arg_5_0)
	AssetBundleHelper.UnstoreAssetBundle(arg_5_0.path, true)
end

return var_0_0
