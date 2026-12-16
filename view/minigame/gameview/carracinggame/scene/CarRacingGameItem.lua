local var_0_0 = class("CarRacingGameItem")

var_0_0.State = {
	normal = 1,
	hit = 2
}

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0.id = arg_1_1
	arg_1_0.config = CarRacingGameConst.OBSTACLE_CONFIG[arg_1_1]
	arg_1_0.stopTime = arg_1_0.config.obstacle_car_stop
	arg_1_0.tf = tf(instantiate(go(arg_1_2:GetItemTpl(arg_1_1))))
	arg_1_0.spine = arg_1_0.tf:Find("spine")
	arg_1_0._onClick = arg_1_3

	onButton(nil, arg_1_0.spine, function()
		if not arg_1_0._disposed and arg_1_0.state == var_0_0.State.normal and arg_1_0._onClick then
			arg_1_0._onClick(arg_1_0)
		end
	end, SFX_CONFIRM)
	arg_1_0:SetState(var_0_0.State.normal)
	setActive(arg_1_0.tf, true)
end

function var_0_0.getConfig(arg_3_0, arg_3_1)
	return arg_3_0.config[arg_3_1]
end

function var_0_0.SetParent(arg_4_0, arg_4_1)
	setParent(arg_4_0.tf, arg_4_1)
end

function var_0_0.SetPosition(arg_5_0, arg_5_1)
	arg_5_0.pos = arg_5_1

	setAnchoredPosition(arg_5_0.tf, {
		y = 0,
		x = arg_5_1
	})
end

function var_0_0.SetState(arg_6_0, arg_6_1)
	arg_6_0.state = arg_6_1
end

function var_0_0.GetState(arg_7_0)
	return arg_7_0.state
end

function var_0_0.GetID(arg_8_0)
	return arg_8_0.id
end

function var_0_0.GetPosition(arg_9_0)
	return arg_9_0.tf.anchoredPosition
end

function var_0_0.GetDistance(arg_10_0)
	return arg_10_0.pos
end

function var_0_0.GetStopTime(arg_11_0)
	return arg_11_0.stopTime
end

function var_0_0.GetCarHitAction(arg_12_0)
	return arg_12_0.config.obstacle_car_action or "pia"
end

function var_0_0.Dispose(arg_13_0)
	if arg_13_0._disposed then
		return
	end

	arg_13_0._disposed = true
	arg_13_0._onClick = nil

	removeOnButton(arg_13_0.tf)
	destroy(arg_13_0.tf)
end

return var_0_0
