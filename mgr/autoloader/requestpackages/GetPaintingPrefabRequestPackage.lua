local var_0_0 = class("GetPaintingPrefabRequestPackage", import(".RequestPackage"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0.args = arg_1_1
	arg_1_0.async = arg_1_2
	arg_1_0.onLoaded = arg_1_3
end

function var_0_0.OnStart(arg_2_0, arg_2_1)
	local var_2_0, var_2_1, var_2_2, var_2_3, var_2_4, var_2_5 = unpack(arg_2_0.args, 1, 6)
	local var_2_6, var_2_7, var_2_8, var_2_9 = checkPaintingPrefab(var_2_0, var_2_1, var_2_2, var_2_3, var_2_4)

	PaintingShiftTransform(var_2_6, var_2_2, var_2_5)

	arg_2_0.path = HXSet.autoHxShiftPath(var_2_9 .. var_2_7, "")
	arg_2_0.args = packEx(var_2_6, var_2_8)

	pg.PoolMgr.GetInstance():GetPoolAsset(arg_2_0.path, "", typeof(GameObject), arg_2_0.async, arg_2_1)
end

function var_0_0.OnLoaded(arg_3_0)
	local var_3_0 = arg_3_0.target

	var_3_0:SetActive(true)

	if ShipExpressionHelper.DefaultFaceless(arg_3_0.name) then
		setActive(tf(var_3_0):Find("face"), true)
	end

	local var_3_1 = arg_3_0.target
	local var_3_2, var_3_3 = unpackEx(arg_3_0.args)

	onLoadedPaintingPrefab(var_3_1, var_3_2, var_3_3)
end

function var_0_0.OnReturn(arg_4_0)
	local var_4_0 = arg_4_0.target
	local var_4_1 = findTF(var_4_0, "Touch")

	if not IsNil(var_4_1) then
		eachChild(var_4_1, function(arg_5_0)
			local var_5_0 = arg_5_0:GetComponent(typeof(Button))

			if not IsNil(var_5_0) then
				removeOnButton(arg_5_0)
			end
		end)
	end

	local var_4_2 = arg_4_0.target

	setActiveViaLayer(var_4_2, true)

	local var_4_3 = tf(var_4_2):Find("face")

	if var_4_3 then
		setActive(var_4_3, false)
	end

	var_4_2:SetActive(false)
	pg.PoolMgr.GetInstance():ReturnPoolAsset(arg_4_0.path, "", var_4_2)
end

return var_0_0
