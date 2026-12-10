local var_0_0 = class("CourtYardAgent")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	setmetatable(arg_2_0, {
		__index = function(arg_3_0, arg_3_1)
			local var_3_0 = rawget(arg_3_0, "class")

			return var_3_0[arg_3_1] and var_3_0[arg_3_1] or arg_2_1[arg_3_1]
		end
	})
end

function var_0_0.Dispose(arg_4_0)
	return
end

return var_0_0
