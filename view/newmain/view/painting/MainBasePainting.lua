local var_0_0 = class("MainBasePainting", import("view.base.BaseEventLogic"))
local var_0_1 = 1
local var_0_2 = 2
local var_0_3 = 3
local var_0_4 = 4
local var_0_5

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1, arg_2_2)
	var_0_0.super.Ctor(arg_2_0, arg_2_2)
	pg.DelegateInfo.New(arg_2_0)

	arg_2_0.container = arg_2_1
	arg_2_0.state = var_0_1
	var_0_5 = pg.AssistantInfo
	arg_2_0.wordPosition = arg_2_1:Find("live2d")
	arg_2_0.cvLoader = MainCVLoader.New()
	arg_2_0.longPressEvent = arg_2_1:GetComponent("UILongPressTrigger").onLongPressed
	arg_2_0.replaceWord = false
	arg_2_0._asmrFlag = false
end

function var_0_0.IsUnload(arg_3_0)
	return arg_3_0.state == var_0_4
end

function var_0_0.GetCenterPos(arg_4_0)
	return arg_4_0.wordPosition.position
end

function var_0_0.IsLoading(arg_5_0)
	return arg_5_0.state == var_0_2
end

function var_0_0.IsLoaded(arg_6_0)
	return arg_6_0.state == var_0_3
end

function var_0_0.SetOnceLoadedCall(arg_7_0, arg_7_1)
	return
end

function var_0_0.Load(arg_8_0, arg_8_1, arg_8_2)
	arg_8_0.isPuase = false
	arg_8_0.isExited = false
	arg_8_0.state = var_0_2
	arg_8_0.ship = arg_8_1
	arg_8_0.paintingName = arg_8_1:getPainting()

	local var_8_0 = arg_8_0.paintingName

	arg_8_0:OnLoad(function()
		arg_8_0.state = var_0_3

		if arg_8_0.triggerWhenLoaded then
			arg_8_0:TriggerEventAtFirstTime()
		else
			arg_8_0:TriggerNextEventAuto()
		end

		if arg_8_2 and var_8_0 == arg_8_0.paintingName then
			arg_8_2()

			arg_8_2 = nil
		end

		arg_8_0:InitClickEvent()
		arg_8_0:emit(NewMainScene.PAINTING_LOAD_COMPLETE)
	end)
end

function var_0_0.Unload(arg_10_0)
	if arg_10_0.state == var_0_4 then
		return
	end

	arg_10_0.state = var_0_4

	removeOnButton(arg_10_0.container)
	arg_10_0.longPressEvent:RemoveAllListeners()
	arg_10_0:StopChatAnimtion()
	arg_10_0.cvLoader:Stop()
	arg_10_0:RemoveTimer()
	arg_10_0:OnUnload()

	arg_10_0.paintingName = nil

	LeanTween.cancel(arg_10_0.container.gameObject)
end

function var_0_0.UnloadOnlyPainting(arg_11_0)
	arg_11_0.state = var_0_4

	removeOnButton(arg_11_0.container)
	arg_11_0.longPressEvent:RemoveAllListeners()
	arg_11_0:RemoveTimer()
	arg_11_0:OnUnload()

	arg_11_0.paintingName = nil
end

function var_0_0.InitClickEvent(arg_12_0)
	onButton(arg_12_0, arg_12_0.container, function()
		arg_12_0:OnClick()
		arg_12_0:TriggerPersonalTask(arg_12_0.ship.groupId)
	end)
	arg_12_0.longPressEvent:RemoveAllListeners()
	arg_12_0.longPressEvent:AddListener(function()
		if arg_12_0._asmrFlag then
			return
		end

		if getProxy(ContextProxy):getCurrentContext().viewComponent.__cname == "NewMainScene" then
			arg_12_0:OnLongPress()
		end
	end)
end

function var_0_0.TriggerPersonalTask(arg_15_0, arg_15_1)
	if arg_15_0.isFoldState then
		return
	end

	arg_15_0:TriggerInterActionTask()

	local var_15_0 = getProxy(TaskProxy)

	for iter_15_0, iter_15_1 in ipairs(pg.task_data_trigger.all) do
		local var_15_1 = pg.task_data_trigger[iter_15_1]

		if var_15_1.group_id == arg_15_1 then
			local var_15_2 = var_15_1.task_id

			if not var_15_0:getFinishTaskById(var_15_2) then
				arg_15_0:CheckStoryDownload(var_15_2, function()
					pg.m02:sendNotification(GAME.TRIGGER_TASK, var_15_2)
				end)

				break
			end
		end
	end
end

function var_0_0.TriggerInterActionTask(arg_17_0)
	local var_17_0 = getProxy(TaskProxy):GetFlagShipInterActionTaskList()

	if var_17_0 and #var_17_0 > 0 then
		for iter_17_0, iter_17_1 in ipairs(var_17_0) do
			pg.m02:sendNotification(GAME.UPDATE_TASK_PROGRESS, {
				taskId = iter_17_1.id
			})
		end
	end
end

function var_0_0.CheckStoryDownload(arg_18_0, arg_18_1, arg_18_2)
	local var_18_0 = {}
	local var_18_1 = arg_18_1

	while true do
		local var_18_2 = pg.task_data_template[var_18_1]

		if var_18_2.story_id ~= "" then
			table.insert(var_18_0, var_18_2.story_id)
		end

		if var_18_2.next_task == "" or var_18_2.next_task == "0" then
			break
		end

		var_18_1 = var_18_1 + 1
	end

	local var_18_3 = pg.NewStoryMgr.GetInstance():GetStoryPaintingsByNameList(var_18_0)
	local var_18_4 = _.map(var_18_3, function(arg_19_0)
		return "painting/" .. arg_19_0
	end)

	PaintingGroupConst.PaintingDownload({
		isShowBox = true,
		paintingNameList = var_18_4,
		finishFunc = arg_18_2
	})
end

function var_0_0.TriggerEventAtFirstTime(arg_20_0)
	if not arg_20_0:IsLoaded() then
		arg_20_0.triggerWhenLoaded = true

		return
	end

	arg_20_0.triggerWhenLoaded = false

	arg_20_0:OnFirstTimeTriggerEvent()
end

function var_0_0.OnFirstTimeTriggerEvent(arg_21_0)
	arg_21_0._loginAction = getProxy(PlayerProxy):getFlag("login")
	arg_21_0._battleAction = getProxy(PlayerProxy):getFlag("battle")

	getProxy(PlayerProxy):setFlag("login", false)
	getProxy(PlayerProxy):setFlag("battle", false)

	local function var_21_0(arg_22_0)
		arg_21_0:PrepareTriggerAction(arg_22_0)
	end

	if arg_21_0._loginAction then
		arg_21_0._loginAction = false

		var_21_0("event_login")
	elseif arg_21_0._battleAction then
		arg_21_0._battleAction = false

		var_21_0("home")
	else
		arg_21_0:TriggerNextEventAuto()
	end
end

function var_0_0.PrepareTriggerAction(arg_23_0, arg_23_1)
	arg_23_0:TryToTriggerEvent(arg_23_1)
end

function var_0_0.TryToTriggerEvent(arg_24_0, arg_24_1)
	arg_24_0:_TriggerEvent(arg_24_1)
end

function var_0_0._TriggerEvent(arg_25_0, arg_25_1)
	local var_25_0 = pg.AssistantInfo.GetAssistantEvents(arg_25_1)

	if var_25_0.dialog ~= "" then
		arg_25_0:DisplayWord(var_25_0.dialog)
	else
		arg_25_0:TriggerNextEventAuto()
	end
end

function var_0_0.SetShift(arg_26_0, arg_26_1)
	arg_26_0._shift = arg_26_1
end

function var_0_0.TriggerEvent(arg_27_0, arg_27_1)
	if arg_27_0.isDragAndZoomState then
		return
	end

	if arg_27_0.chatting then
		return
	end

	arg_27_0:RemoveTimer()
	arg_27_0:PrepareTriggerAction(arg_27_1)
	arg_27_0:OnTriggerEvent()
end

function var_0_0.TriggerNextEventAuto(arg_28_0)
	if arg_28_0.isPuase or arg_28_0.isExited and arg_28_0._asmrFlag then
		return
	end

	arg_28_0:OnEndChatting()
	arg_28_0:RemoveTimer()

	arg_28_0.timer = Timer.New(function()
		arg_28_0:OnTimerTriggerEvent()
	end, 30, 1, true)

	arg_28_0.timer:Start()
end

function var_0_0.OnTimerTriggerEvent(arg_30_0)
	if arg_30_0:OnEnableTimerEvent() then
		local var_30_0 = arg_30_0:CollectIdleEvents(arg_30_0.lastChatEvent)

		arg_30_0.lastChatEvent = var_30_0[math.ceil(math.random(#var_30_0))]

		arg_30_0:PrepareTriggerAction(arg_30_0.lastChatEvent)
		arg_30_0:OnTriggerEventAuto()
		arg_30_0:RemoveTimer()
	end
end

function var_0_0.SetTargetContainer(arg_31_0, arg_31_1)
	arg_31_0._renderTargetContainer = arg_31_1
end

function var_0_0.GetTargetContainer(arg_32_0)
	return arg_32_0._renderTargetContainer and arg_32_0._renderTargetContainer or arg_32_0.container
end

function var_0_0.OnEnableTimerEvent(arg_33_0)
	return true
end

function var_0_0.OnStartChatting(arg_34_0)
	arg_34_0.chatting = true
end

function var_0_0.OnEndChatting(arg_35_0)
	arg_35_0.chatting = false
end

function var_0_0.GetWordAndCv(arg_36_0, arg_36_1, arg_36_2)
	local var_36_0, var_36_1, var_36_2, var_36_3, var_36_4, var_36_5 = ShipWordHelper.GetCvDataForShip(arg_36_0.ship, arg_36_2)

	return var_36_0, var_36_1, var_36_2, var_36_3, var_36_4, var_36_5
end

function var_0_0.DisplayWord(arg_37_0, arg_37_1)
	arg_37_0:OnStartChatting()

	local var_37_0, var_37_1, var_37_2, var_37_3, var_37_4, var_37_5 = arg_37_0:GetWordAndCv(arg_37_0.ship, arg_37_1)

	if not var_37_2 or var_37_2 == nil or var_37_2 == "" or var_37_2 == "nil" then
		arg_37_0:OnEndChatting()
		arg_37_0:OnDisplayWordEnd()

		return
	end

	arg_37_0:OnDisplayWorld(arg_37_1)

	if arg_37_0._asmrFlag then
		arg_37_0:emit(MainAsmrChatView.SET_CONTENT, arg_37_1, var_37_2)
	else
		arg_37_0:emit(MainWordView.SET_CONTENT, arg_37_1, var_37_2)
	end

	arg_37_0:PlayCvAndAnimation(var_37_4, var_37_3, var_37_1)
end

function var_0_0.PlayCvAndAnimation(arg_38_0, arg_38_1, arg_38_2, arg_38_3)
	if getProxy(ContextProxy):getContextByMediator(NewShipMediator) then
		arg_38_0:OnEndChatting()

		return
	end

	local var_38_0 = -1

	seriesAsync({
		function(arg_39_0)
			if not arg_38_3 or not not pg.NewStoryMgr.GetInstance():IsRunning() then
				arg_39_0()

				return
			end

			arg_38_0:PlayCV(arg_38_1, arg_38_2, arg_38_3, function(arg_40_0)
				var_38_0 = arg_40_0

				arg_39_0()
			end)
		end,
		function(arg_41_0)
			arg_38_0:StartChatAnimtion(var_38_0, arg_41_0)
		end
	}, function()
		arg_38_0:OnDisplayWordEnd()
	end)
end

function var_0_0.OnDisplayWordEnd(arg_43_0)
	arg_43_0:TriggerNextEventAuto()
end

function var_0_0.PlayCV(arg_44_0, arg_44_1, arg_44_2, arg_44_3, arg_44_4)
	local var_44_0 = ShipWordHelper.RawGetCVKey(arg_44_0.ship:getSkinId())
	local var_44_1 = pg.CriMgr.GetCVBankName(var_44_0)

	arg_44_0.cvLoader:Load(var_44_1, arg_44_3, 0, arg_44_4)
end

function var_0_0.preloadCv(arg_45_0, arg_45_1)
	local var_45_0 = ShipWordHelper.RawGetCVKey(arg_45_0.ship:getSkinId())
	local var_45_1 = pg.CriMgr.GetCVBankName(var_45_0)

	arg_45_0.cvLoader:preloadCv(var_45_1, arg_45_1)
end

function var_0_0.OnAsmrTurnning(arg_46_0, arg_46_1)
	arg_46_0._asmrFlag = arg_46_1
end

function var_0_0.setReplaceWord(arg_47_0, arg_47_1)
	arg_47_0.replaceWord = arg_47_1
end

function var_0_0.getReplaceWord(arg_48_0)
	return arg_48_0.replaceWord
end

function var_0_0.StartChatAnimtion(arg_49_0, arg_49_1, arg_49_2)
	local var_49_0 = 0.3
	local var_49_1 = arg_49_1 > 0 and arg_49_1 or 3

	if arg_49_0._asmrFlag then
		arg_49_0:emit(MainAsmrChatView.START_CHAT, var_49_0, var_49_1)
	else
		arg_49_0:emit(MainWordView.START_ANIMATION, var_49_0, var_49_1)
	end

	arg_49_0:AddCharTimer(function()
		if arg_49_0:IsUnload() then
			return
		end

		arg_49_2()
	end, var_49_0 * 3 + var_49_1)
end

function var_0_0.AddCharTimer(arg_51_0, arg_51_1, arg_51_2)
	arg_51_0:RemoveChatTimer()

	arg_51_0.chatTimer = Timer.New(arg_51_1, arg_51_2, 1)

	arg_51_0.chatTimer:Start()
end

function var_0_0.RemoveChatTimer(arg_52_0)
	if arg_52_0.chatTimer then
		arg_52_0.chatTimer:Stop()

		arg_52_0.chatTimer = nil
	end
end

function var_0_0.StopChatAnimtion(arg_53_0)
	if not arg_53_0._asmrFlag then
		arg_53_0:emit(MainWordView.STOP_ANIMATION)
	end

	arg_53_0:OnEndChatting()
end

function var_0_0.OnStopVoice(arg_54_0)
	arg_54_0.cvLoader:Stop()
end

function var_0_0.CollectIdleEvents(arg_55_0, arg_55_1)
	local var_55_0 = {}

	if getProxy(EventProxy):hasFinishState() and arg_55_1 ~= "event_complete" then
		table.insert(var_55_0, "event_complete")
	else
		if getProxy(TaskProxy):getCanReceiveCount() > 0 and arg_55_1 ~= "mission_complete" then
			table.insert(var_55_0, "mission_complete")
		end

		if getProxy(MailProxy):GetUnreadCount() > 0 and arg_55_1 ~= "mail" then
			table.insert(var_55_0, "mail")
		end

		if #var_55_0 == 0 then
			var_55_0 = var_0_5.GetShipMainEvents(arg_55_0.ship:getSkinId(), arg_55_0.ship:getCVIntimacy())

			if getProxy(TaskProxy):getNotFinishCount() and getProxy(TaskProxy):getNotFinishCount() > 0 and arg_55_1 ~= "mission" then
				table.insert(var_55_0, "mission")
			end
		end
	end

	return var_55_0
end

function var_0_0.CollectTouchEvents(arg_56_0)
	local var_56_0 = arg_56_0.ship:getCVIntimacy()

	return (var_0_5.filterAssistantEvents(var_0_5.GetShipTouchEvents(arg_56_0.ship:getSkinId(), var_56_0), arg_56_0.ship:getSkinId(), var_56_0))
end

function var_0_0.GetTouchEvent(arg_57_0, arg_57_1)
	local var_57_0 = arg_57_0.ship:getCVIntimacy()

	return (var_0_5.filterAssistantEvents(var_0_5.getAssistantTouchEvents(arg_57_1, arg_57_0.ship:getSkinId()), arg_57_0.ship:getSkinId(), 0))
end

function var_0_0.GetIdleEvents(arg_58_0)
	local var_58_0 = arg_58_0.ship:getCVIntimacy()

	return (var_0_5.filterAssistantEvents(var_0_5.GetShipMainEvents(arg_58_0.ship:getSkinId(), 0), arg_58_0.ship:getSkinId(), 0))
end

function var_0_0.GetEventConfig(arg_59_0, arg_59_1)
	return pg.AssistantInfo.GetAssistantEvents(arg_59_1)
end

function var_0_0.GetSpecialTouchEvent(arg_60_0, arg_60_1)
	return var_0_5.getPaintingTouchEvents(arg_60_1)
end

function var_0_0.RemoveTimer(arg_61_0)
	if arg_61_0.timer then
		arg_61_0.timer:Stop()

		arg_61_0.timer = nil
	end
end

function var_0_0.IsExited(arg_62_0)
	return arg_62_0.isExited
end

function var_0_0.Fold(arg_63_0, arg_63_1, arg_63_2)
	arg_63_0.isFoldState = arg_63_1

	arg_63_0:RemoveMoveTimer()
	arg_63_0:OnFold(arg_63_1)
end

function var_0_0.RemoveMoveTimer(arg_64_0)
	if arg_64_0.moveTimer then
		arg_64_0.moveTimer:Stop()

		arg_64_0.moveTimer = nil
	end
end

function var_0_0.EnableOrDisableMove(arg_65_0, arg_65_1)
	arg_65_0.isDragAndZoomState = arg_65_1

	arg_65_0:RemoveMoveTimer()

	if arg_65_1 then
		arg_65_0:StopChatAnimtion()
		arg_65_0:RemoveTimer()
		arg_65_0.cvLoader:Stop()
	else
		arg_65_0:TriggerNextEventAuto()
	end

	arg_65_0:OnEnableOrDisableDragAndZoom(arg_65_1)
end

function var_0_0.GetOffset(arg_66_0)
	return 0
end

function var_0_0.UpdateBound(arg_67_0)
	return
end

function var_0_0.IslimitYPos(arg_68_0)
	return false
end

function var_0_0.PlayChangeSkinActionIn(arg_69_0, arg_69_1)
	return
end

function var_0_0.PlayChangeSkinActionOut(arg_70_0, arg_70_1)
	return
end

function var_0_0.PauseForSilent(arg_71_0)
	if SettingsMainScenePanel.IsEnableFlagShipInteraction() then
		return
	end

	if arg_71_0:IsLoaded() then
		arg_71_0:_Pause()
	end
end

function var_0_0._Pause(arg_72_0)
	arg_72_0.isPuase = true

	arg_72_0:RemoveMoveTimer()
	arg_72_0:StopChatAnimtion()
	arg_72_0:RemoveChatTimer()
	arg_72_0:RemoveTimer()
	arg_72_0.cvLoader:Stop()
end

function var_0_0.Pause(arg_73_0)
	arg_73_0:_Pause()
	arg_73_0:OnPause()
end

function var_0_0.ResumeForSilent(arg_74_0)
	if SettingsMainScenePanel.IsEnableFlagShipInteraction() then
		return
	end

	if arg_74_0:IsLoaded() then
		arg_74_0:_Resume()
	end
end

function var_0_0._Resume(arg_75_0)
	arg_75_0.isPuase = false

	arg_75_0:TriggerNextEventAuto()
end

function var_0_0.Resume(arg_76_0)
	arg_76_0:_Resume()
	arg_76_0:OnResume()
end

function var_0_0.updateShip(arg_77_0, arg_77_1)
	if arg_77_1 and arg_77_0.ship.id == arg_77_1.id then
		arg_77_0.ship = arg_77_1
	end

	arg_77_0:OnUpdateShip(arg_77_1)
end

function var_0_0.OnUpdateShip(arg_78_0, arg_78_1)
	return
end

function var_0_0.OnPaintingFade(arg_79_0, arg_79_1)
	return
end

function var_0_0.InitScalePart(arg_80_0)
	local var_80_0 = arg_80_0:GetPartScaleData()

	if var_80_0 and #var_80_0 > 0 then
		arg_80_0.partScaleList = {}
		arg_80_0.partScaleSelectList = {}

		local var_80_1 = arg_80_0:GetPaintingTransform()

		if var_80_1 then
			for iter_80_0, iter_80_1 in ipairs(var_80_0) do
				local var_80_2 = findTF(var_80_1, iter_80_1)

				if var_80_2 then
					local var_80_3 = GetOrAddComponent(var_80_2, typeof(PinchZoom))

					var_80_3.enabled = false

					local var_80_4

					var_80_4 = arg_80_0:GetLoader():GetPrefab("ui/mainuiscalepart", "", false, function(arg_81_0)
						SetParent(arg_81_0, var_80_2)
						setActive(arg_81_0, false)
						table.insert(arg_80_0.partScaleSelectList, {
							tf = tf(arg_81_0),
							name = iter_80_1
						})
						arg_80_0:GetLoader():RegisterInst(arg_81_0, var_80_4)
					end)

					onButton(arg_80_0._event, var_80_2, function()
						if arg_80_0.partScaleFlag then
							arg_80_0.selectPartName = iter_80_1

							arg_80_0:updateSelectPartScale()
						end
					end)
					arg_80_0:ResetPartScale(true)
					table.insert(arg_80_0.partScaleList, {
						name = iter_80_1,
						tf = var_80_2,
						com = var_80_3
					})
				end
			end
		end
	end
end

function var_0_0.updatePartCotent(arg_83_0, arg_83_1)
	for iter_83_0 = 1, #arg_83_0.partScaleSelectList do
		if arg_83_1 then
			arg_83_0:emit(NewMainScene.SET_SCALE_PART_CONTENT, arg_83_0.partScaleSelectList[iter_83_0].tf)
		else
			setParent(arg_83_0.partScaleSelectList[iter_83_0].tf, arg_83_0:GetPaintingTransform(), true)
		end
	end
end

function var_0_0.updateSelectPartScale(arg_84_0)
	for iter_84_0 = 1, #arg_84_0.partScaleList do
		local var_84_0 = arg_84_0.partScaleList[iter_84_0]
		local var_84_1 = arg_84_0.partScaleFlag and var_84_0.name == arg_84_0.selectPartName

		var_84_0.com.enabled = var_84_1

		setActive(arg_84_0.partScaleSelectList[iter_84_0].tf, arg_84_0.partScaleFlag and arg_84_0.partScaleSelectList[iter_84_0].name == arg_84_0.selectPartName)
	end
end

function var_0_0.ClearScalePart(arg_85_0)
	if arg_85_0.partScaleList and #arg_85_0.partScaleList > 0 then
		for iter_85_0 = 1, #arg_85_0.partScaleList do
			if arg_85_0.partScaleList[iter_85_0].tf then
				removeOnButton(arg_85_0.partScaleList[iter_85_0].tf)
			end
		end

		arg_85_0.partScaleList = nil
	end

	if arg_85_0.partScaleSelectList and #arg_85_0.partScaleSelectList > 0 then
		for iter_85_1 = 1, #arg_85_0.partScaleSelectList do
			if arg_85_0.partScaleSelectList[iter_85_1].tf then
				arg_85_0:GetLoader():RemoveInst(go(arg_85_0.partScaleSelectList[iter_85_1].tf))
			end
		end

		arg_85_0.partScaleSelectList = nil
	end
end

function var_0_0.OnEnablePartScale(arg_86_0, arg_86_1)
	if arg_86_0.partScaleList then
		arg_86_0.partScaleFlag = arg_86_1
		arg_86_0.selectPartName = nil

		for iter_86_0 = 1, #arg_86_0.partScaleList do
			local var_86_0 = arg_86_0.partScaleList[iter_86_0].tf

			GetOrAddComponent(var_86_0, typeof(CanvasGroup)).blocksRaycasts = arg_86_1
		end

		arg_86_0:updateSelectPartScale()
		arg_86_0:updatePartCotent(arg_86_1)

		if not arg_86_1 then
			arg_86_0:ResetPartScale(true)
		end
	end
end

function var_0_0.ResetPartScale(arg_87_0, arg_87_1)
	if arg_87_0.partScaleList and #arg_87_0.partScaleList > 0 then
		for iter_87_0 = 1, #arg_87_0.partScaleList do
			local var_87_0 = arg_87_0.partScaleList[iter_87_0].tf
			local var_87_1 = arg_87_0.partScaleList[iter_87_0].name
			local var_87_2 = arg_87_1 and getProxy(SettingsProxy):getSkinScaleSetting(arg_87_0.ship, arg_87_0:GetPartStateType(), var_87_1) or 1

			var_87_0.localScale = Vector3(var_87_2, var_87_2, var_87_2)
		end
	end
end

function var_0_0.SavePartScaleData(arg_88_0)
	if not arg_88_0.partScaleList or #arg_88_0.partScaleList == 0 then
		return
	end

	if not arg_88_0.ship then
		return
	end

	for iter_88_0 = 1, #arg_88_0.partScaleList do
		local var_88_0 = arg_88_0.partScaleList[iter_88_0]
		local var_88_1 = arg_88_0:GetPartStateType()
		local var_88_2 = var_88_0.name
		local var_88_3 = var_88_0.tf.localScale.x

		getProxy(SettingsProxy):setSkinScaleSetting(arg_88_0.ship, var_88_1, var_88_2, var_88_3)
	end
end

function var_0_0.GetPaintingTransform(arg_89_0)
	return nil
end

function var_0_0.GetPartScaleData(arg_90_0)
	return nil
end

function var_0_0.GetPartStateType(arg_91_0)
	return
end

function var_0_0.Dispose(arg_92_0)
	arg_92_0._renderTargetContainer = nil

	arg_92_0:disposeEvent()

	arg_92_0.isExited = true

	pg.DelegateInfo.Dispose(arg_92_0)

	if arg_92_0.state == var_0_3 then
		arg_92_0:UnLoad()
	end

	arg_92_0.cvLoader:Dispose()

	arg_92_0.cvLoader = nil
	arg_92_0.triggerWhenLoaded = false

	arg_92_0:RemoveTimer()
	arg_92_0:RemoveMoveTimer()
	arg_92_0:RemoveChatTimer()
	arg_92_0:ClearScalePart()
end

function var_0_0.OnLoad(arg_93_0, arg_93_1)
	arg_93_1()
end

function var_0_0.OnUnload(arg_94_0)
	return
end

function var_0_0.OnClick(arg_95_0)
	return
end

function var_0_0.OnLongPress(arg_96_0)
	return
end

function var_0_0.OnTriggerEvent(arg_97_0)
	return
end

function var_0_0.OnTriggerEventAuto(arg_98_0)
	return
end

function var_0_0.OnDisplayWorld(arg_99_0, arg_99_1)
	return
end

function var_0_0.OnFold(arg_100_0, arg_100_1)
	return
end

function var_0_0.OnEnableOrDisableDragAndZoom(arg_101_0, arg_101_1)
	return
end

function var_0_0.OnPause(arg_102_0)
	return
end

function var_0_0.OnResume(arg_103_0)
	return
end

return var_0_0
