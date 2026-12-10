local var_0_0 = class("LevelCellView")

function var_0_0.Ctor(arg_1_0)
	arg_1_0.go = nil
	arg_1_0.tf = nil
	arg_1_0.orderTable = {}
end

function var_0_0.SetActive(arg_2_0, arg_2_1)
	setActive(arg_2_0.go, arg_2_1)
end

function var_0_0.GetOrder(arg_3_0)
	return ChapterConst.CellPriorityNone
end

function var_0_0.GetLoader(arg_4_0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("level", AutoLoader)
end

function var_0_0.ClearLoader(arg_5_0)
	arg_5_0:GetLoader():RemoveInst(arg_5_0.tf)
end

function var_0_0.GetLine(arg_6_0)
	return arg_6_0.line
end

function var_0_0.SetLine(arg_7_0, arg_7_1)
	arg_7_0.line = {
		row = arg_7_1.row,
		column = arg_7_1.column
	}
end

function var_0_0.OverrideCanvas(arg_8_0)
	pg.ViewUtils.SetLayer(tf(arg_8_0.go), Layer.UI)

	arg_8_0.canvas = GetOrAddComponent(arg_8_0.go, typeof(Canvas))
	arg_8_0.canvas.overrideSorting = true
end

function var_0_0.ResetCanvasOrder(arg_9_0)
	if not arg_9_0.canvas then
		return
	end

	local var_9_0 = arg_9_0.line.row * ChapterConst.PriorityPerRow + arg_9_0:GetOrder()

	pg.ViewUtils.SetSortingOrder(arg_9_0.tf, var_9_0)
	arg_9_0:OnCanvasUpDate()
end

function var_0_0.OnCanvasUpDate(arg_10_0)
	return
end

function var_0_0.GetCurrentOrder(arg_11_0)
	return arg_11_0.line.row * ChapterConst.PriorityPerRow + arg_11_0:GetOrder()
end

function var_0_0.AddCanvasOrder(arg_12_0, arg_12_1, arg_12_2)
	arg_12_1 = tf(arg_12_1)

	local var_12_0 = arg_12_1:GetComponents(typeof(Renderer)):ToTable()

	for iter_12_0, iter_12_1 in ipairs(var_12_0) do
		iter_12_1.sortingOrder = (arg_12_0.orderTable[iter_12_1] or 0) + arg_12_2
	end

	local var_12_1 = arg_12_1:GetComponent(typeof(Canvas))

	if var_12_1 then
		var_12_1.sortingOrder = (arg_12_0.orderTable[var_12_1] or 0) + arg_12_2
	end

	for iter_12_2 = 0, arg_12_1.childCount - 1 do
		arg_12_0:AddCanvasOrder(arg_12_1:GetChild(iter_12_2), arg_12_2)
	end
end

function var_0_0.RecordCanvasOrder(arg_13_0, arg_13_1)
	arg_13_1 = tf(arg_13_1)

	local var_13_0 = arg_13_1:GetComponents(typeof(Renderer)):ToTable()

	for iter_13_0, iter_13_1 in ipairs(var_13_0) do
		arg_13_0.orderTable[iter_13_1] = iter_13_1.sortingOrder
	end

	local var_13_1 = arg_13_1:GetComponent(typeof(Canvas))

	if var_13_1 then
		arg_13_0.orderTable[var_13_1] = var_13_1.sortingOrder
	end

	for iter_13_2 = 0, arg_13_1.childCount - 1 do
		arg_13_0:RecordCanvasOrder(arg_13_1:GetChild(iter_13_2))
	end
end

function var_0_0.RefreshLinePosition(arg_14_0, arg_14_1, arg_14_2)
	if arg_14_2 then
		arg_14_0:SetLine(arg_14_2)
		arg_14_0:ResetCanvasOrder()
	end

	arg_14_0.tf.anchoredPosition = arg_14_1.theme:GetLinePosition(arg_14_0.line.row, arg_14_0.line.column)
end

function var_0_0.Clear(arg_15_0)
	for iter_15_0, iter_15_1 in pairs(arg_15_0.orderTable) do
		if not IsNil(iter_15_0) then
			iter_15_0.sortingOrder = iter_15_1
		end
	end

	table.clear(arg_15_0.orderTable)
	arg_15_0:ClearLoader()
end

return var_0_0
