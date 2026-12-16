local var_0_0 = class("CarRacingGameBossMgr")

var_0_0.State = CarRacingGameConst.BOSS_STATE
var_0_0.CATCH_CAR = "CarRacingGameBossMgr:CATCH_CAR"
var_0_0.Action = {
	[var_0_0.State.running] = "running",
	[var_0_0.State.catch] = "catch",
	[var_0_0.State.standing] = "standing"
}

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0.road = arg_1_2:GetRoadTF()
	arg_1_0.data = arg_1_2
	arg_1_0.scene = arg_1_1
	arg_1_0._event = arg_1_3
	arg_1_0._tf, arg_1_0.startTf = arg_1_2:GetBossTplAndPos()
	arg_1_0.kill_line = arg_1_2:GetBossKilLine()
	arg_1_0.config = CarRacingGameConst.KILLER_CONFIG
	arg_1_0.spineTF = arg_1_0._tf:Find("spine")
	arg_1_0.cameraTF = arg_1_0._tf:Find("kill")
	arg_1_0.spineAnimUI = GetComponent(arg_1_0.spineTF, "SpineAnimUI")
	arg_1_0.cameraAnimUI = GetComponent(arg_1_0.cameraTF, "SpineAnimUI")
	arg_1_0.speedX = arg_1_0.config.killer_speed
	arg_1_0.stopCarTime = arg_1_0.config.killer_drag
	arg_1_0.stopSelfTime = arg_1_0.config.killer_reborn
	arg_1_0.startMoveTime = arg_1_0.config.killer_start
	arg_1_0.impactLine = arg_1_0.config.killer_line_long
	arg_1_0.walkTask = false
	arg_1_0.walktaskId = pg.activity_event_racing_chat.get_id_list_by_type[1][1]
	arg_1_0.catchtaskId = pg.activity_event_racing_chat.get_id_list_by_type[4][1]
end

function var_0_0.Prepare(arg_2_0)
	arg_2_0:Clear()
	setParent(arg_2_0._tf, arg_2_0.road)
	setParent(arg_2_0.kill_line, arg_2_0.road)
	setAnchoredPosition(arg_2_0._tf, arg_2_0.startTf.anchoredPosition)
	setAnchoredPosition(arg_2_0.kill_line, arg_2_0.startTf.anchoredPosition)
	arg_2_0.kill_line:SetSiblingIndex(0)
	arg_2_0._tf:SetSiblingIndex(1)

	arg_2_0.state = var_0_0.State.running

	arg_2_0:SetAction(var_0_0.Action[var_0_0.State.running], 0, true)

	arg_2_0.walkTask = false
end

function var_0_0.Step(arg_3_0, arg_3_1)
	if arg_3_0._disposed or not arg_3_0.state or arg_3_1 <= 0 then
		return
	end

	if arg_3_0.time < arg_3_0.startMoveTime then
		arg_3_0.time = arg_3_0.time + arg_3_1

		return
	end

	local var_3_0 = arg_3_0._tf.localPosition.x + arg_3_0.impactLine
	local var_3_1 = arg_3_0.data:GetEndPosX()
	local var_3_2 = arg_3_0.data:GetNearCar()

	if var_3_1 <= var_3_0 or var_3_2:IsFinished() then
		arg_3_0:SetAction(var_0_0.Action[var_0_0.State.standing], 0, true)

		return
	end

	setAnchoredPosition(arg_3_0.kill_line, {
		x = var_3_0,
		y = arg_3_0.kill_line.localPosition.y
	})

	if arg_3_0.state == var_0_0.State.catch then
		if arg_3_0.catchCar:GetState() == CarRacingGameCar.State.catch then
			return
		end

		arg_3_0.catchCar = nil
		arg_3_0.waitTime = arg_3_0.stopSelfTime
		arg_3_0.state = var_0_0.State.standing

		arg_3_0:SetAction(var_0_0.Action[var_0_0.State.standing], 0, true)

		return
	end

	if arg_3_0.state == var_0_0.State.standing then
		arg_3_0.waitTime = arg_3_0.waitTime - arg_3_1

		if arg_3_0.waitTime <= 0 then
			arg_3_0.state = var_0_0.State.running

			arg_3_0:SetAction(var_0_0.Action[var_0_0.State.running], 0, true)
		end

		return
	end

	if var_3_2:GetState() == CarRacingGameCar.State.catch then
		return
	end

	arg_3_0:Move(var_3_2, arg_3_1)

	local var_3_3 = arg_3_0.data:GetCarPosx(var_3_2) - arg_3_0._tf.localPosition.x

	if math.abs(var_3_3) > arg_3_0.impactLine then
		return
	end

	if arg_3_0._event(var_0_0.CATCH_CAR, {
		car = var_3_2,
		duration = arg_3_0.stopCarTime
	}) then
		arg_3_0.catchCar = var_3_2
		arg_3_0.state = var_0_0.State.catch

		arg_3_0:SetAction(var_0_0.Action[var_0_0.State.catch], 0, true)
		arg_3_0._event(CarRacingGameConst.SEND_TASK_ID, {
			id = arg_3_0.catchtaskId
		})
	else
		arg_3_0.waitTime = arg_3_0.stopSelfTime
		arg_3_0.state = var_0_0.State.standing

		arg_3_0:SetAction(var_0_0.Action[var_0_0.State.standing], 0, false)
	end
end

function var_0_0.Move(arg_4_0, arg_4_1, arg_4_2)
	local var_4_0 = arg_4_0.data:GetCarPosx(arg_4_1)
	local var_4_1 = arg_4_0.data:GetCarPosY(arg_4_1)
	local var_4_2 = arg_4_0._tf.localPosition
	local var_4_3 = var_4_0 - var_4_2.x
	local var_4_4 = var_4_1 - var_4_2.y
	local var_4_5 = math.abs(var_4_3)
	local var_4_6 = math.max(arg_4_0.speedX, 0) * arg_4_2
	local var_4_7

	if var_4_5 > 0 then
		var_4_7 = math.min(var_4_6 / var_4_5, 1)
	elseif math.abs(var_4_4) > 0 then
		var_4_7 = math.min(var_4_6 / math.abs(var_4_4), 1)
	else
		return
	end

	if arg_4_0.walkTask == false and var_4_2.x - arg_4_0.startTf.localPosition.x > CarRacingGameConst.KILLLER_MOVE_TALK_DISTANCE then
		arg_4_0.walkTask = true

		arg_4_0._event(CarRacingGameConst.SEND_TASK_ID, {
			id = arg_4_0.walktaskId
		})
	end

	setAnchoredPosition(arg_4_0._tf, {
		x = var_4_2.x + var_4_3 * var_4_7,
		y = var_4_2.y + var_4_4 * var_4_7
	})
end

function var_0_0.SetAction(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	arg_5_2 = arg_5_2 or 0
	arg_5_3 = arg_5_3 ~= false

	if arg_5_0.playingAction == arg_5_1 and arg_5_0.playingLoop == arg_5_3 and arg_5_3 then
		return
	end

	arg_5_0.playingAction = arg_5_1
	arg_5_0.playingLoop = arg_5_3

	if arg_5_1 == "catch" then
		arg_5_0.cameraAnimUI:SetAction("flash", 0)
	else
		arg_5_0.cameraAnimUI:SetAction("normal", 0)
	end

	local var_5_0 = arg_5_0.spineAnimUI:GetAnimationState()

	if not var_5_0 then
		arg_5_0.spineAnimUI:Start()

		var_5_0 = arg_5_0.spineAnimUI:GetAnimationState()
	end

	var_5_0:SetAnimation(arg_5_2, arg_5_1, arg_5_3)
end

function var_0_0.Clear(arg_6_0)
	arg_6_0.state = nil
	arg_6_0.time = 0
	arg_6_0.waitTime = 0
	arg_6_0.catchCar = nil
	arg_6_0.playingAction = nil
	arg_6_0.playingLoop = nil
end

function var_0_0.Dispose(arg_7_0)
	if arg_7_0._disposed then
		return
	end

	arg_7_0:Clear()

	arg_7_0._event = nil
	arg_7_0.data = nil
	arg_7_0.scene = nil
	arg_7_0._disposed = true
end

return var_0_0
