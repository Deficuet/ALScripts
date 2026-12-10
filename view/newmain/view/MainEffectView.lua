local var_0_0 = class("MainEffectView")

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0.tr = arg_1_1
	arg_1_0.loading = false
	arg_1_0.caches = {}
end

function var_0_0.GetEffect(arg_2_0, arg_2_1)
	if arg_2_1.propose then
		return "jiehuntexiao"
	end

	return nil
end

function var_0_0.Init(arg_3_0, arg_3_1)
	local var_3_0 = arg_3_0:GetEffect(arg_3_1)

	arg_3_0:Load(var_3_0)
end

function var_0_0.Refresh(arg_4_0, arg_4_1)
	local var_4_0 = arg_4_0:GetEffect(arg_4_1)

	if var_4_0 and arg_4_0.loading then
		arg_4_0:SetDirty(var_4_0)

		return
	end

	arg_4_0:Load(var_4_0)
end

function var_0_0.Load(arg_5_0, arg_5_1)
	if arg_5_0.effectName and not arg_5_1 then
		arg_5_0:Clear()

		return
	end

	if not arg_5_1 or arg_5_1 == arg_5_0.effectName then
		return
	end

	arg_5_0:Clear()

	arg_5_0.loading = true

	arg_5_0:LoadEffect(arg_5_1, function(arg_6_0)
		arg_5_0.loading = false
		arg_6_0.transform.localPosition = Vector3.zero
		arg_6_0.transform.localScale = Vector3.one
		arg_5_0.effectGo = arg_6_0
		arg_5_0.effectName = arg_5_1
	end)

	arg_5_0.dirty = nil
end

function var_0_0.LoadEffect(arg_7_0, arg_7_1, arg_7_2)
	if arg_7_0.caches[arg_7_1] then
		local var_7_0 = arg_7_0.caches[arg_7_1]

		setActive(var_7_0, true)
		arg_7_2(var_7_0)
	else
		LoadAnyAsync("Effect/" .. arg_7_1, "", nil, function(arg_8_0)
			if arg_7_0.exited then
				return
			end

			if arg_7_0:IsDirty() then
				arg_7_0:Load(arg_7_0.dirty)

				return
			end

			setParent(arg_8_0, arg_7_0.tr)

			arg_7_0.caches[arg_7_1] = arg_8_0

			arg_7_2(arg_8_0)
		end)
	end
end

function var_0_0.SetDirty(arg_9_0, arg_9_1)
	arg_9_0.dirty = arg_9_1
end

function var_0_0.IsDirty(arg_10_0)
	return arg_10_0.dirty ~= nil
end

function var_0_0.Clear(arg_11_0)
	if arg_11_0.effectGo then
		setActive(arg_11_0.effectGo, false)

		arg_11_0.effectGo = nil
	end

	arg_11_0.effectName = nil
	arg_11_0.loading = nil
end

function var_0_0.Dispose(arg_12_0)
	arg_12_0:Clear()

	for iter_12_0, iter_12_1 in pairs(arg_12_0.caches) do
		Object.Destroy(iter_12_1)
	end

	arg_12_0.caches = nil
	arg_12_0.exited = true
	arg_12_0.dirty = nil
end

return var_0_0
