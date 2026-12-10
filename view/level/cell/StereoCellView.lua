local var_0_0 = class("StereoCellView", import("view.level.cell.LevelCellView"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	var_0_0.super.Ctor(arg_1_0)

	arg_1_0.assetName = nil
	arg_1_0.line = {
		row = arg_1_1,
		column = arg_1_2
	}
	arg_1_0.buffer = FuncBuffer.New()
end

function var_0_0.UpdateGO(arg_2_0, arg_2_1, arg_2_2)
	if arg_2_0.request and arg_2_0.requestName == arg_2_0.assetName then
		return
	end

	if arg_2_0.request then
		arg_2_0:GetLoader():CancelRequest(arg_2_0.request)

		arg_2_0.request = nil
	end

	arg_2_0.buffer:Clear()
	arg_2_0.buffer:SetNotifier(nil)

	arg_2_0.requestName = arg_2_0.assetName
	arg_2_0.request = arg_2_0:GetLoader():GetPrefab(arg_2_1, arg_2_2, true, function(arg_3_0)
		arg_2_0.go = arg_3_0
		arg_2_0.tf = arg_2_0.go.transform

		arg_2_0:OnLoaded(arg_3_0)
		arg_2_0.buffer:SetNotifier(arg_2_0)
		arg_2_0.buffer:ExcuteAll()
		arg_2_0:OverrideCanvas()
		arg_2_0:ResetCanvasOrder()
	end)
end

function var_0_0.OnLoaded(arg_4_0, arg_4_1)
	return
end

return var_0_0
