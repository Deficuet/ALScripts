local var_0_0 = class("CarRacingGameRoad")

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4)
	arg_1_0.id = arg_1_2
	arg_1_0.tf = arg_1_1
	arg_1_0.tfbg = arg_1_4
	arg_1_0.car = nil
	arg_1_0.progress = arg_1_0.tfbg:Find("progress")
	arg_1_0.item = arg_1_0.tf:Find("item")
	arg_1_0.carStartPos = arg_1_0.tf:Find("carStartPos")
	arg_1_0.target = arg_1_3

	setSizeDelta(arg_1_0.progress, {
		x = arg_1_3
	})
	setSlider(arg_1_0.progress, 0, arg_1_0.target, 0)
end

function var_0_0.GetRoadId(arg_2_0)
	return arg_2_0.id
end

function var_0_0.GetRoadTF(arg_3_0)
	return arg_3_0.tf
end

function var_0_0.GetRoadPos(arg_4_0)
	return arg_4_0.tf.localPosition
end

function var_0_0.GetCarStartPos(arg_5_0)
	return arg_5_0.carStartPos.localPosition
end

function var_0_0.SetRoadCar(arg_6_0, arg_6_1)
	arg_6_0.car = arg_6_1
end

function var_0_0.GetItemTF(arg_7_0)
	return arg_7_0.item
end

function var_0_0.GetCarItemDistance(arg_8_0)
	return arg_8_0.car:GetPosX() + arg_8_0.car:GetLunZiDis() - arg_8_0.item.localPosition.x
end

function var_0_0.GetCarWeiBuDistance(arg_9_0)
	return arg_9_0.car:GetPosX() + arg_9_0.car:GetWeiBuPos().x + arg_9_0.tf.localPosition.x
end

function var_0_0.SetDistance(arg_10_0)
	if arg_10_0.car == nil then
		return
	end

	local var_10_0 = arg_10_0.car:GetPosX() + arg_10_0.car:GetLunZiDis()
	local var_10_1 = math.max(0, var_10_0)

	setSlider(arg_10_0.progress, 0, arg_10_0.target, var_10_1)
end

function var_0_0.Clear(arg_11_0)
	arg_11_0:SetDistance()
end

return var_0_0
