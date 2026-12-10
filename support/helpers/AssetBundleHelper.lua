AssetBundleHelper = {}

local var_0_0 = AssetBundleHelper
local var_0_1 = ResourceMgr.Inst

function var_0_0.LoadAsset(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0 = string.lower(arg_1_0)

	return var_0_1:LoadAsset(arg_1_0, arg_1_1, arg_1_2)
end

function var_0_0.LoadAssetAsync(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	arg_2_0 = string.lower(arg_2_0)

	var_0_1:LoadAssetAsync(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
end

function var_0_0.LoadManyAssets(arg_3_0, arg_3_1, arg_3_2)
	arg_3_0 = string.lower(arg_3_0)

	return (var_0_1:LoadManyAssets(arg_3_0, arg_3_1, arg_3_2):ToTable())
end

function var_0_0.LoadAllAssets(arg_4_0, arg_4_1, arg_4_2)
	arg_4_0 = string.lower(arg_4_0)

	return (var_0_1:LoadAllAssets(arg_4_0, arg_4_1):ToTable())
end

function var_0_0.LoadAllAssetsAsync(arg_5_0, arg_5_1, arg_5_2)
	arg_5_0 = string.lower(arg_5_0)

	var_0_1:LoadAllAssetsAsync(arg_5_0, arg_5_1, function(arg_6_0)
		local var_6_0 = arg_6_0:ToTable()

		existCall(arg_5_2, var_6_0)
	end)
end

function var_0_0.StoreAssetBundle(arg_7_0, arg_7_1)
	arg_7_0 = string.lower(arg_7_0)

	var_0_1:StoreAssetBundle(arg_7_0, arg_7_1)
end

function var_0_0.UnstoreAssetBundle(arg_8_0, arg_8_1)
	arg_8_0 = string.lower(arg_8_0)

	var_0_1:UnstoreAssetBundle(arg_8_0, arg_8_1)
end

function var_0_0.BundleExist(arg_9_0)
	arg_9_0 = string.lower(arg_9_0)

	return var_0_1:BundleExist(arg_9_0)
end

function var_0_0.LoadShaderAndCached(arg_10_0, arg_10_1)
	arg_10_0 = string.lower(arg_10_0)

	var_0_1:LoadShaderAndCached(arg_10_0, arg_10_1)
end

function var_0_0.GetShader(arg_11_0)
	return var_0_1:GetShader(arg_11_0)
end

function var_0_0.GetTotalRefList(arg_12_0)
	if not arg_12_0 or #arg_12_0 == 0 then
		return {}
	else
		return var_0_1:GetTotalRefList(arg_12_0):ToTable()
	end
end

function var_0_0.UnloadUnusedAssetBundles()
	return var_0_1:UnloadUnusedAssetBundles()
end

function var_0_0.ResUnloadAsync()
	return var_0_1:ResUnloadAsync()
end

return var_0_0
