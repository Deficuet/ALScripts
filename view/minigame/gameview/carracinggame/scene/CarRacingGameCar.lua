local var_0_0 = class("CarRacingGameCar")

var_0_0.State = CarRacingGameConst.CAR_CONDITION

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3, arg_1_4, arg_1_5)
	arg_1_0.id = arg_1_2
	arg_1_0.tf = arg_1_1
	arg_1_0.runningData = arg_1_3
	arg_1_0.car_arrow = arg_1_1:Find("car_arrow")
	arg_1_0.goBtn = arg_1_0.car_arrow:Find("go")
	arg_1_0.fixBtn = arg_1_0.car_arrow:Find("fix")
	arg_1_0.spineTF = arg_1_0.tf:Find("spine")
	arg_1_0.spineAnimUI = GetComponent(arg_1_0.spineTF, "SpineAnimUI")
	arg_1_0.playingAction = nil
	arg_1_0.lunzi = arg_1_0.tf:Find("lunzi")
	arg_1_0.weibu = arg_1_0.tf:Find("weibu")
	arg_1_0._buttons = {
		arg_1_0.goBtn,
		arg_1_0.fixBtn
	}
	arg_1_0._onClick = arg_1_4
	arg_1_0.config = CarRacingGameConst.CAR_CONFIG[arg_1_2]
	arg_1_0.speed = arg_1_0.config.car_speed_normal
	arg_1_0.upSpeed = arg_1_0.config.car_speed_up

	for iter_1_0, iter_1_1 in ipairs(arg_1_0._buttons) do
		onButton(nil, iter_1_1, function()
			if arg_1_0._onClick then
				arg_1_0._onClick(arg_1_0)
			end
		end, SFX_CONFIRM)
	end

	arg_1_0.firstClickTime = 0
	arg_1_0.NeedClickTime = 0
	arg_1_0.state = nil
	arg_1_0.lunziDis = nil
	arg_1_0.stopCnt = 0

	arg_1_0:SetSartPos(arg_1_5 or arg_1_1.anchoredPosition)
end

function var_0_0.GetPosX(arg_3_0)
	return arg_3_0.tf.localPosition.x
end

function var_0_0.GetPosY(arg_4_0)
	return arg_4_0.tf.localPosition.y
end

function var_0_0.GetWeiBuPos(arg_5_0)
	return arg_5_0.weibu.localPosition
end

function var_0_0.Prepare(arg_6_0)
	arg_6_0:SetPosition(0)

	arg_6_0.firstClickTime = 0
	arg_6_0.NeedClickTime = 0
	arg_6_0.lunziDis = arg_6_0.lunzi.localPosition.x
	arg_6_0.stopCnt = 0

	setActive(arg_6_0.tf, true)
end

function var_0_0.SetFirstClickTime(arg_7_0, arg_7_1)
	arg_7_0.firstClickTime = arg_7_1
end

function var_0_0.GetFirstClickTime(arg_8_0)
	return arg_8_0.firstClickTime
end

function var_0_0.SetNeedClickTime(arg_9_0, arg_9_1)
	arg_9_0.NeedClickTime = arg_9_1
end

function var_0_0.GetNeedClickTime(arg_10_0)
	return arg_10_0.NeedClickTime
end

function var_0_0.AddStopCnt(arg_11_0)
	arg_11_0.stopCnt = arg_11_0.stopCnt + 1
end

function var_0_0.GetStopCnt(arg_12_0)
	return arg_12_0.stopCnt
end

function var_0_0.GetLunZiDis(arg_13_0)
	return arg_13_0.lunziDis
end

function var_0_0.getConfig(arg_14_0, arg_14_1)
	return arg_14_0.config[arg_14_1]
end

function var_0_0.SetParent(arg_15_0, arg_15_1)
	setParent(arg_15_0.tf, arg_15_1)
end

function var_0_0.SetState(arg_16_0, arg_16_1)
	arg_16_0.state = arg_16_1

	arg_16_0:RefreshStateUI()
end

function var_0_0.RefreshStateUI(arg_17_0)
	setActive(arg_17_0.fixBtn, arg_17_0.state == var_0_0.State.breakdown)
	setActive(arg_17_0.goBtn, arg_17_0.state == var_0_0.State.speedup)
end

function var_0_0.HideConditionUI(arg_18_0)
	setActive(arg_18_0.fixBtn, false)
	setActive(arg_18_0.goBtn, false)
end

function var_0_0.SetPosition(arg_19_0, arg_19_1)
	arg_19_0.distance = arg_19_1

	local var_19_0 = arg_19_0.startPos.x
	local var_19_1 = arg_19_0.startPos.y

	setAnchoredPosition(arg_19_0.tf, {
		x = arg_19_1 + var_19_0,
		y = var_19_1
	})
end

function var_0_0.SetSartPos(arg_20_0, arg_20_1)
	arg_20_0.startPos = {
		x = arg_20_1.x,
		y = arg_20_1.y
	}
end

function var_0_0.GetID(arg_21_0)
	return arg_21_0.id
end

function var_0_0.GetState(arg_22_0)
	return arg_22_0.state
end

function var_0_0.GetDistance(arg_23_0)
	return arg_23_0.distance
end

function var_0_0.GetPosition(arg_24_0)
	return arg_24_0.tf.anchoredPosition
end

function var_0_0.SetAction(arg_25_0, arg_25_1, arg_25_2, arg_25_3)
	arg_25_2 = arg_25_2 or 0
	arg_25_3 = arg_25_3 ~= false

	if arg_25_0.playingAction == arg_25_1 and arg_25_0.playingLoop == arg_25_3 and arg_25_3 then
		return
	end

	arg_25_0.playingAction = arg_25_1
	arg_25_0.playingLoop = arg_25_3

	local var_25_0 = arg_25_0.spineAnimUI:GetAnimationState()

	if not var_25_0 then
		arg_25_0.spineAnimUI:Start()

		var_25_0 = arg_25_0.spineAnimUI:GetAnimationState()
	end

	var_25_0:SetAnimation(arg_25_2, arg_25_1, arg_25_3)
end

function var_0_0.GetSpeed(arg_26_0)
	if arg_26_0.state == var_0_0.State.accelerate then
		return arg_26_0.upSpeed
	end

	if arg_26_0.state == var_0_0.State.normal or arg_26_0.state == var_0_0.State.speedup or arg_26_0.state == var_0_0.State.breakdown or arg_26_0.state == var_0_0.State.goline then
		return arg_26_0.speed
	end

	return 0
end

function var_0_0.IsGoLine(arg_27_0)
	return arg_27_0.state == var_0_0.State.goline
end

function var_0_0.IsFinished(arg_28_0)
	return arg_28_0.state == var_0_0.State.finish
end

function var_0_0.Clear(arg_29_0)
	arg_29_0.stopCnt = 0

	arg_29_0:SetPosition(0)
	arg_29_0:SetState(var_0_0.State.normal)
	setActive(arg_29_0.tf, false)
end

function var_0_0.Dispose(arg_30_0)
	if arg_30_0._disposed then
		return
	end

	arg_30_0:Clear()

	for iter_30_0, iter_30_1 in ipairs(arg_30_0._buttons) do
		removeOnButton(iter_30_1)
	end

	arg_30_0._buttons = {}
	arg_30_0._onClick = nil
	arg_30_0.runningData = nil
	arg_30_0._disposed = true
end

return var_0_0
