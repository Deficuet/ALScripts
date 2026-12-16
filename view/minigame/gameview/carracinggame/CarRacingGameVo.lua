local var_0_0 = class("CarRacingGameVo")

function var_0_0.Ctor(arg_1_0)
	arg_1_0:Prepare()
end

function var_0_0.Prepare(arg_2_0)
	arg_2_0._elapsedTime = 0
	arg_2_0._bestTime = nil
	arg_2_0._completedCarCount = 0
	arg_2_0._paused = false
	arg_2_0._settlement = false
	arg_2_0._tasktime = 0
	arg_2_0._completedTime = 0
end

function var_0_0.Step(arg_3_0, arg_3_1)
	if arg_3_0._paused or arg_3_0._settlement or arg_3_1 <= 0 then
		return
	end

	arg_3_0._elapsedTime = arg_3_0._elapsedTime + arg_3_1
end

function var_0_0.SetFinishTime(arg_4_0)
	arg_4_0._completedTime = arg_4_0._elapsedTime
end

function var_0_0.GetFinishTime(arg_5_0)
	return arg_5_0._completedTime
end

function var_0_0.GetElapsedTime(arg_6_0)
	return arg_6_0._elapsedTime
end

function var_0_0.SetBestTime(arg_7_0, arg_7_1)
	arg_7_0._bestTime = arg_7_1
end

function var_0_0.GetBestTime(arg_8_0)
	return arg_8_0._bestTime or 0
end

function var_0_0.SetPaused(arg_9_0, arg_9_1)
	arg_9_0._paused = arg_9_1
end

function var_0_0.IsPaused(arg_10_0)
	return arg_10_0._paused
end

function var_0_0.SetSettlement(arg_11_0, arg_11_1)
	arg_11_0._settlement = arg_11_1
end

function var_0_0.IsSettlement(arg_12_0)
	return arg_12_0._settlement
end

function var_0_0.SetTaskShowTime(arg_13_0, arg_13_1)
	arg_13_0._tasktime = arg_13_1
end

function var_0_0.GetTaskShowTime(arg_14_0)
	return arg_14_0._tasktime
end

function var_0_0.Clear(arg_15_0)
	arg_15_0:Prepare()
end

return var_0_0
