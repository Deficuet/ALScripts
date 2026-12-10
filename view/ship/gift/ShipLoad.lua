local var_0_0 = class("ShipLoad")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	arg_2_0.meshImageList = {}
	arg_2_0.meshCallback = arg_2_1
	arg_2_0.l2dCallback = arg_2_2
	arg_2_0.spineCallback = arg_2_3
end

function var_0_0.LoadShip(arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	local var_3_0, var_3_1, var_3_2 = arg_3_0:GetShipPaintingName(arg_3_1)

	if arg_3_0.spineCallback and MainPaintingView.Live2dIsDownload(var_3_1) and checkABExist(var_3_1) then
		if arg_3_0.live2dClass then
			arg_3_0.live2dClass:Dispose()

			arg_3_0.live2dClass = nil
		end

		local var_3_3 = Live2DPainting.GenerateData(arg_3_2)

		arg_3_0.live2dClass = Live2DPainting.New(var_3_3, function(arg_4_0)
			if arg_3_0.exit == true then
				return
			end

			arg_3_0.l2dCallback(arg_4_0)
		end)
	elseif arg_3_0.l2dCallback and checkABExist(var_3_2) then
		if arg_3_0.spinePaintingClass then
			arg_3_0.spinePaintingClass:Dispose()

			arg_3_0.spinePaintingClass = nil
		end

		local var_3_4 = SpinePainting.GenerateData(arg_3_3)

		arg_3_0.spinePaintingClass = SpinePainting.New(var_3_4, function(arg_5_0)
			if arg_3_0.exit == true then
				return
			end

			arg_3_0.spineCallback(arg_5_0)
		end)
	else
		arg_3_0:LoadMeshShip(arg_3_1, arg_3_0.meshCallback)
	end
end

function var_0_0.LoadMeshShip(arg_6_0, arg_6_1, arg_6_2)
	local var_6_0 = arg_6_0:GetShipPaintingName(arg_6_1)

	arg_6_0.meshImageList[var_6_0] = arg_6_0:GetLoader():GetPainting(var_6_0, true, arg_6_2)
end

function var_0_0.ReturnPainting(arg_7_0, arg_7_1)
	local var_7_0 = arg_7_0:GetShipPaintingName(arg_7_1)

	if arg_7_0.meshImageList[var_7_0] then
		arg_7_0:GetLoader():CancelRequest(arg_7_0.meshImageList[var_7_0])

		arg_7_0.meshImageList[var_7_0] = nil
	end
end

function var_0_0.GetLive2dClass(arg_8_0)
	return arg_8_0.live2dClass
end

function var_0_0.GetSpinePaintingClass(arg_9_0)
	return arg_9_0.spinePaintingClass
end

function var_0_0.GetShipPaintingName(arg_10_0, arg_10_1)
	local var_10_0 = getProxy(BayProxy):getShipById(arg_10_1):getPainting()
	local var_10_1 = var_10_0

	if arg_10_0:IsHideMeshBg(var_10_1) then
		var_10_1 = string.format("%s_n", var_10_0)
	end

	local var_10_2 = HXSet.autoHxShiftPath(var_10_1)
	local var_10_3 = HXSet.autoHxShiftPath(string.format("spinepainting/%s", var_10_2))
	local var_10_4 = HXSet.autoHxShiftPath(string.format("live2d/%s", var_10_2))

	return var_10_2, var_10_4, var_10_3
end

function var_0_0.IsHideMeshBg(arg_11_0, arg_11_1)
	return checkABExist(string.format("painting/%s_n", arg_11_1)) and PlayerPrefs.GetInt(string.format("paint_hide_other_obj_%s", arg_11_1), 0) ~= 0
end

function var_0_0.ClearShip(arg_12_0)
	for iter_12_0, iter_12_1 in pairs(arg_12_0.meshImageList) do
		arg_12_0:GetLoader():CancelRequest(iter_12_1)
	end

	arg_12_0.meshImageList = {}

	if arg_12_0.live2dClass then
		arg_12_0.live2dClass:Dispose()

		arg_12_0.live2dClass = nil
	end

	if arg_12_0.spinePaintingClass then
		arg_12_0.spinePaintingClass:Dispose()

		arg_12_0.spinePaintingClass = nil
	end
end

function var_0_0.Dispose(arg_13_0)
	arg_13_0.exit = true

	arg_13_0:ClearShip()
end

return var_0_0
