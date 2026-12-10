local var_0_0 = class("ShopMeshPainting")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0._painting = arg_2_1
end

function var_0_0.Load(arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	arg_3_0:GetLoader():GetPaintingPrefab({
		arg_3_0._painting,
		arg_3_1,
		arg_3_2 or "chuanwu",
		nil,
		"shoppainting/"
	}, false, arg_3_3)
end

function var_0_0.Action(arg_4_0, arg_4_1)
	return
end

function var_0_0.UnLoad(arg_5_0, arg_5_1)
	arg_5_0:GetLoader():RemoveInst(arg_5_0._painting)
end

return var_0_0
