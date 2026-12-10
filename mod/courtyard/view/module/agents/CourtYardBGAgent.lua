local var_0_0 = class("CourtYardBGAgent", import(".CourtYardAgent"))

function var_0_0.Ctor(arg_1_0, arg_1_1)
	var_0_0.super.Ctor(arg_1_0, arg_1_1)

	arg_1_0.prefab = nil
end

function var_0_0.Switch(arg_2_0, arg_2_1, arg_2_2)
	if not arg_2_2 then
		return
	end

	local var_2_0 = arg_2_0.prefab and arg_2_0.prefab.name or ""

	if arg_2_1 and var_2_0 ~= arg_2_2 then
		arg_2_0:LoadBG(arg_2_2)
	elseif arg_2_1 and var_2_0 == arg_2_2 then
		-- block empty
	elseif not arg_2_1 and var_2_0 == arg_2_2 then
		arg_2_0:Clear()
	else
		assert(false)
	end
end

function var_0_0.LoadBG(arg_3_0, arg_3_1)
	assert(not arg_3_0.request)

	arg_3_0.request = arg_3_0:GetLoader():GetPrefab("BackyardBG/" .. arg_3_1, arg_3_1, true, function(arg_4_0)
		arg_4_0.name = arg_3_1

		setParent(arg_4_0, arg_3_0._tf)
		arg_4_0.transform:SetAsFirstSibling()
		setActive(arg_4_0, true)

		arg_3_0.prefab = arg_4_0
	end)
end

function var_0_0.Clear(arg_5_0)
	if arg_5_0.request then
		arg_5_0:GetLoader():CancelRequest(arg_5_0.request)

		arg_5_0.request = nil
	end

	arg_5_0.prefab = nil
end

function var_0_0.ClearByName(arg_6_0, arg_6_1)
	if arg_6_0.prefab and arg_6_0.prefab.name == arg_6_1 then
		arg_6_0:Clear()
	end
end

function var_0_0.Dispose(arg_7_0)
	arg_7_0:Clear(true)

	arg_7_0.exited = true
end

return var_0_0
