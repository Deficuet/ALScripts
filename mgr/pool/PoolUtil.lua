local var_0_0 = class("PoolUtil")

PoolUtil = var_0_0

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0.origin = arg_1_1
	arg_1_0.capacity = arg_1_2
	arg_1_0.root = arg_1_3
	arg_1_0.type = tostring(arg_1_1:GetType())
	arg_1_0.isGO = UIUtil.IsGameObject(arg_1_1)
	arg_1_0.isSingle = var_0_0.IsSingleType(arg_1_1:GetType())
	arg_1_0.balance = 0
	arg_1_0.items = {}
end

local var_0_1
local var_0_2 = {}

function var_0_0.IsSingleType(arg_2_0)
	local var_2_0 = tostring(arg_2_0)
	local var_2_1 = var_0_2[var_2_0]

	if var_2_1 == nil then
		var_0_1 = var_0_1 or {
			typeof(UnityEngine.Sprite),
			typeof(UnityEngine.Texture2D),
			typeof(UnityEngine.Material),
			typeof(UnityEngine.Mesh),
			typeof(UnityEngine.AnimationClip),
			typeof(UnityEngine.RuntimeAnimatorController),
			typeof(UnityEngine.TextAsset),
			typeof(UnityEngine.Font),
			typeof(UnityEngine.ScriptableObject)
		}
		var_2_1 = false

		for iter_2_0, iter_2_1 in ipairs(var_0_1) do
			if iter_2_1:IsAssignableFrom(arg_2_0) then
				var_2_1 = true

				break
			end
		end

		var_0_2[var_2_0] = var_2_1
	end

	return var_2_1
end

function var_0_0.Enqueue(arg_3_0, arg_3_1, arg_3_2)
	arg_3_0.balance = arg_3_0.balance - 1

	if arg_3_0.isSingle then
		return
	end

	if #arg_3_0.items < arg_3_0.capacity and (arg_3_0.keep or not arg_3_2) then
		if arg_3_0.isGO then
			local var_3_0 = go(arg_3_1)

			setActive(var_3_0, false)
			var_3_0.transform:SetParent(arg_3_0.root, false)
		end

		table.insert(arg_3_0.items, arg_3_1)

		return false
	else
		var_0_0.Destroy(arg_3_1)

		return true
	end
end

function var_0_0.Dequeue(arg_4_0)
	arg_4_0.balance = arg_4_0.balance + 1

	if arg_4_0.isSingle then
		return arg_4_0.origin
	end

	local var_4_0

	while IsNil(var_4_0) and #arg_4_0.items > 0 do
		var_4_0 = table.remove(arg_4_0.items)
	end

	if IsNil(var_4_0) then
		var_4_0 = arg_4_0:NewItem()
	elseif arg_4_0.isGO then
		setActive(go(var_4_0), true)
	end

	return var_4_0
end

function var_0_0.NewItem(arg_5_0)
	if arg_5_0.isSingle then
		return arg_5_0.origin
	end

	local var_5_0 = Object.Instantiate(arg_5_0.origin)

	if arg_5_0.isGO then
		local var_5_1 = go(var_5_0)

		var_5_1.transform:SetParent(arg_5_0.root, false)
		setActive(var_5_1, true)
	end

	return var_5_0
end

function var_0_0.AllReturned(arg_6_0)
	return arg_6_0.balance == 0 and not arg_6_0.keep
end

function var_0_0.ClearOrigin(arg_7_0)
	var_0_0.Destroy(arg_7_0.origin)

	arg_7_0.origin = nil
end

function var_0_0.ClearItems(arg_8_0)
	while #arg_8_0.items > 0 do
		Object.Destroy(table.remove(arg_8_0.items))
	end

	arg_8_0.balance = 0
end

function var_0_0.SetKeep(arg_9_0, arg_9_1)
	arg_9_0.keep = arg_9_1
end

function var_0_0.Clear(arg_10_0)
	arg_10_0:ClearOrigin()
	arg_10_0:ClearItems()
end

function var_0_0.Destroy(arg_11_0)
	if UIUtil.IsGameObject(arg_11_0) and arg_11_0.scene:IsValid() then
		Object.Destroy(arg_11_0)

		return true
	end

	return false
end

return var_0_0
