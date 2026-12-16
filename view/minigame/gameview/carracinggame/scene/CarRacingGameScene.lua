local var_0_0 = class("CarRacingGameScene")

var_0_0.FINISH_END_EFFECT = "CarRacingGameScene:finish end effect"

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0._TF = arg_1_1
	arg_1_0._event = arg_1_2
	arg_1_0._gameVo = arg_1_3
	arg_1_0._sceneMask = arg_1_1:Find("sceneMask")
	arg_1_0._tpl = arg_1_1:Find("tpl")

	function arg_1_0._eventCallback(arg_2_0, arg_2_1, arg_2_2)
		return arg_1_0:onEventHandle(arg_2_0, arg_2_1, arg_2_2)
	end

	arg_1_0._gameRunningData = CarRacingGameRunningData.New(arg_1_0._tpl, arg_1_0._sceneMask, arg_1_3)
	arg_1_0._carMgr = CarRacingGameCarMgr.New(arg_1_0._sceneMask, arg_1_0._gameRunningData, arg_1_0._eventCallback)
	arg_1_0._itemMgr = CarRacingGameItemMgr.New(arg_1_0._sceneMask, arg_1_0._gameRunningData, arg_1_0._eventCallback)
	arg_1_0._bossMgr = CarRacingGameBossMgr.New(arg_1_0._sceneMask, arg_1_0._gameRunningData, arg_1_0._eventCallback)
	arg_1_0._cameraMgr = CarRacingGameCameraMgr.New(arg_1_0._sceneMask, arg_1_0._gameRunningData, arg_1_0._eventCallback)
	arg_1_0.effect = arg_1_0._sceneMask:Find("sceneContainer/sceneBg_end/vx_caidai")
	arg_1_0._finishParticles = arg_1_0.effect:GetComponentsInChildren(typeof(ParticleSystem), true):ToTable()

	for iter_1_0, iter_1_1 in ipairs(arg_1_0._finishParticles) do
		iter_1_1.main.loop = false
	end

	arg_1_0:ResetFinishEffect()

	arg_1_0.seepdTaskid = pg.activity_event_racing_chat.get_id_list_by_type[2][1]
	arg_1_0.clearTaskid = pg.activity_event_racing_chat.get_id_list_by_type[6][1]
	arg_1_0.speedTaskFinish = false
	arg_1_0.clearTaskFinish = false

	arg_1_0:ShowContainer(false)
end

function var_0_0.onEventHandle(arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	if arg_3_1 == CarRacingGameCarMgr.ALL_FINISH then
		arg_3_0._event:emit(arg_3_1, arg_3_2, arg_3_3)

		if not arg_3_0._disposed then
			arg_3_0:PlayFinishEffect()
		end
	elseif arg_3_1 == CarRacingGameBossMgr.CATCH_CAR then
		return arg_3_0._carMgr:CatchCar(arg_3_2.car, arg_3_2.duration)
	elseif arg_3_1 == CarRacingGameItemMgr.HIT_ITEM then
		arg_3_0._carMgr:StopCar(arg_3_2.car:GetID(), arg_3_2.item:GetStopTime(), arg_3_2.item:GetCarHitAction())
		arg_3_0._carMgr:CheckTask(arg_3_2.car, 5)
	elseif arg_3_1 == CarRacingGameConst.SEND_TASK_ID then
		arg_3_0._event:emit(CarRacingGameConst.ADD_TASK, arg_3_2.id)
	elseif arg_3_1 == CarRacingGameCarMgr.ALL_STOP then
		arg_3_0._event:emit(arg_3_1, arg_3_2, arg_3_3)
	end
end

function var_0_0.ResetFinishEffect(arg_4_0)
	arg_4_0._finishEffectStarted = false
	arg_4_0._finishEffectPlaying = false

	for iter_4_0, iter_4_1 in ipairs(arg_4_0._finishParticles) do
		iter_4_1:Stop(false)
		iter_4_1:Clear(false)
	end

	setActive(arg_4_0.effect, false)
end

function var_0_0.PlayFinishEffect(arg_5_0)
	if arg_5_0._finishEffectStarted then
		return
	end

	arg_5_0._finishEffectStarted = true
	arg_5_0._finishEffectPlaying = true

	setActive(arg_5_0.effect, true)

	for iter_5_0, iter_5_1 in ipairs(arg_5_0._finishParticles) do
		iter_5_1:Clear(false)
		iter_5_1:Play(false)
	end
end

function var_0_0.CheckFinishEffect(arg_6_0)
	if not arg_6_0._finishEffectPlaying then
		return
	end

	for iter_6_0, iter_6_1 in ipairs(arg_6_0._finishParticles) do
		if iter_6_1:IsAlive(true) then
			return
		end
	end

	arg_6_0._finishEffectPlaying = false

	setActive(arg_6_0.effect, false)
	arg_6_0._event:emit(var_0_0.FINISH_END_EFFECT)
end

function var_0_0.Prepare(arg_7_0)
	arg_7_0:ResetFinishEffect()
	arg_7_0._carMgr:Prepare()
	arg_7_0._itemMgr:Prepare()
	arg_7_0._bossMgr:Prepare()
	arg_7_0._cameraMgr:Prepare()

	arg_7_0.speedTaskFinish = false
	arg_7_0.clearTaskFinish = false

	arg_7_0:ShowContainer(true)
end

function var_0_0.Step(arg_8_0)
	local var_8_0 = Time.deltaTime

	arg_8_0._gameVo:Step(var_8_0)
	arg_8_0._carMgr:Step(var_8_0)

	if arg_8_0._disposed then
		return
	end

	arg_8_0._itemMgr:Step(var_8_0)
	arg_8_0._bossMgr:Step(var_8_0)
	arg_8_0._cameraMgr:Step()
	arg_8_0:CheckTask()
	arg_8_0:CheckFinishEffect()
end

function var_0_0.CheckTask(arg_9_0)
	if arg_9_0.speedTaskFinish == false and arg_9_0._gameRunningData:GetSpeedUpCnt() >= pg.activity_event_racing_chat[arg_9_0.seepdTaskid].param then
		arg_9_0.speedTaskFinish = true

		arg_9_0._event:emit(CarRacingGameConst.ADD_TASK, arg_9_0.seepdTaskid)
	end

	if arg_9_0.clearTaskFinish == false and arg_9_0._gameRunningData:GetClearItemCnt() >= pg.activity_event_racing_chat[arg_9_0.clearTaskid].param then
		arg_9_0.clearTaskFinish = true

		arg_9_0._event:emit(CarRacingGameConst.ADD_TASK, arg_9_0.clearTaskid)
	end
end

function var_0_0.Clear(arg_10_0)
	arg_10_0:ResetFinishEffect()
	arg_10_0._bossMgr:Clear()
	arg_10_0._itemMgr:Clear()
	arg_10_0._carMgr:Clear()
	arg_10_0._gameRunningData:Clear()
end

function var_0_0.Dispose(arg_11_0)
	if arg_11_0._disposed then
		return
	end

	arg_11_0:ResetFinishEffect()
	arg_11_0._bossMgr:Dispose()
	arg_11_0._itemMgr:Dispose()
	arg_11_0._carMgr:Dispose()
	arg_11_0._gameRunningData:Dispose()

	arg_11_0._disposed = true
end

function var_0_0.ShowContainer(arg_12_0, arg_12_1)
	setActive(arg_12_0._sceneMask, arg_12_1)
end

return var_0_0
