local var_0_0 = class("GetSpineCharRequestPackage", import(".RequestPackage"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0.name = arg_1_1
	arg_1_0.async = arg_1_2
	arg_1_0.onLoaded = arg_1_3
end

function var_0_0.OnStart(arg_2_0, arg_2_1)
	local var_2_0 = "char/" .. arg_2_0.name
	local var_2_1, var_2_2 = HXSet.autoHxShiftPath(var_2_0, arg_2_0.name)
	local var_2_3 = var_2_2 .. "_SkeletonData"

	pg.PoolMgr.GetInstance():GetPoolAsset(var_2_1, "", typeof(Object), arg_2_0.async, arg_2_1)
end

function var_0_0.OnLoaded(arg_3_0)
	arg_3_0.data = arg_3_0.target

	local var_3_0 = arg_3_0.target

	assert(var_3_0 ~= nil, "Spine角色不存在: " .. arg_3_0.name)

	local var_3_1 = SpineAnimUI.AnimChar(arg_3_0.name, var_3_0)

	tf(var_3_1):SetParent(arg_3_0.root, false)

	local var_3_2 = var_3_1:GetComponent("SkeletonGraphic")

	var_3_2.material = var_3_2.skeletonDataAsset.atlasAssets[0].materials[0]

	setActiveViaLayer(var_3_1, true)

	arg_3_0.target = var_3_1
end

function var_0_0.OnReturn(arg_4_0)
	local var_4_0 = go(arg_4_0.target)
	local var_4_1 = var_4_0:GetComponent("SkeletonGraphic")

	var_4_0.transform.localPosition = Vector3.New(0, 0, 0)
	var_4_0.transform.localScale = Vector3.New(0.5, 0.5, 1)
	var_4_0.transform.localRotation = Quaternion.identity

	PoolUtil.Destroy(var_4_0)

	local var_4_2 = "char/" .. arg_4_0.name
	local var_4_3, var_4_4 = HXSet.autoHxShiftPath(var_4_2, arg_4_0.name)
	local var_4_5 = var_4_4 .. "_SkeletonData"

	pg.PoolMgr.GetInstance():ReturnPoolAsset(var_4_3, "", arg_4_0.data)
end

return var_0_0
