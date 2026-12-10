local var_0_0 = class("DreamlandSpinePlayer")

function var_0_0.Ctor(arg_1_0)
	arg_1_0.holdSpinePlayRecorder = {}
	arg_1_0.effects = {}
	arg_1_0.requestDic = {}
	arg_1_0.timers = {}
	arg_1_0.isPlayEffect = {}
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Play(arg_3_0, arg_3_1, arg_3_2, arg_3_3, arg_3_4)
	arg_3_0.root = arg_3_1
	arg_3_0.spineAnimUIList = arg_3_3

	local var_3_0 = arg_3_3[arg_3_2.name]

	if arg_3_4.type == DreamlandData.EXPLORE_TYPE_HOLD then
		local var_3_1 = arg_3_0.holdSpinePlayRecorder[arg_3_2.name]

		arg_3_0:PlayInterActionAnimHold(arg_3_4.sub_type, var_3_0, var_3_1, arg_3_2)

		arg_3_0.holdSpinePlayRecorder[arg_3_2.name] = not defaultValue(var_3_1, false)
	else
		arg_3_0:PlayInterActionAnimOnce(arg_3_4.sub_type, var_3_0, arg_3_2)
	end
end

function var_0_0.PlayInterActionAnimHold(arg_4_0, arg_4_1, arg_4_2, arg_4_3, arg_4_4)
	local var_4_0 = arg_4_1[1]

	if arg_4_3 then
		local var_4_1 = DreamlandUtil.GetSpineNormalAction(var_4_0)

		arg_4_2:SetAction(var_4_1, 0)

		if var_4_0 == DreamlandData.EXPLORE_SUBTYPE_EFFECT then
			arg_4_0:RemoveEffect(arg_4_1[2])
		end

		if var_4_0 == DreamlandData.EXPLORE_SUBTYPE_UNION then
			local var_4_2 = arg_4_0.spineAnimUIList[arg_4_1[2]]

			if var_4_2 then
				var_4_2:SetAction(var_4_1, 0)
			end
		end
	elseif var_4_0 == DreamlandData.EXPLORE_SUBTYPE_3SEC then
		arg_4_0:PlayAction(arg_4_2, "action", "normal2")
	elseif var_4_0 == DreamlandData.EXPLORE_SUBTYPE_EFFECT then
		arg_4_0:PlayerEffect(-1, arg_4_1[2])
	else
		local var_4_3 = DreamlandUtil.GetSpineInterAction(var_4_0)

		arg_4_2:SetAction(var_4_3, 0)

		if var_4_0 == DreamlandData.EXPLORE_SUBTYPE_UNION then
			local var_4_4 = arg_4_0.spineAnimUIList[arg_4_1[2]]

			if var_4_4 then
				var_4_4:SetAction(var_4_3, 0)
			end
		end
	end
end

function var_0_0.PlayInterActionAnimOnce(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	local var_5_0 = arg_5_1[1]

	if var_5_0 == DreamlandData.EXPLORE_SUBTYPE_EFFECT then
		arg_5_0:PlayerEffect(arg_5_1[3], arg_5_1[2])
	else
		local var_5_1 = DreamlandUtil.GetSpineInterAction(var_5_0)
		local var_5_2 = DreamlandUtil.GetSpineNormalAction(var_5_0)

		arg_5_0:PlayAction(arg_5_2, var_5_1, var_5_2)

		if var_5_0 == DreamlandData.EXPLORE_SUBTYPE_UNION then
			local var_5_3 = arg_5_0.spineAnimUIList[arg_5_1[2]]

			if var_5_3 then
				arg_5_0:PlayAction(var_5_3, var_5_1, var_5_2)
			end
		end
	end
end

function var_0_0.PlayerEffect(arg_6_0, arg_6_1, arg_6_2)
	if arg_6_0.isPlayEffect[arg_6_2] then
		return
	end

	pg.UIMgr.GetInstance():LoadingOn()
	arg_6_0:RemoveEffect(arg_6_2)

	arg_6_0.requestDic[arg_6_2] = arg_6_0:GetLoader():GetPrefab("ui/" .. arg_6_2, "", true, function(arg_7_0)
		arg_6_0.effects[arg_6_2] = arg_7_0

		setParent(arg_7_0, arg_6_0.root)
		setActive(arg_7_0, true)
		pg.UIMgr.GetInstance():LoadingOff()
	end)

	if arg_6_1 > 0 then
		arg_6_0:AddTimer(arg_6_2, arg_6_1)
	end
end

function var_0_0.AddTimer(arg_8_0, arg_8_1, arg_8_2)
	arg_8_0.isPlayEffect[arg_8_1] = true
	arg_8_0.timers[arg_8_1] = Timer.New(function()
		arg_8_0:RemoveEffect(arg_8_1)

		arg_8_0.isPlayEffect[arg_8_1] = false
	end, arg_8_2, 1)

	arg_8_0.timers[arg_8_1]:Start()
end

function var_0_0.RemoveTimer(arg_10_0, arg_10_1)
	if arg_10_0.timers[arg_10_1] then
		arg_10_0.timers[arg_10_1]:Stop()

		arg_10_0.timers[arg_10_1] = nil
	end
end

function var_0_0.RemoveEffect(arg_11_0, arg_11_1)
	arg_11_0:RemoveTimer()

	if arg_11_0.effects[arg_11_1] then
		local var_11_0 = arg_11_0.effects[arg_11_1]

		setActive(var_11_0, false)

		arg_11_0.effects[arg_11_1] = nil
	end

	if arg_11_0.requestDic[arg_11_1] then
		arg_11_0:GetLoader():CancelRequest(arg_11_0.requestDic[arg_11_1])

		arg_11_0.requestDic[arg_11_1] = nil
	end
end

function var_0_0.PlayAction(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4)
	local function var_12_0(arg_13_0)
		if arg_13_0 == "finish" then
			arg_12_1:SetActionCallBack(nil)
			arg_12_1:SetAction(arg_12_3, 0)

			if arg_12_4 then
				arg_12_4()
			end
		end
	end

	arg_12_1:SetActionCallBack(nil)
	arg_12_1:SetActionCallBack(var_12_0)
	arg_12_1:SetAction(arg_12_2, 0)
end

function var_0_0.ClearEffects(arg_14_0)
	for iter_14_0, iter_14_1 in pairs(arg_14_0.effects) do
		arg_14_0:RemoveEffect(iter_14_0)
	end
end

function var_0_0.Clear(arg_15_0)
	arg_15_0.holdSpinePlayRecorder = {}

	for iter_15_0, iter_15_1 in pairs(arg_15_0.timers) do
		iter_15_1:Stop()
	end

	arg_15_0.timers = {}

	for iter_15_2, iter_15_3 in pairs(arg_15_0.requestDic) do
		arg_15_0:GetLoader():CancelRequest(iter_15_3)
	end

	arg_15_0.effects = {}
	arg_15_0.isPlayEffect = {}
end

function var_0_0.Dispose(arg_16_0)
	arg_16_0:Clear()
end

return var_0_0
