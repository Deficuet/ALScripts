local var_0_0 = class("GetLive2DRequestPackage", import(".RequestPackage"))
local var_0_1 = "_BumpMap"
local var_0_2 = "(Instance)"
local var_0_3

local function var_0_4(arg_1_0)
	var_0_3 = var_0_3 or UnityEngine.MaterialPropertyBlock.New()

	local var_1_0 = {}

	local function var_1_1(arg_2_0)
		if var_1_0[arg_2_0] then
			return
		end

		var_1_0[arg_2_0] = true

		Object.Destroy(arg_2_0)
	end

	local var_1_2 = arg_1_0:GetComponentsInChildren(typeof(MeshRenderer), true)

	for iter_1_0 = 0, var_1_2.Length - 1 do
		local var_1_3 = var_1_2[iter_1_0]
		local var_1_4 = var_1_3.sharedMaterial

		if not IsNil(var_1_4) and string.find(var_1_4.name, var_0_2, 1, true) then
			var_1_1(var_1_4)
		end

		var_1_3:GetPropertyBlock(var_0_3)

		local var_1_5 = var_0_3:GetTexture(var_0_1)

		if not IsNil(var_1_5) and var_1_5.name == "" then
			var_1_1(var_1_5)
		end
	end

	var_0_3:Clear()
end

local function var_0_5(arg_3_0, arg_3_1)
	local var_3_0 = pg.PoolMgr.GetInstance():GetPool(arg_3_0, arg_3_1)

	if not var_3_0 then
		return true
	end

	return not var_3_0.keep or not (#var_3_0.items < var_3_0.capacity)
end

function var_0_0.Ctor(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	arg_4_0.name = arg_4_1
	arg_4_0.async = arg_4_2
	arg_4_0.onLoaded = arg_4_3
end

function var_0_0.OnStart(arg_5_0, arg_5_1)
	local var_5_0, var_5_1 = HXSet.autoHxShiftPath("live2d/" .. arg_5_0.name, "")

	pg.PoolMgr.GetInstance():GetPoolAsset(var_5_0, var_5_1, typeof(GameObject), arg_5_0.async, arg_5_1)
end

function var_0_0.OnLoaded(arg_6_0)
	arg_6_0.target:SetActive(true)
end

function var_0_0.OnReturn(arg_7_0)
	local var_7_0 = arg_7_0.target
	local var_7_1, var_7_2 = HXSet.autoHxShiftPath("live2d/" .. arg_7_0.name, "")

	if not IsNil(var_7_0) and var_0_5(var_7_1, var_7_2) then
		local var_7_3, var_7_4 = pcall(var_0_4, var_7_0)

		if not var_7_3 then
			warning("Live2D ReleaseRuntimeObjects failed: " .. tostring(var_7_4))
		end
	end

	setActiveViaLayer(var_7_0, true)
	var_7_0:SetActive(false)
	pg.PoolMgr.GetInstance():ReturnPoolAsset(var_7_1, var_7_2, var_7_0)
end

return var_0_0
