local var_0_0 = class("AsyncExcutionRequestPackage")

function var_0_0.Resume(arg_1_0)
	arg_1_0.suspended = nil

	if arg_1_0.ready then
		if arg_1_0.resume then
			local var_1_0 = arg_1_0.resume

			arg_1_0.resume = nil

			arg_1_0:Excute(unpack(var_1_0.params, var_1_0.paramLength))
		else
			arg_1_0:Excute()
		end
	end
end

function var_0_0.Suspend(arg_2_0)
	arg_2_0.suspended = true
end

function var_0_0.Ctor(arg_3_0, arg_3_1)
	arg_3_0.ready = true
	arg_3_0.funcs = arg_3_1
	arg_3_0.suspended = nil
	arg_3_0.resume = nil
end

function var_0_0.Insert(arg_4_0, arg_4_1)
	table.insert(arg_4_0.funcs, arg_4_1)
end

function var_0_0.Excute(arg_5_0, ...)
	assert(arg_5_0.ready)

	if not arg_5_0.ready then
		return
	end

	local var_5_0

	local function var_5_1(...)
		if arg_5_0.stopped then
			return
		end

		if arg_5_0.suspended or not arg_5_0.funcs or not (#arg_5_0.funcs > 0) then
			arg_5_0.resume = {
				params = {
					...
				},
				paramLength = select("#", ...)
			}
			arg_5_0.ready = true

			return
		end

		arg_5_0.ready = nil

		table.remove(arg_5_0.funcs, 1)(var_5_1, ...)
	end

	var_5_1(...)
end

return var_0_0
