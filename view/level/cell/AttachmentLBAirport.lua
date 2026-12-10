local var_0_0 = class("AttachmentLBAirport", import("view.level.cell.StaticCellView"))

var_0_0.StateOutControl = 1
var_0_0.StateUnderControl = 2

function var_0_0.GetOrder(arg_1_0)
	return ChapterConst.CellPriorityAttachment
end

function var_0_0.Update(arg_2_0)
	local var_2_0 = arg_2_0.extraFlagList

	if IsNil(arg_2_0.go) then
		arg_2_0:PrepareBase("airport")
	end

	if table.contains(var_2_0, ChapterConst.StatusAirportOutControl) and arg_2_0.state ~= var_0_0.StateOutControl then
		arg_2_0.state = var_0_0.StateOutControl

		if arg_2_0.requestDead then
			arg_2_0:GetLoader():CancelRequest(arg_2_0.requestDead)

			arg_2_0.requestDead = nil
		end

		if arg_2_0.requestEnemy then
			arg_2_0:GetLoader():CancelRequest(arg_2_0.requestEnemy)

			arg_2_0.requestEnemy = nil
		end

		arg_2_0.requestEnemy = arg_2_0:GetLoader():GetPrefab("chapter/dexiv3_2x2_2", "dexiv3_2x2_2", true, function(arg_3_0)
			if arg_2_0.requestDead then
				arg_2_0:GetLoader():CancelRequest(arg_2_0.requestDead)

				arg_2_0.requestDead = nil
			end

			setParent(arg_3_0, arg_2_0.tf)
		end)
	elseif table.contains(var_2_0, ChapterConst.StatusAirportUnderControl) and arg_2_0.state ~= var_0_0.StateUnderControl then
		arg_2_0.state = var_0_0.StateUnderControl

		if arg_2_0.requestDead then
			arg_2_0:GetLoader():CancelRequest(arg_2_0.requestDead)

			arg_2_0.requestDead = nil
		end

		if arg_2_0.requestEnemy then
			arg_2_0:GetLoader():CancelRequest(arg_2_0.requestEnemy)

			arg_2_0.requestEnemy = nil
		end

		arg_2_0.requestDead = arg_2_0:GetLoader():GetPrefab("chapter/dexiv3_2x2_1", "dexiv3_2x2_1", true, function(arg_4_0)
			if arg_2_0.requestEnemy then
				arg_2_0:GetLoader():CancelRequest(arg_2_0.requestEnemy)

				arg_2_0.requestEnemy = nil
			end

			setParent(arg_4_0, arg_2_0.tf)
		end)
	end
end

return var_0_0
