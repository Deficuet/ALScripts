local var_0_0 = class("CarRacingGameCameraMgr")
local var_0_1
local var_0_2
local var_0_3 = 1

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0._tf = arg_1_1:Find("sceneContainer")
	arg_1_0._data = arg_1_2
	arg_1_0._event = arg_1_3

	local var_1_0 = arg_1_2:GetRoadList()[1]:GetRoadPos().x

	arg_1_0.content_width = arg_1_2:GetRoadLen() + var_1_0 + CarRacingGameConst.CAMERA_PIANYI_WIDTH
end

function var_0_0.Prepare(arg_2_0)
	local var_2_0 = pg.UIMgr.GetInstance().uiCamera.transform:Find("Canvas"):GetComponent(typeof(RectTransform)).rect.width / 2
	local var_2_1 = var_2_0 - arg_2_0.content_width
	local var_2_2 = math.max(CarRacingGameConst.NORMAL_WIDTH - var_2_0, 0)

	var_0_1 = {
		var_2_1,
		var_2_2
	}
	var_0_2 = {
		0,
		0
	}
	arg_2_0.listener = GetOrAddComponent(arg_2_0._tf, typeof(EventTriggerListener))
	arg_2_0.velocityXSmoothing = Vector2(0, 0)
	arg_2_0.offsetPosition = arg_2_0._tf.anchoredPosition
	arg_2_0.viewportWidth = var_2_0 * 2
	arg_2_0._wasAuto = false
	arg_2_0._autoTransitionStart = nil
	arg_2_0._autoTransitionElapsed = 0
	arg_2_0._followScreenX = nil

	arg_2_0.listener:AddBeginDragFunc(function(arg_3_0, arg_3_1)
		if PlayerPrefs.GetInt(CarRacingGameConst.SET_CAMERA_AUTO) == 1 then
			return
		end

		arg_2_0.prevPosition = arg_3_1.position
		arg_2_0.scenePosition = arg_2_0._tf.anchoredPosition
		arg_2_0.velocityXSmoothing = Vector2(0, 0)
		arg_2_0.offsetPosition = arg_2_0._tf.anchoredPosition
	end)
	arg_2_0.listener:AddDragFunc(function(arg_4_0, arg_4_1)
		if PlayerPrefs.GetInt(CarRacingGameConst.SET_CAMERA_AUTO) == 1 then
			return
		end

		arg_2_0.offsetPosition.x = arg_4_1.position.x - arg_2_0.prevPosition.x + arg_2_0.scenePosition.x
		arg_2_0.offsetPosition.y = arg_4_1.position.y - arg_2_0.prevPosition.y + arg_2_0.scenePosition.y
		arg_2_0.offsetPosition.x = arg_2_0.offsetPosition.x > var_0_1[2] and var_0_1[2] or arg_2_0.offsetPosition.x
		arg_2_0.offsetPosition.x = arg_2_0.offsetPosition.x < var_0_1[1] and var_0_1[1] or arg_2_0.offsetPosition.x
		arg_2_0.offsetPosition.y = arg_2_0.offsetPosition.y > var_0_2[2] and var_0_2[2] or arg_2_0.offsetPosition.y
		arg_2_0.offsetPosition.y = arg_2_0.offsetPosition.y < var_0_2[1] and var_0_2[1] or arg_2_0.offsetPosition.y
	end)
end

function var_0_0.Step(arg_5_0)
	local var_5_0 = PlayerPrefs.GetInt(CarRacingGameConst.SET_CAMERA_AUTO) == 1
	local var_5_1 = var_5_0 and not arg_5_0._wasAuto
	local var_5_2 = arg_5_0._tf.anchoredPosition

	if var_5_0 then
		local var_5_3 = arg_5_0._data:GetFarCar()
		local var_5_4 = arg_5_0._data:GetNearCar()
		local var_5_5 = arg_5_0._data:GetCarPosx(var_5_3)
		local var_5_6 = arg_5_0._data:GetCarPosx(var_5_4)
		local var_5_7 = CarRacingGameConst.CAMERA_AUTO_EDGE_PADDING
		local var_5_8 = math.max(0, math.min(CarRacingGameConst.CAMERA_AUTO_MAX_DISTANCE, arg_5_0.viewportWidth - var_5_7 * 2))
		local var_5_9 = arg_5_0.viewportWidth * (CarRacingGameConst.CAMERA_AUTO_FOCUS_RATIO - 0.5)
		local var_5_10

		if var_5_8 >= var_5_5 - var_5_6 then
			arg_5_0._followScreenX = nil
			var_5_10 = var_5_9 - (var_5_6 + var_5_5) / 2
		else
			if var_5_1 then
				arg_5_0._followScreenX = var_5_9 - var_5_8 / 2
			elseif not arg_5_0._followScreenX then
				arg_5_0._followScreenX = var_5_6 + var_5_2.x
			end

			var_5_10 = arg_5_0._followScreenX - var_5_6
		end

		arg_5_0.offsetPosition = Vector2(math.clamp(var_5_10, var_0_1[1], var_0_1[2]), 0)
	else
		arg_5_0._autoTransitionStart = nil
		arg_5_0._followScreenX = nil

		if arg_5_0._wasAuto then
			arg_5_0.offsetPosition = Vector2(var_5_2.x, var_5_2.y)
			arg_5_0.velocityXSmoothing = Vector2(0, 0)
		end

		arg_5_0.offsetPosition.x = math.clamp(arg_5_0.offsetPosition.x, var_0_1[1], var_0_1[2])
		arg_5_0.offsetPosition.y = math.clamp(arg_5_0.offsetPosition.y, var_0_2[1], var_0_2[2])
	end

	arg_5_0._wasAuto = var_5_0

	if var_5_1 then
		arg_5_0.velocityXSmoothing = Vector2(0, 0)
		arg_5_0._autoTransitionStart = Vector2(var_5_2.x, var_5_2.y)
		arg_5_0._autoTransitionElapsed = 0
	end

	if arg_5_0._autoTransitionStart then
		arg_5_0._autoTransitionElapsed = math.min(arg_5_0._autoTransitionElapsed + Time.deltaTime, var_0_3)

		local var_5_11 = arg_5_0._autoTransitionElapsed / var_0_3
		local var_5_12 = var_5_11 * var_5_11 * (3 - 2 * var_5_11)
		local var_5_13 = arg_5_0._autoTransitionStart
		local var_5_14 = var_5_13.x + (arg_5_0.offsetPosition.x - var_5_13.x) * var_5_12
		local var_5_15 = var_5_13.y + (arg_5_0.offsetPosition.y - var_5_13.y) * var_5_12

		arg_5_0._tf.anchoredPosition = Vector2(math.clamp(var_5_14, var_0_1[1], var_0_1[2]), math.clamp(var_5_15, var_0_2[1], var_0_2[2]))

		if var_5_11 >= 1 then
			arg_5_0._autoTransitionStart = nil
		end

		return
	end

	local var_5_16
	local var_5_17

	var_5_17, arg_5_0.velocityXSmoothing = Vector2.SmoothDamp(var_5_2, arg_5_0.offsetPosition, arg_5_0.velocityXSmoothing, CarRacingGameConst.CAMERA_SMOOTH_TIME)
	var_5_17.x = math.clamp(var_5_17.x, var_0_1[1], var_0_1[2])
	var_5_17.y = math.clamp(var_5_17.y, var_0_2[1], var_0_2[2])
	arg_5_0._tf.anchoredPosition = var_5_17
end

return var_0_0
