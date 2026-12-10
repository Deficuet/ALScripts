pg = pg or {}
pg.Live2DMgr = singletonClass("Live2DMgr")

local var_0_0 = pg.Live2DMgr

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0)
	arg_2_0.loadingDic = {}
	arg_2_0.nameList = {}
end

function var_0_0.GetLive2DModelAsync(arg_3_0, arg_3_1, arg_3_2)
	table.insert(arg_3_0.nameList, arg_3_1)

	local var_3_0 = #arg_3_0.nameList

	arg_3_0.loadingDic[var_3_0] = arg_3_0:GetLoader():GetLive2D(arg_3_1, true, arg_3_2)

	return var_3_0
end

function var_0_0.StopLoadingLive2d(arg_4_0, arg_4_1)
	assert(arg_4_0.nameList[arg_4_1])

	if arg_4_0.loadingDic[arg_4_1] then
		arg_4_0:GetLoader():CancelRequest(arg_4_0.loadingDic[arg_4_1])

		arg_4_0.loadingDic[arg_4_1] = nil
	end
end
