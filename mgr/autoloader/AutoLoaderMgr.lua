local var_0_0 = singletonClass("AutoLoaderMgr")

pg = pg or {}
pg.AutoLoaderMgr = var_0_0

function var_0_0.Ctor(arg_1_0)
	arg_1_0.loaderDic = {}
end

function var_0_0.Init(arg_2_0, arg_2_1)
	print("initializing autoLoader manager...")

	arg_2_0.baseAutoLoader = arg_2_0:GetAutoLoader("base")

	existCall(arg_2_1)
end

function var_0_0.GetAutoLoader(arg_3_0, arg_3_1, arg_3_2)
	if not arg_3_1 or not arg_3_0.loaderDic[arg_3_1] then
		arg_3_2 = arg_3_2 or AutoLoader

		local var_3_0 = arg_3_2.New()

		arg_3_1 = arg_3_1 or tostring(var_3_0)
		arg_3_0.loaderDic[arg_3_1] = var_3_0
	end

	return arg_3_0.loaderDic[arg_3_1]
end

function var_0_0.ReleaseAutoLoader(arg_4_0, arg_4_1)
	if not arg_4_0.loaderDic[arg_4_1] then
		return
	end

	arg_4_0.loaderDic[arg_4_1]:Clear()

	arg_4_0.loaderDic[arg_4_1] = nil
end

function var_0_0.GetBaseLoader(arg_5_0)
	return arg_5_0.baseAutoLoader
end

function var_0_0.Dispose(arg_6_0)
	for iter_6_0, iter_6_1 in pairs(arg_6_0.loaderDic) do
		iter_6_1:Clear()
	end

	arg_6_0.loaderDic = nil

	arg_6_0.baseAutoLoader:Clear()

	arg_6_0.baseAutoLoader = nil
end

return var_0_0
