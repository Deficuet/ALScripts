local var_0_0 = class("MainCGPainting", import(".MainBasePainting"))
local var_0_1 = 1
local var_0_2 = 2
local var_0_3 = 3

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	var_0_0.super.Ctor(arg_1_0, arg_1_1, arg_1_2)

	arg_1_0.cgContainer = arg_1_1:Find("cg")
	arg_1_0.effectContainer = arg_1_1:Find("effect")
	arg_1_0.uiCamera = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
end

function var_0_0.GetPaintingName(arg_2_0)
	return arg_2_0.paintingName
end

function var_0_0.OnLoad(arg_3_0, arg_3_1)
	SplitPackConst.DownloadByLuaArr(arg_3_0.ship:GetResource(), function()
		arg_3_0:loadingPainting(arg_3_1)
	end)
end

function var_0_0.loadingPainting(arg_5_0, arg_5_1)
	local var_5_0 = arg_5_0:GetPaintingName()
	local var_5_1 = arg_5_0.ship:getCgConfig("main_offset")
	local var_5_2 = tonumber(arg_5_0.ship:getCgConfig("tag"))
	local var_5_3 = Vector3(var_5_1[1], var_5_1[2], 0)
	local var_5_4 = Vector3(var_5_1[3], var_5_1[3], var_5_1[3])

	if var_5_2 == var_0_1 then
		-- block empty
	elseif var_5_2 == var_0_2 then
		local var_5_5 = SpinePainting.GenerateData({
			ship = arg_5_0.ship,
			position = var_5_3,
			parent = arg_5_0.cgContainer,
			effectParent = arg_5_0.effectContainer
		})

		arg_5_0:ClearScalePart()
		SpinePainting.New(var_5_5, function(arg_6_0)
			if arg_5_0.loadPaintingName and arg_5_0.loadPaintingName ~= var_5_0 then
				arg_6_0:Dispose()

				return
			end

			if not arg_5_0.spinePainting then
				arg_5_0.spinePainting = arg_6_0
			end

			arg_5_0.loadPaintingName = var_5_0
			arg_5_0.loadPaintingTF = arg_6_0:GetSpineTransform()
			arg_5_0.loadPaintingTF.localScale = var_5_4

			if arg_5_1 then
				arg_5_1(arg_5_0)
			end
		end)
	end
end

function var_0_0.OnClick(arg_7_0)
	local var_7_0 = math.random(1, arg_7_0.ship.mainVoiceCount)

	arg_7_0:TriggerEvent("main_" .. var_7_0)
end

function var_0_0.TriggerEventAtFirstTime(arg_8_0)
	return
end

function var_0_0.DisplayWord(arg_9_0, arg_9_1)
	arg_9_0:OnStartChatting()

	local var_9_0, var_9_1, var_9_2 = arg_9_0.ship:GetCvMainVoiceData()

	if not var_9_2 or var_9_2 == nil or var_9_2 == "" or var_9_2 == "nil" then
		arg_9_0:OnEndChatting()
		arg_9_0:OnDisplayWordEnd()

		return
	end

	arg_9_0:emit(MainWordView.SET_CONTENT, arg_9_1, var_9_2)
	arg_9_0:PlayCvAndAnimation(var_9_0, var_9_1, var_9_2)
end

function var_0_0.OnDisplayWorld(arg_10_0, arg_10_1)
	local var_10_0 = pg.AssistantInfo.GetAssistantEvents(arg_10_1)

	if arg_10_0.spinePainting then
		-- block empty
	end
end

function var_0_0.OnDisplayWordEnd(arg_11_0)
	var_0_0.super.OnDisplayWordEnd(arg_11_0)

	if arg_11_0.spinePainting then
		arg_11_0.spinePainting:SetEmptyAction(1)
		arg_11_0.spinePainting:displayWord(false)
	end
end

function var_0_0.PlayCvAndAnimation(arg_12_0, arg_12_1, arg_12_2, arg_12_3)
	if getProxy(ContextProxy):getContextByMediator(NewShipMediator) then
		arg_12_0:OnEndChatting()

		return
	end

	local var_12_0 = -1

	seriesAsync({
		function(arg_13_0)
			pg.CriMgr.GetInstance():playCueSheetVoice(arg_12_1, arg_12_2, false, function(arg_14_0)
				if arg_12_0:IsUnload() or arg_12_0:IsExited() then
					if arg_14_0 then
						pg.CriMgr.GetInstance():StopPlaybackInfoForce(arg_14_0)
					end

					return
				end

				arg_12_0.cvLoader._currentVoice = arg_14_0 and arg_14_0.playback
				var_12_0 = arg_14_0 and arg_14_0:GetLength() / 1000 or 5

				arg_13_0()
			end)
		end,
		function(arg_15_0)
			arg_12_0:StartChatAnimtion(var_12_0, arg_15_0)
		end
	}, function()
		arg_12_0:OnDisplayWordEnd()
	end)
end

function var_0_0.OnTimerTriggerEvent(arg_17_0)
	if arg_17_0:OnEnableTimerEvent() then
		local var_17_0 = math.random(1, arg_17_0.ship.mainVoiceCount)

		arg_17_0:TriggerEvent("main_" .. var_17_0)
	end
end

function var_0_0.GetPaintingTransform(arg_18_0)
	return arg_18_0.loadPaintingTF
end

function var_0_0.GetPartStateType(arg_19_0)
	return MainPaintingView.STATE_CG
end

function var_0_0.Unload(arg_20_0)
	var_0_0.super.Unload(arg_20_0)
end

function var_0_0.OnUnload(arg_21_0)
	if arg_21_0.spinePainting then
		arg_21_0.spinePainting:Dispose()

		arg_21_0.spinePainting = nil
	end
end

function var_0_0.Dispose(arg_22_0)
	var_0_0.super.Dispose(arg_22_0)
end

return var_0_0
