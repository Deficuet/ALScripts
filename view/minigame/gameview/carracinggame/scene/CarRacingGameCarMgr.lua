local var_0_0 = class("CarRacingGameCarMgr")

var_0_0.ALL_FINISH = "CarRacingGameCarMgr:ALL_FINISH"
var_0_0.ALL_STOP = "CarRacingGameCarMgr:ALL_STOP"
var_0_0.State = CarRacingGameConst.CAR_CONDITION
var_0_0.Action = {
	[var_0_0.State.normal] = "normal",
	[var_0_0.State.speedup] = "burst_ex",
	[var_0_0.State.breakdown] = "stall_ex",
	[var_0_0.State.stop] = "speed_stop",
	[var_0_0.State.accelerate] = "speed_up",
	[var_0_0.State.goline] = "normal",
	[var_0_0.State.finish] = "normal"
}

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0._sceneMaskTF = arg_1_1
	arg_1_0._data = arg_1_2
	arg_1_0._event = arg_1_3
	arg_1_0._cars = {}
	arg_1_0._timers = {}
	arg_1_0._clicked = {}

	arg_1_0:Init()
end

function var_0_0.Init(arg_2_0)
	local var_2_0 = arg_2_0._data:GetCarTplList()

	arg_2_0.roads = arg_2_0._data:GetRoadList()

	for iter_2_0, iter_2_1 in ipairs(arg_2_0.roads) do
		local var_2_1 = var_2_0[iter_2_0]

		setParent(var_2_1, iter_2_1:GetRoadTF())

		local var_2_2 = CarRacingGameCar.New(var_2_1, iter_2_0, arg_2_0._data, function(arg_3_0)
			arg_2_0:OnCarClick(arg_3_0)
		end, iter_2_1:GetCarStartPos())

		arg_2_0._cars[iter_2_0] = var_2_2

		iter_2_1:SetRoadCar(var_2_2)
	end

	arg_2_0._data:SetCarList(arg_2_0._cars)
end

function var_0_0.RandomState(arg_4_0, arg_4_1)
	return CarRacingGameHelper.WeightRandom(arg_4_1:getConfig("car_condition_weight"))
end

function var_0_0.RandomInterval(arg_5_0, arg_5_1)
	local var_5_0 = arg_5_1:GetDistance() >= arg_5_1:getConfig("car_length_progress") and "car_interval_time_ex" or "car_interval_time"

	return CarRacingGameHelper.ConfigRandom(arg_5_1, var_5_0)
end

function var_0_0.SetCarState(arg_6_0, arg_6_1, arg_6_2, arg_6_3)
	local var_6_0 = arg_6_1:GetID()

	arg_6_1:SetState(arg_6_2)

	arg_6_0._timers[var_6_0] = math.max(arg_6_3, 0)
	arg_6_0._clicked[var_6_0] = false

	local var_6_1 = arg_6_2 == var_0_0.State.breakdown or arg_6_2 == var_0_0.State.speedup

	arg_6_1:SetNeedClickTime(var_6_1 and arg_6_0._timers[var_6_0] or 0)
end

function var_0_0.Prepare(arg_7_0)
	arg_7_0._finishNotified = false
	arg_7_0._stopNotified = false
	arg_7_0._finishedCount = 0
	arg_7_0._stoppedCount = 0
	arg_7_0._timers = {}
	arg_7_0._clicked = {}

	for iter_7_0, iter_7_1 in ipairs(arg_7_0._cars) do
		local var_7_0 = arg_7_0.roads[iter_7_0]
		local var_7_1 = CarRacingGameHelper.ConfigRandom(iter_7_1, "car_condition_start")
		local var_7_2 = iter_7_1:getConfig("car_condition")
		local var_7_3 = var_7_2 == var_0_0.State.normal and var_7_1 or iter_7_1:getConfig("car_condition_last")

		iter_7_1:SetParent(var_7_0:GetRoadTF())
		iter_7_1:SetSartPos(var_7_0:GetCarStartPos())
		iter_7_1:Prepare()
		var_7_0:SetDistance()
		iter_7_1:SetFirstClickTime(var_7_1)
		iter_7_1:SetAction(var_0_0.Action[var_7_2], 0, var_7_2 == var_0_0.State.normal)
		arg_7_0:SetCarState(iter_7_1, var_7_2, var_7_3)
	end
end

function var_0_0.OnCarClick(arg_8_0, arg_8_1)
	local var_8_0 = arg_8_1:GetID()
	local var_8_1 = arg_8_1:GetState()

	if arg_8_0._clicked[var_8_0] then
		return
	end

	if var_8_1 ~= var_0_0.State.breakdown and var_8_1 ~= var_0_0.State.speedup then
		return
	end

	arg_8_0._clicked[var_8_0] = true

	arg_8_1:HideConditionUI()
	arg_8_0:OnTimer(arg_8_1)
end

function var_0_0.SetWalk(arg_9_0, arg_9_1)
	arg_9_0:SetCarState(arg_9_1, var_0_0.State.normal, arg_9_0:RandomInterval(arg_9_1))
	arg_9_1:SetAction(var_0_0.Action[var_0_0.State.normal], 0, true)
end

function var_0_0.StopCar(arg_10_0, arg_10_1, arg_10_2, arg_10_3)
	local var_10_0 = arg_10_0._cars[arg_10_1]

	if not var_10_0 or var_10_0:IsFinished() or var_10_0:IsGoLine() or var_10_0:GetState() == var_0_0.State.stop or var_10_0:GetState() == var_0_0.State.catch then
		return false
	end

	var_10_0:SetAction(arg_10_3 or var_0_0.Action[var_0_0.State.stop], 0, false)
	arg_10_0:SetCarState(var_10_0, var_0_0.State.stop, arg_10_2 or var_10_0:getConfig("car_speed_stop"))
	var_10_0:AddStopCnt()

	if var_10_0:GetStopCnt() == 3 then
		arg_10_0:CheckTask(var_10_0, 3)
	end

	return true
end

function var_0_0.CheckTask(arg_11_0, arg_11_1, arg_11_2)
	local var_11_0 = pg.activity_event_racing_chat

	for iter_11_0, iter_11_1 in ipairs(var_11_0.get_id_list_by_type[arg_11_2]) do
		if tonumber(var_11_0[iter_11_1].param) == arg_11_1:GetID() then
			arg_11_0._event(CarRacingGameConst.SEND_TASK_ID, {
				id = iter_11_1
			})
		end
	end
end

function var_0_0.CatchCar(arg_12_0, arg_12_1, arg_12_2)
	if not arg_12_1 or arg_12_0._cars[arg_12_1:GetID()] ~= arg_12_1 or arg_12_1:IsFinished() or arg_12_1:GetState() == var_0_0.State.catch or arg_12_1:IsGoLine() then
		return false
	end

	arg_12_1:SetAction(var_0_0.Action[var_0_0.State.stop], 0, false)
	arg_12_0:SetCarState(arg_12_1, var_0_0.State.catch, arg_12_2)

	return true
end

function var_0_0.OnTimer(arg_13_0, arg_13_1)
	local var_13_0 = arg_13_1:GetState()
	local var_13_1 = arg_13_1:GetID()

	if var_13_0 == var_0_0.State.normal then
		local var_13_2 = arg_13_0:RandomState(arg_13_1)

		if var_13_2 == var_0_0.State.normal then
			arg_13_0:SetWalk(arg_13_1)
		else
			arg_13_1:SetAction(var_0_0.Action[var_13_2], 0, false)
			arg_13_0:SetCarState(arg_13_1, var_13_2, arg_13_1:getConfig("car_condition_last"))
		end
	elseif var_13_0 == var_0_0.State.breakdown then
		if arg_13_0._clicked[var_13_1] then
			arg_13_0:SetWalk(arg_13_1)
		else
			arg_13_0:StopCar(var_13_1)
		end
	elseif var_13_0 == var_0_0.State.speedup then
		if arg_13_0._clicked[var_13_1] then
			arg_13_0:StopCar(var_13_1)
		else
			arg_13_1:SetAction(var_0_0.Action[var_0_0.State.accelerate], 0, false)
			arg_13_0._data:AddSpeedUpCnt()
			arg_13_0:SetCarState(arg_13_1, var_0_0.State.accelerate, CarRacingGameConst.CAR_SPEED_UP_TIME)
		end
	elseif var_13_0 == var_0_0.State.stop or var_13_0 == var_0_0.State.accelerate or var_13_0 == var_0_0.State.catch then
		arg_13_0:SetWalk(arg_13_1)
	end
end

function var_0_0.MoveCar(arg_14_0, arg_14_1, arg_14_2)
	if arg_14_1:IsFinished() then
		return
	end

	local var_14_0 = arg_14_0.roads[arg_14_1:GetID()]
	local var_14_1 = var_14_0:GetCarWeiBuDistance()
	local var_14_2 = arg_14_0._data:GetStopPosX()
	local var_14_3 = math.min(math.max(arg_14_2, 0), math.max(var_14_2 - var_14_1, 0))

	arg_14_1:SetPosition(arg_14_1:GetDistance() + var_14_3)
	var_14_0:SetDistance()

	local var_14_4 = var_14_0:GetCarWeiBuDistance()

	if not arg_14_1:IsGoLine() and var_14_4 >= arg_14_0._data:GetEndPosX() then
		arg_14_1:SetAction(var_0_0.Action[var_0_0.State.goline], 0, true)
		arg_14_0:SetCarState(arg_14_1, var_0_0.State.goline, 0)

		arg_14_0._finishedCount = arg_14_0._finishedCount + 1
	end

	if arg_14_1:IsGoLine() and var_14_2 <= var_14_4 then
		arg_14_1:SetAction(var_0_0.Action[var_0_0.State.finish], 0, true)
		arg_14_0:SetCarState(arg_14_1, var_0_0.State.finish, 0)

		arg_14_0._stoppedCount = arg_14_0._stoppedCount + 1
	end
end

function var_0_0.StepCar(arg_15_0, arg_15_1, arg_15_2)
	local var_15_0 = arg_15_1:GetID()

	while arg_15_2 > 0 and not arg_15_1:IsFinished() do
		if arg_15_1:IsGoLine() then
			arg_15_0:MoveCar(arg_15_1, arg_15_1:GetSpeed() * arg_15_2)

			return
		end

		local var_15_1 = math.min(arg_15_2, arg_15_0._timers[var_15_0])
		local var_15_2 = arg_15_1:GetSpeed()

		arg_15_2 = arg_15_2 - var_15_1
		arg_15_0._timers[var_15_0] = arg_15_0._timers[var_15_0] - var_15_1

		arg_15_0:MoveCar(arg_15_1, var_15_2 * var_15_1)

		if arg_15_1:IsFinished() then
			return
		end

		local var_15_3 = arg_15_1:GetState()

		if var_15_3 == var_0_0.State.breakdown or var_15_3 == var_0_0.State.speedup then
			arg_15_1:SetNeedClickTime(arg_15_0._timers[var_15_0])
		end

		if arg_15_0._timers[var_15_0] <= 0 then
			arg_15_0:OnTimer(arg_15_1)
		end
	end
end

function var_0_0.Step(arg_16_0, arg_16_1)
	if arg_16_1 <= 0 then
		return
	end

	for iter_16_0, iter_16_1 in ipairs(arg_16_0._cars) do
		arg_16_0:StepCar(iter_16_1, arg_16_1)
	end

	if not arg_16_0._finishNotified and arg_16_0._finishedCount == #arg_16_0._cars then
		arg_16_0._finishNotified = true

		arg_16_0._event(var_0_0.ALL_FINISH)
	end

	if not arg_16_0._stopNotified and arg_16_0._stoppedCount == #arg_16_0._cars then
		arg_16_0._stopNotified = true

		arg_16_0._event(var_0_0.ALL_STOP)
	end

	if arg_16_0._disposed then
		return
	end
end

function var_0_0.Clear(arg_17_0)
	arg_17_0._timers = {}
	arg_17_0._clicked = {}
	arg_17_0._finishedCount = 0
	arg_17_0._stoppedCount = 0
	arg_17_0._finishNotified = false
	arg_17_0._stopNotified = false

	for iter_17_0, iter_17_1 in ipairs(arg_17_0._cars) do
		iter_17_1:Clear()
		iter_17_1:SetNeedClickTime(0)
	end
end

function var_0_0.Dispose(arg_18_0)
	if arg_18_0._disposed then
		return
	end

	arg_18_0:Clear()

	for iter_18_0, iter_18_1 in ipairs(arg_18_0._cars) do
		iter_18_1:Dispose()
		arg_18_0.roads[iter_18_0]:SetRoadCar(nil)
	end

	arg_18_0._cars = {}

	arg_18_0._data:SetCarList(arg_18_0._cars)

	arg_18_0.roads = nil
	arg_18_0._data = nil
	arg_18_0._event = nil
	arg_18_0._disposed = true
end

return var_0_0
