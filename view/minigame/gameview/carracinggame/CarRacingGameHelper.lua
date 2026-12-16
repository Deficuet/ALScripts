local var_0_0 = class("CarRacingGameHelper")

function var_0_0.GetTimeHHMM(arg_1_0)
	local var_1_0 = math.floor(math.max(arg_1_0, 0) * 100 + 1e-07)
	local var_1_1 = math.floor(var_1_0 / 6000)
	local var_1_2 = math.floor(var_1_0 / 100) % 60
	local var_1_3 = var_1_0 % 100

	return string.format("%02d:%02d:%02d", var_1_1, var_1_2, var_1_3)
end

function var_0_0.TimeToScore(arg_2_0)
	local var_2_0 = math.floor(math.max(arg_2_0, 0) * 100 + 1e-07)

	return math.max(CarRacingGameConst.SCORE_TIME_BASE - var_2_0, 1)
end

function var_0_0.ScoreToTime(arg_3_0)
	if not arg_3_0 or arg_3_0 == 0 then
		return 0
	end

	return (CarRacingGameConst.SCORE_TIME_BASE - arg_3_0) / 100
end

function var_0_0.GetBestTime()
	local var_4_0 = getProxy(MiniGameProxy):GetHighScore(CarRacingGameConst.GAME_ID)

	return var_0_0.ScoreToTime(var_4_0[1])
end

function var_0_0.RandomRange(arg_5_0)
	return arg_5_0[1] + math.random() * (arg_5_0[2] - arg_5_0[1])
end

function var_0_0.ConfigRandom(arg_6_0, arg_6_1)
	return var_0_0.RandomRange(arg_6_0:getConfig(arg_6_1))
end

function var_0_0.WeightRandom(arg_7_0)
	local var_7_0 = 0

	for iter_7_0, iter_7_1 in ipairs(arg_7_0) do
		var_7_0 = var_7_0 + iter_7_1[2]
	end

	assert(var_7_0 > 0, "random weights must have a positive total")

	local var_7_1 = math.random() * var_7_0

	for iter_7_2, iter_7_3 in ipairs(arg_7_0) do
		var_7_1 = var_7_1 - iter_7_3[2]

		if var_7_1 < 0 then
			return iter_7_3[1]
		end
	end
end

function var_0_0.GetGridIndex(arg_8_0, arg_8_1)
	return math.floor(arg_8_0 / arg_8_1) + 1
end

function var_0_0.GetGridPosition(arg_9_0, arg_9_1)
	return (arg_9_0 - 0.5) * arg_9_1
end

return var_0_0
