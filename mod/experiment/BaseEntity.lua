local var_0_0 = class("BaseEntity", import(".BaseDispatcher"))

var_0_0.Fields = {}
var_0_0.Listeners = {}

local var_0_1 = {
	__index = function(arg_1_0, arg_1_1)
		local var_1_0 = rawget(arg_1_0, "class")
		local var_1_1 = rawget(arg_1_0, "fields")[arg_1_1]

		if var_1_1 ~= nil then
			return var_1_1
		end

		local var_1_2 = rawget(arg_1_0, arg_1_1)

		if var_1_2 ~= nil then
			return var_1_2
		end

		return var_1_0[arg_1_1]
	end,
	__newindex = function(arg_2_0, arg_2_1, arg_2_2)
		local var_2_0 = rawget(arg_2_0, "fields")
		local var_2_1 = rawget(arg_2_0, "class")

		while var_2_1 ~= nil and var_2_1 ~= var_0_0 do
			if var_2_1.Fields[arg_2_1] ~= nil then
				assert(type(arg_2_2) == "nil" or type(arg_2_2) == var_2_1.Fields[arg_2_1], "Field type mismatch: " .. var_2_1.__cname .. "." .. arg_2_1)

				var_2_0[arg_2_1] = arg_2_2

				return
			end

			var_2_1 = var_2_1.super
		end

		assert(false, "Field miss: " .. rawget(arg_2_0, "class").__cname .. "." .. arg_2_1)
	end
}

function var_0_0.GetLoader(arg_3_0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("world", AutoLoader)
end

function var_0_0.Ctor(arg_4_0, ...)
	var_0_0.super.Ctor(arg_4_0)

	local var_4_0 = {}

	rawset(arg_4_0, "fields", var_4_0)

	local var_4_1 = arg_4_0.class

	while var_4_1 ~= nil and var_4_1 ~= var_0_0 do
		for iter_4_0, iter_4_1 in pairs(var_4_1.Listeners) do
			assert(var_4_1.Fields[iter_4_0] == nil, "Repeated field: " .. var_4_1.__cname .. "." .. iter_4_0)

			local var_4_2 = var_4_1[iter_4_1]

			var_4_0[iter_4_0] = var_4_0[iter_4_0] or function(...)
				var_4_2(arg_4_0, ...)
			end
		end

		var_4_1 = var_4_1.super
	end

	setmetatable(arg_4_0, var_0_1)
	arg_4_0:Build(...)
end

function var_0_0.Build(arg_6_0)
	return
end

function var_0_0.Dispose(arg_7_0)
	arg_7_0:Clear()
end

function var_0_0.Clear(arg_8_0)
	var_0_0.super.ClearListeners(arg_8_0)

	local var_8_0 = rawget(arg_8_0, "class")
	local var_8_1 = rawget(arg_8_0, "fields")

	while var_8_0 ~= nil and var_8_0 ~= var_0_0 do
		for iter_8_0, iter_8_1 in pairs(var_8_0.Fields) do
			var_8_1[iter_8_0] = nil
		end

		var_8_0 = var_8_0.super
	end
end

function var_0_0.Clone(arg_9_0)
	return var_0_0.Clone_Copy(arg_9_0, {})
end

function var_0_0.Clone_Copy(arg_10_0, arg_10_1)
	if type(arg_10_0) ~= "table" then
		return arg_10_0
	elseif arg_10_1[arg_10_0] then
		return arg_10_1[arg_10_0]
	end

	if type(arg_10_0) == "table" and instanceof(arg_10_0, var_0_0) then
		local var_10_0 = rawget(arg_10_0, "class")
		local var_10_1 = var_10_0.New()

		arg_10_1[arg_10_0] = var_10_1

		local var_10_2 = rawget(arg_10_0, "fields")

		while var_10_0 ~= nil and var_10_0 ~= var_0_0 do
			for iter_10_0, iter_10_1 in pairs(var_10_0.Fields) do
				var_10_1[iter_10_0] = var_0_0.Clone_Copy(var_10_2[iter_10_0], arg_10_1)
			end

			var_10_0 = var_10_0.super
		end

		return var_10_1
	else
		local var_10_3 = {}

		arg_10_1[arg_10_0] = var_10_3

		local var_10_4 = type(arg_10_0) == "table" and arg_10_0.__ctype == 2

		for iter_10_2, iter_10_3 in pairs(arg_10_0) do
			if var_10_4 and iter_10_2 == "class" then
				var_10_3[iter_10_2] = iter_10_3
			else
				var_10_3[var_0_0.Clone_Copy(iter_10_2, arg_10_1)] = var_0_0.Clone_Copy(iter_10_3, arg_10_1)
			end
		end

		return setmetatable(var_10_3, getmetatable(arg_10_0))
	end
end

function var_0_0.Trans(arg_11_0, arg_11_1)
	assert(superof(arg_11_1, var_0_0), "class error: without super of BaseEntity")

	local var_11_0 = arg_11_1.New()
	local var_11_1 = rawget(arg_11_0, "fields")

	while arg_11_1 ~= nil and arg_11_1 ~= var_0_0 do
		for iter_11_0, iter_11_1 in pairs(arg_11_1.Fields) do
			var_11_0[iter_11_0] = var_11_1[iter_11_0]
		end

		arg_11_1 = arg_11_1.super
	end

	return var_11_0
end

return var_0_0
