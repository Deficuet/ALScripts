local var_0_0 = class("StoryAnimtion")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0)
	arg_2_0.tweens = {}
	arg_2_0.timers = {}
	arg_2_0.timeScale = 1
end

function var_0_0.SetTimeScale(arg_3_0, arg_3_1)
	arg_3_0.timeScale = arg_3_1
end

function var_0_0.moveLocal(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4, arg_4_5, arg_4_6, arg_4_7)
	local function var_4_0()
		local var_5_0 = LeanTween.moveLocal(arg_4_1.gameObject, arg_4_3, arg_4_4 * arg_4_0.timeScale)

		var_5_0:setFrom(arg_4_2)

		if arg_4_7 then
			var_5_0:setOnComplete(System.Action(arg_4_7))
		end

		if arg_4_6 then
			var_5_0:setEase(arg_4_6)
		end

		table.insert(arg_4_0.tweens, arg_4_1)
	end

	arg_4_0:DelayCall(arg_4_5, var_4_0)
end

function var_0_0.moveLocalPath(arg_6_0, arg_6_1, arg_6_2, arg_6_3, arg_6_4, arg_6_5, arg_6_6)
	if #arg_6_2 <= 3 then
		local var_6_0 = arg_6_2[1]
		local var_6_1 = arg_6_2[#arg_6_2]

		arg_6_0:moveLocal(arg_6_1, var_6_0, var_6_1, arg_6_3, arg_6_4, arg_6_5, arg_6_6)

		return
	end

	local var_6_2 = System.Array.CreateInstance(typeof(UnityEngine.Vector3), #arg_6_2)

	for iter_6_0, iter_6_1 in ipairs(arg_6_2) do
		var_6_2[iter_6_0 - 1] = iter_6_1
	end

	local function var_6_3()
		local var_7_0 = LeanTween.moveLocal(arg_6_1.gameObject, var_6_2, arg_6_3 * arg_6_0.timeScale)

		if arg_6_6 then
			var_7_0:setOnComplete(System.Action(arg_6_6))
		end

		if arg_6_5 then
			var_7_0:setEase(arg_6_5)
		end

		table.insert(arg_6_0.tweens, arg_6_1)
	end

	arg_6_0:DelayCall(arg_6_4, var_6_3)
end

function var_0_0.TweenMove(arg_8_0, arg_8_1, arg_8_2, arg_8_3, arg_8_4, arg_8_5, arg_8_6)
	local function var_8_0()
		local var_9_0 = LeanTween.move(rtf(arg_8_1), arg_8_2, arg_8_3 * arg_8_0.timeScale)

		if arg_8_4 > 1 then
			var_9_0:setLoopPingPong(arg_8_4)
		end

		if arg_8_6 then
			var_9_0:setOnComplete(System.Action(arg_8_6))
		end

		table.insert(arg_8_0.tweens, arg_8_1)
	end

	arg_8_0:DelayCall(arg_8_5, var_8_0)
end

function var_0_0.TweenScale(arg_10_0, arg_10_1, arg_10_2, arg_10_3, arg_10_4, arg_10_5)
	local function var_10_0()
		local var_11_0 = LeanTween.scale(rtf(arg_10_1), arg_10_2, arg_10_3 * arg_10_0.timeScale)

		if arg_10_5 then
			var_11_0:setOnComplete(System.Action(arg_10_5))
		end

		table.insert(arg_10_0.tweens, arg_10_1)
	end

	arg_10_0:DelayCall(arg_10_4, var_10_0)
end

function var_0_0.TweenRotate(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4, arg_12_5, arg_12_6)
	local function var_12_0()
		local var_13_0 = LeanTween.rotate(rtf(arg_12_1), arg_12_2, arg_12_3 * arg_12_0.timeScale):setLoopPingPong(arg_12_4)

		if arg_12_6 then
			var_13_0:setOnComplete(System.Action(arg_12_6))
		end

		table.insert(arg_12_0.tweens, arg_12_1)
	end

	arg_12_0:DelayCall(arg_12_5, var_12_0)
end

function var_0_0.TweenValueForcanvasGroup(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4, arg_14_5, arg_14_6)
	local function var_14_0()
		local var_15_0 = LeanTween.value(go(arg_14_1), arg_14_2, arg_14_3, arg_14_4 * arg_14_0.timeScale):setOnUpdate(System.Action_float(function(arg_16_0)
			arg_14_1.alpha = arg_16_0
		end))

		if arg_14_6 then
			var_15_0:setOnComplete(System.Action(arg_14_6))
		end

		table.insert(arg_14_0.tweens, arg_14_1.gameObject.transform)
	end

	arg_14_0:DelayCall(arg_14_5, var_14_0)
end

function var_0_0.TweenValue(arg_17_0, arg_17_1, arg_17_2, arg_17_3, arg_17_4, arg_17_5, arg_17_6, arg_17_7)
	local function var_17_0()
		local var_18_0 = LeanTween.value(go(arg_17_1), arg_17_2, arg_17_3, arg_17_4 * arg_17_0.timeScale):setOnUpdate(System.Action_float(arg_17_6))

		if arg_17_7 then
			var_18_0:setOnComplete(System.Action(function()
				if arg_17_7 then
					arg_17_7()
				end
			end))
		end

		table.insert(arg_17_0.tweens, arg_17_1)
	end

	arg_17_0:DelayCall(arg_17_5, var_17_0)
end

function var_0_0.TweenValueWithEase(arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4, arg_20_5, arg_20_6, arg_20_7, arg_20_8)
	local function var_20_0()
		local var_21_0 = LeanTween.value(go(arg_20_1), arg_20_2, arg_20_3, arg_20_4 * arg_20_0.timeScale):setOnUpdate(System.Action_float(arg_20_7)):setEase(arg_20_6)

		if arg_20_8 then
			var_21_0:setOnComplete(System.Action(function()
				if arg_20_8 then
					arg_20_8()
				end
			end))
		end

		table.insert(arg_20_0.tweens, arg_20_1)
	end

	arg_20_0:DelayCall(arg_20_5, var_20_0)
end

function var_0_0.TweenValueLoop(arg_23_0, arg_23_1, arg_23_2, arg_23_3, arg_23_4, arg_23_5, arg_23_6, arg_23_7)
	local function var_23_0()
		local var_24_0 = LeanTween.value(go(arg_23_1), arg_23_2, arg_23_3, arg_23_4 * arg_23_0.timeScale):setOnUpdate(System.Action_float(arg_23_6)):setLoopClamp()

		if arg_23_7 then
			var_24_0:setOnComplete(System.Action(function()
				if arg_23_7 then
					arg_23_7()
				end
			end))
		end

		table.insert(arg_23_0.tweens, arg_23_1)
	end

	arg_23_0:DelayCall(arg_23_5, var_23_0)
end

function var_0_0.TweenTextAlpha(arg_26_0, arg_26_1, arg_26_2, arg_26_3, arg_26_4, arg_26_5)
	local function var_26_0()
		local var_27_0 = LeanTween.textAlpha(arg_26_1, arg_26_2, (arg_26_3 or 1) * arg_26_0.timeScale)

		if arg_26_5 then
			var_27_0:setOnComplete(System.Action(arg_26_5))
		end

		table.insert(arg_26_0.tweens, arg_26_1)
	end

	arg_26_0:DelayCall(arg_26_4, var_26_0)
end

function var_0_0.TweenAlpha(arg_28_0, arg_28_1, arg_28_2, arg_28_3, arg_28_4, arg_28_5, arg_28_6)
	local function var_28_0()
		local var_29_0 = LeanTween.alpha(arg_28_1, arg_28_3, arg_28_4 * arg_28_0.timeScale):setFrom(arg_28_2)

		if arg_28_6 then
			var_29_0:setOnComplete(System.Action(arg_28_6))
		end

		table.insert(arg_28_0.tweens, arg_28_1)
	end

	arg_28_0:DelayCall(arg_28_5, var_28_0)
end

function var_0_0.TweenMovex(arg_30_0, arg_30_1, arg_30_2, arg_30_3, arg_30_4, arg_30_5, arg_30_6, arg_30_7)
	local function var_30_0()
		local var_31_0 = LeanTween.moveX(arg_30_1, arg_30_2, arg_30_4 * arg_30_0.timeScale):setFrom(arg_30_3)

		if arg_30_6 then
			var_31_0:setLoopPingPong(arg_30_6)
		end

		if arg_30_7 then
			var_31_0:setOnComplete(System.Action(arg_30_7))
		end

		table.insert(arg_30_0.tweens, arg_30_1)
	end

	arg_30_0:DelayCall(arg_30_5, var_30_0)
end

function var_0_0.TweenMovey(arg_32_0, arg_32_1, arg_32_2, arg_32_3, arg_32_4, arg_32_5, arg_32_6, arg_32_7)
	local function var_32_0()
		local var_33_0 = LeanTween.moveY(arg_32_1, arg_32_2, arg_32_4 * arg_32_0.timeScale):setFrom(arg_32_3)

		if arg_32_6 then
			var_33_0:setLoopPingPong(arg_32_6)
		end

		if arg_32_7 then
			var_33_0:setOnComplete(System.Action(arg_32_7))
		end

		table.insert(arg_32_0.tweens, arg_32_1)
	end

	arg_32_0:DelayCall(arg_32_5, var_32_0)
end

function var_0_0.IsTweening(arg_34_0, arg_34_1)
	return LeanTween.isTweening(arg_34_1)
end

function var_0_0.CancelTween(arg_35_0, arg_35_1)
	if arg_35_0:IsTweening(arg_35_1) then
		LeanTween.cancel(arg_35_1)
	end
end

function var_0_0.DelayCall(arg_36_0, arg_36_1, arg_36_2)
	if not arg_36_1 or arg_36_1 <= 0 then
		arg_36_2()

		return
	end

	arg_36_0.timers[arg_36_2] = StoryTimer.New(function()
		arg_36_0.timers[arg_36_2]:Stop()

		arg_36_0.timers[arg_36_2] = nil

		arg_36_2()
	end, arg_36_1 * arg_36_0.timeScale, 1)

	arg_36_0.timers[arg_36_2]:Start()
end

function var_0_0.UnscaleDelayCall(arg_38_0, arg_38_1, arg_38_2)
	if arg_38_1 <= 0 then
		arg_38_2()

		return
	end

	arg_38_0.timers[arg_38_2] = StoryTimer.New(function()
		arg_38_0.timers[arg_38_2]:Stop()

		arg_38_0.timers[arg_38_2] = nil

		arg_38_2()
	end, arg_38_1, 1)

	arg_38_0.timers[arg_38_2]:Start()
end

function var_0_0.CreateDelayTimer(arg_40_0, arg_40_1, arg_40_2)
	if arg_40_1 == 0 then
		arg_40_2()

		return nil
	end

	local var_40_0 = StoryTimer.New(arg_40_2, arg_40_1 * arg_40_0.timeScale, 1)

	var_40_0:Start()

	return var_40_0
end

function var_0_0.PauseAllTween(arg_41_0)
	for iter_41_0, iter_41_1 in ipairs(arg_41_0.tweens) do
		if not IsNil(iter_41_1) and arg_41_0:IsTweening(iter_41_1.gameObject) then
			LeanTween.pause(iter_41_1.gameObject)
		end
	end
end

function var_0_0.ResumeAllTween(arg_42_0)
	for iter_42_0, iter_42_1 in ipairs(arg_42_0.tweens) do
		if not IsNil(iter_42_1) then
			LeanTween.resume(iter_42_1.gameObject)
		end
	end
end

function var_0_0.PauseAllTimer(arg_43_0)
	for iter_43_0, iter_43_1 in pairs(arg_43_0.timers) do
		iter_43_1:Pause()
	end
end

function var_0_0.ResumeAllTimer(arg_44_0)
	for iter_44_0, iter_44_1 in pairs(arg_44_0.timers) do
		iter_44_1:Resume()
	end
end

function var_0_0.ResumeAllAnimation(arg_45_0)
	arg_45_0:ResumeAllTween()
	arg_45_0:ResumeAllTimer()
end

function var_0_0.PauseAllAnimation(arg_46_0)
	arg_46_0:PauseAllTween()
	arg_46_0:PauseAllTimer()
end

function var_0_0.ClearAllTween(arg_47_0)
	for iter_47_0, iter_47_1 in ipairs(arg_47_0.tweens) do
		if not IsNil(iter_47_1) and arg_47_0:IsTweening(iter_47_1.gameObject) then
			LeanTween.cancel(iter_47_1.gameObject)
		end
	end

	arg_47_0.tweens = {}
end

function var_0_0.ClearAllTimers(arg_48_0)
	for iter_48_0, iter_48_1 in pairs(arg_48_0.timers) do
		iter_48_1:Stop()
	end

	arg_48_0.timers = {}
end

function var_0_0.ClearTimer(arg_49_0, arg_49_1)
	if arg_49_1 and arg_49_0.timers[arg_49_1] then
		arg_49_0.timers[arg_49_1]:Stop()

		arg_49_0.timers[arg_49_1] = nil
	end
end

function var_0_0.ClearAnimation(arg_50_0)
	arg_50_0:ClearAllTween()
	arg_50_0:ClearAllTimers()
end

return var_0_0
