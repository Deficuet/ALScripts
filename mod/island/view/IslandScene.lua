local var_0_0 = class("IslandScene", import(".base.IslandBaseScene"))

var_0_0.ON_INVENTORY_FILTER = "IslandScene:ON_INVENTORY_FILTER"
var_0_0.ON_CHECK_ORDER_EXP_AWARD = "IslandScene:ON_CHECK_ORDER_EXP_AWARD"

function var_0_0.getUIName(arg_1_0)
	return "IslandUI"
end

function var_0_0.loaderInfo(arg_2_0)
	return "island", AutoLoader
end

function var_0_0.preload(arg_3_0, arg_3_1)
	seriesAsync({
		function(arg_4_0)
			var_0_0.super.preload(arg_3_0, arg_4_0)
		end,
		function(arg_5_0)
			IslandTaskActhelper.TriggerActTasks(arg_5_0)
		end,
		function(arg_6_0)
			IslandTaskHelper.FixTaskLinksStory(arg_6_0)
		end
	}, function()
		arg_3_1()
	end)
end

function var_0_0.loadingQueue(arg_8_0)
	return function(arg_9_0)
		pg.SceneAnimMgr.GetInstance():CommonSceneChange("Dorm3DLoading", function(arg_10_0)
			return arg_9_0(arg_10_0)
		end)
	end
end

function var_0_0.GetIsland(arg_11_0)
	return getProxy(IslandProxy):GetIsland()
end

function var_0_0.init(arg_12_0)
	arg_12_0.visitorBtn = arg_12_0._tf:Find("top/visitor")
	arg_12_0.levelPanel = IslandLevelPanel.New(arg_12_0._tf, arg_12_0.event)
	arg_12_0.taskTrackPanel = Island3dTaskTrackPanel.New(arg_12_0._tf:Find("track_container"), arg_12_0.event)
	arg_12_0.awardDisplayPanel = IslandAwardDisplayInMainPanel.New(arg_12_0._tf, arg_12_0.event, setmetatable({
		needAdapt = true
	}, {
		__index = arg_12_0.contextData
	}))
	arg_12_0.btnContainer = IslandMainBtnContainer.New(arg_12_0._tf:Find("top/btn_container"), arg_12_0.event)
end

function var_0_0.didEnter(arg_13_0)
	onButton(arg_13_0, arg_13_0.visitorBtn, function()
		arg_13_0:OpenPage(IslandVisitorPage)
	end, SFX_PANEL)
	arg_13_0:SetUp()

	local var_13_0 = arg_13_0.contextData.resumeCallback

	arg_13_0.contextData.resumeCallback = nil

	existCall(var_13_0)
end

function var_0_0.SetUp(arg_15_0)
	seriesAsync({
		function(arg_16_0)
			arg_15_0:SetDressUpIsEmpty(arg_16_0)
		end
	}, function()
		arg_15_0:StartCore()
	end)
end

function var_0_0.SetNameIfIsEmpty(arg_18_0, arg_18_1)
	if not arg_18_0:GetIsland():IsNew() then
		arg_18_1()

		return
	end

	local var_18_0 = IslandSetNamePage.New(arg_18_0)

	var_18_0:ExecuteAction("Show", function()
		var_18_0:Destroy()
		arg_18_1()
	end)
end

function var_0_0.SetDressUpIsEmpty(arg_20_0, arg_20_1)
	if not arg_20_0:GetIsland():GetDressUpAgency():IsNew() then
		arg_20_1()

		return
	end

	arg_20_0:OpenPage(IslandShipFirstDressupPage, arg_20_1)
end

function var_0_0.AddListeners(arg_21_0)
	arg_21_0:AddListener(GAME.ISLAND_UPGRADE_DONE, arg_21_0.OnUpgrade)
	arg_21_0:AddListener(Island.EXP_ADD, arg_21_0.OnExpChange)
	arg_21_0:AddListener(GAME.ISLAND_SET_NAME_DONE, arg_21_0.OnModifyName)
	arg_21_0:AddListener(GAME.ISLAND_PROSPERITY_AWARD_DONE, arg_21_0.OnGetProsperityAward)
	arg_21_0:AddListener(IslandTaskAgency.TASK_ADDED, arg_21_0.OnAddedTask)
	arg_21_0:AddListener(IslandTaskAgency.TASK_UPDATED, arg_21_0.OnUpdateTask)
	arg_21_0:AddListener(IslandTaskAgency.TASK_REMOVED, arg_21_0.OnRemoveTask)
	arg_21_0:AddListener(IslandAchievementAgency.NEW_CAN_GET, arg_21_0.OnNewAchievementCanGet)
	arg_21_0:AddListener(GAME.ISLAND_FINISH_DELEGATION_DONE, arg_21_0.OnFinishDelegation)
	arg_21_0:AddListener(GAME.ISLAND_UNLOCK_TECH_DONE, arg_21_0.OnUnlockTechnology)
	arg_21_0:AddListener(IslandCharacterAgency.ADD_SHIP, arg_21_0.OnAddShip)
	arg_21_0:AddListener(IslandCharacterAgency.SHIP_LEVEL_UP, arg_21_0.OnShipLevelUp)
	arg_21_0:AddListener(IslandCharacterAgency.SHIP_GET_STATE, arg_21_0.OnShipGetState)
	arg_21_0:AddListener(IslandAblityAgency.UNLOCK_SYSTEM, arg_21_0.OnUnlockSystem)
	arg_21_0:AddListener(IslandVisitorAgency.PLAYER_ADD, arg_21_0.OnVisitorNumChange)
	arg_21_0:AddListener(IslandVisitorAgency.PLAYER_EXIT, arg_21_0.OnVisitorNumChange)
	arg_21_0:AddListener(ISLAND_EX_EVT.ENTER_EDIT_AGORA, arg_21_0.OnAgoraEnterEditMode)
	arg_21_0:AddListener(ISLAND_EX_EVT.EXIT_EDIT_AGORA, arg_21_0.OnAgoraExitEditMode)
	arg_21_0:AddListener(ISLAND_EX_EVT.TRIGGER_TASK, arg_21_0.OnTriggerTask)
	arg_21_0:AddListener(ISLAND_EX_EVT.SUBMIT_TASK, arg_21_0.OnSubmitTask)
	arg_21_0:AddListener(ISLAND_EX_EVT.ADD_TASK_PROGRESS, arg_21_0.OnAddTaskProgress)
	arg_21_0:AddListener(ISLAND_EX_EVT.PLAY_STORY, arg_21_0.OnPlayStory)
	arg_21_0:AddListener(ISLAND_EX_EVT.SWITCH_MAP, arg_21_0.OnSwitchMap)
	arg_21_0:AddListener(ISLAND_EX_EVT.SEEK_GAME_START, arg_21_0.OnSeekGameStart)
	arg_21_0:AddListener(ISLAND_EX_EVT.SEEK_GAME_END, arg_21_0.OnSeekGameEnd)
	arg_21_0:AddListener(ISLAND_EX_EVT.ENTER_FISH_POINT, arg_21_0.OnEnterFishPoint)
	arg_21_0:AddListener(ISLAND_EX_EVT.EXIT_FISH_POINT, arg_21_0.OnExitFishPoint)
	arg_21_0:AddListener(ISLAND_EX_EVT.APPROACH_OBJECT, arg_21_0.OnApproachObject)
	arg_21_0:AddListener(ISLAND_EX_EVT.PLAY_PERFORMANCE, arg_21_0.OnPlayPerformance)
	arg_21_0:AddListener(ISLAND_EX_EVT.SHOW_INTERACTION, arg_21_0.OnShowInteraction)
	arg_21_0:AddListener(ISLAND_EX_EVT.SWITCH_MAP_BY_POINT, arg_21_0.OnSwitchMapByPoint)
	arg_21_0:AddListener(ISLAND_EX_EVT.NAV_PATH, arg_21_0.OnStartNavPath)
	arg_21_0:AddListener(ISLAND_EX_EVT.NAV_PATH_DONE, arg_21_0.OnNavPathDone)
end

function var_0_0.RemoveListeners(arg_22_0)
	arg_22_0:RemoveListener(GAME.ISLAND_UPGRADE_DONE, arg_22_0.OnUpgrade)
	arg_22_0:RemoveListener(Island.EXP_ADD, arg_22_0.OnExpChange)
	arg_22_0:RemoveListener(GAME.ISLAND_SET_NAME_DONE, arg_22_0.OnModifyName)
	arg_22_0:RemoveListener(GAME.ISLAND_PROSPERITY_AWARD_DONE, arg_22_0.OnGetProsperityAward)
	arg_22_0:RemoveListener(IslandTaskAgency.TASK_ADDED, arg_22_0.OnAddedTask)
	arg_22_0:RemoveListener(IslandTaskAgency.TASK_UPDATED, arg_22_0.OnUpdateTask)
	arg_22_0:RemoveListener(IslandTaskAgency.TASK_REMOVED, arg_22_0.OnRemoveTask)
	arg_22_0:RemoveListener(IslandAchievementAgency.NEW_CAN_GET, arg_22_0.OnNewAchievementCanGet)
	arg_22_0:RemoveListener(GAME.ISLAND_FINISH_DELEGATION_DONE, arg_22_0.OnFinishDelegation)
	arg_22_0:RemoveListener(GAME.ISLAND_UNLOCK_TECH_DONE, arg_22_0.OnUnlockTechnology)
	arg_22_0:RemoveListener(IslandCharacterAgency.ADD_SHIP, arg_22_0.OnAddShip)
	arg_22_0:RemoveListener(IslandCharacterAgency.SHIP_LEVEL_UP, arg_22_0.OnShipLevelUp)
	arg_22_0:RemoveListener(IslandCharacterAgency.SHIP_GET_STATE, arg_22_0.OnShipGetState)
	arg_22_0:RemoveListener(IslandAblityAgency.UNLOCK_SYSTEM, arg_22_0.OnUnlockSystem)
	arg_22_0:RemoveListener(IslandVisitorAgency.PLAYER_ADD, arg_22_0.OnVisitorNumChange)
	arg_22_0:RemoveListener(IslandVisitorAgency.PLAYER_EXIT, arg_22_0.OnVisitorNumChange)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.ENTER_EDIT_AGORA, arg_22_0.OnAgoraEnterEditMode)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.EXIT_EDIT_AGORA, arg_22_0.OnAgoraExitEditMode)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.TRIGGER_TASK, arg_22_0.OnTriggerTask)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.SUBMIT_TASK, arg_22_0.OnSubmitTask)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.ADD_TASK_PROGRESS, arg_22_0.OnAddTaskProgress)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.PLAY_STORY, arg_22_0.OnPlayStory)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.SWITCH_MAP, arg_22_0.OnSwitchMap)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.SEEK_GAME_START, arg_22_0.OnSeekGameStart)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.SEEK_GAME_END, arg_22_0.OnSeekGameEnd)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.ENTER_FISH_POINT, arg_22_0.OnEnterFishPoint)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.EXIT_FISH_POINT, arg_22_0.OnExitFishPoint)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.APPROACH_OBJECT, arg_22_0.OnApproachObject)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.PLAY_PERFORMANCE, arg_22_0.OnPlayPerformance)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.SHOW_INTERACTION, arg_22_0.OnShowInteraction)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.SWITCH_MAP_BY_POINT, arg_22_0.OnSwitchMapByPoint)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.NAV_PATH, arg_22_0.OnStartNavPath)
	arg_22_0:RemoveListener(ISLAND_EX_EVT.NAV_PATH_DONE, arg_22_0.OnNavPathDone)
end

function var_0_0.OnEnterFishPoint(arg_23_0)
	arg_23_0:TryDisVisible()
end

function var_0_0.OnExitFishPoint(arg_24_0)
	arg_24_0:TryVisible()
end

function var_0_0.OnOpenAnimatonOpPage(arg_25_0)
	arg_25_0.btnContainer:ActiveOrDisactive(false)
end

function var_0_0.OnCloseAnimatonOpPage(arg_26_0)
	arg_26_0.btnContainer:ActiveOrDisactive(true)
end

function var_0_0.OnStartNavPath(arg_27_0, arg_27_1)
	if arg_27_1 then
		pg.m02:sendNotification(GAME.STORY_UPDATE, {
			storyId = arg_27_1
		})
	end
end

function var_0_0.OnNavPathDone(arg_28_0, arg_28_1)
	arg_28_0:GetIsland():DispatchEvent(IslandProxy.END_PATHFINDER)
end

function var_0_0.OnExpChange(arg_29_0)
	arg_29_0.levelPanel:ExecuteAction("UpdateIslandInfo")
end

function var_0_0.ShowExpAdd(arg_30_0, arg_30_1, arg_30_2)
	arg_30_0.levelPanel:ExecuteAction("ShowExpAdd", arg_30_1, arg_30_2)
end

function var_0_0.OnSwitchMapByPoint(arg_31_0, arg_31_1)
	local var_31_0 = arg_31_1.mapId

	arg_31_0:GetIsland():SetLastExitPosition(arg_31_1.mapId, arg_31_1.position, arg_31_1.rotation)
	arg_31_0:emit(IslandBaseMediator.SWITCH_MAP, var_31_0)
end

function var_0_0.OnShowInteraction(arg_32_0, arg_32_1)
	IslandGuideChecker.CheckOnShowInteraction(arg_32_1)
end

function var_0_0.OnPlayPerformance(arg_33_0, arg_33_1)
	arg_33_0:PlayPerformance(arg_33_1)
end

function var_0_0.OnSeekGameStart(arg_34_0)
	arg_34_0:TryDisVisible()
end

function var_0_0.OnSeekGameEnd(arg_35_0)
	arg_35_0:TryVisible()
end

function var_0_0.OnSwitchMap(arg_36_0, arg_36_1)
	local var_36_0 = pg.island_world_objects[arg_36_1].mapId

	arg_36_0:emit(IslandBaseMediator.SWITCH_MAP, var_36_0, arg_36_1)
end

function var_0_0.OnPlayStory(arg_37_0, arg_37_1)
	arg_37_0:PlayStory(arg_37_1)
end

function var_0_0.OnTriggerTask(arg_38_0, arg_38_1)
	local var_38_0 = arg_38_0:GetIsland():GetTaskAgency():GetFutureTask(arg_38_1)

	if var_38_0 and var_38_0:IsUnlock() then
		arg_38_0:emit(IslandMediator.ON_ACCEPT_TASK, {
			arg_38_1
		})
	end
end

function var_0_0.OnSubmitTask(arg_39_0, arg_39_1)
	local var_39_0 = arg_39_0:GetIsland():GetTaskAgency():GetTask(arg_39_1)

	if var_39_0 and var_39_0:IsFinish() then
		arg_39_0:emit(IslandMediator.ON_SUBMIT_TASK, arg_39_1)
	end
end

function var_0_0.OnAddTaskProgress(arg_40_0, arg_40_1, arg_40_2)
	IslandTaskHelper.UpdateClientTaskProgress(arg_40_1, arg_40_2)
end

function var_0_0.OnApproachObject(arg_41_0, arg_41_1)
	IslandTaskHelper.OnApproach(arg_41_1)
end

function var_0_0.OnUpdateTrackTask(arg_42_0, arg_42_1, arg_42_2)
	if arg_42_2 == IslandTaskTrackCard.TYPES.MAIN then
		arg_42_0.mainTraceTaskId = arg_42_1
	elseif arg_42_2 == IslandTaskTrackCard.TYPES.OTHER then
		arg_42_0.otherTraceTaskId = arg_42_1
	end

	if arg_42_0.mainTraceTaskId and arg_42_0.mainTraceTaskId ~= 0 or arg_42_0.otherTraceTaskId and arg_42_0.otherTraceTaskId ~= 0 then
		arg_42_0.taskTrackPanel:ExecuteAction("Show")
	end

	arg_42_0.btnContainer:OnTrackTaskChange()
end

function var_0_0.OnAddedTask(arg_43_0, arg_43_1)
	arg_43_0.btnContainer:OnTaskUpdate()
end

function var_0_0.OnUpdateTask(arg_44_0, arg_44_1)
	if arg_44_0.mainTraceTaskId and arg_44_0.mainTraceTaskId == arg_44_1.id then
		arg_44_0.taskTrackPanel:ExecuteAction("UpdateProgress", IslandTaskTrackCard.TYPES.MAIN)
		arg_44_0.btnContainer:OnTrackTaskChange()
	elseif arg_44_0.otherTraceTaskId and arg_44_0.otherTraceTaskId == arg_44_1.id then
		arg_44_0.taskTrackPanel:ExecuteAction("UpdateProgress", IslandTaskTrackCard.TYPES.OTHER)
		arg_44_0.btnContainer:OnTrackTaskChange()
	end

	arg_44_0.btnContainer:OnTaskUpdate()
end

function var_0_0.OnRemoveTask(arg_45_0, arg_45_1)
	if arg_45_0.mainTraceTaskId and arg_45_0.mainTraceTaskId == arg_45_1.id then
		arg_45_0.taskTrackPanel:ExecuteAction("RemoveTask", IslandTaskTrackCard.TYPES.MAIN)
		arg_45_0.btnContainer:OnTrackTaskChange()
	elseif arg_45_0.otherTraceTaskId and arg_45_0.otherTraceTaskId == arg_45_1.id then
		arg_45_0.taskTrackPanel:ExecuteAction("RemoveTask", IslandTaskTrackCard.TYPES.OTHER)
		arg_45_0.btnContainer:OnTrackTaskChange()
	end

	arg_45_0.btnContainer:OnTaskUpdate()
end

function var_0_0.UpdateTaskInfo(arg_46_0)
	local var_46_0 = arg_46_0:GetIsland():GetTaskAgency():GetMainTraceTask()
	local var_46_1 = arg_46_0:GetIsland():GetTaskAgency():GetTraceTask()

	if var_46_0 then
		arg_46_0.mainTraceTaskId = var_46_0.id
	end

	if var_46_1 then
		arg_46_0.otherTraceTaskId = var_46_1.id
	end

	if arg_46_0.otherTraceTaskId and arg_46_0.otherTraceTaskId ~= 0 or arg_46_0.mainTraceTaskId and arg_46_0.mainTraceTaskId ~= 0 then
		arg_46_0.taskTrackPanel:ExecuteAction("Show")
	else
		arg_46_0.taskTrackPanel:ExecuteAction("Hide")
	end

	arg_46_0.btnContainer:OnTrackTaskChange()
	arg_46_0.btnContainer:OnTaskUpdate()
end

function var_0_0.OnSetUpCore(arg_47_0, arg_47_1, arg_47_2)
	arg_47_0.approachSpawnPointId = arg_47_2

	arg_47_0.btnContainer:ActiveOrDisactive(true)
end

function var_0_0.OnAgoraEnterEditMode(arg_48_0)
	setActive(arg_48_0._tf, false)
end

function var_0_0.OnAgoraExitEditMode(arg_49_0)
	setActive(arg_49_0._tf, true)
end

function var_0_0.OnShipGetState(arg_50_0, arg_50_1)
	local var_50_0 = arg_50_1.ship
	local var_50_1 = arg_50_1.status
	local var_50_2 = var_50_0:GetName()

	arg_50_0:ShowToast({
		type = IslandToast.TYPE_STATE,
		content = i18n("island_toast_status", var_50_1:GetName(), var_50_2)
	})
end

function var_0_0.OnShipLevelUp(arg_51_0, arg_51_1)
	local var_51_0 = arg_51_1:GetName()
	local var_51_1 = arg_51_1:GetLevel()

	arg_51_0:ShowToast({
		content = i18n("island_toast_level", var_51_1, var_51_0)
	})
end

function var_0_0.OnAddShip(arg_52_0, arg_52_1)
	local var_52_0 = arg_52_1:GetName()
	local var_52_1 = arg_52_0:GetIsland():GetName()

	arg_52_0:ShowToast({
		content = i18n("island_toast_ship", var_52_1, var_52_0)
	})
end

function var_0_0.OnNewAchievementCanGet(arg_53_0, arg_53_1)
	if not IslandMainBtnTipHelper.IsUnlock("achievement") then
		return
	end

	arg_53_0:ShowToast({
		content = i18n("island_achv_finish_tip", arg_53_1:getConfig("name"))
	})
end

function var_0_0.OnFinishDelegation(arg_54_0)
	arg_54_0.btnContainer:OnFinishDelegation()
end

function var_0_0.OnUnlockTechnology(arg_55_0)
	arg_55_0.btnContainer:OnUnlockTechnology()
end

function var_0_0.OnUpgrade(arg_56_0, arg_56_1)
	arg_56_0.levelPanel:ExecuteAction("UpdateTip")
	arg_56_0.levelPanel:ExecuteAction("UpdateIslandInfo")

	local var_56_0 = {}

	seriesAsync({
		function(arg_57_0)
			arg_56_0:OpenPage(IslandUpgradeDisplayPage, arg_56_1.dropData.abilitys, arg_57_0)
		end,
		function(arg_58_0)
			arg_56_0:DisplaySystemUnlock(arg_56_1.dropData.abilitys, arg_58_0)
		end
	}, arg_56_1.callback)
end

function var_0_0.OnModifyName(arg_59_0)
	arg_59_0.levelPanel:ExecuteAction("UpdateIslandInfo")
end

function var_0_0.OnGetProsperityAward(arg_60_0)
	arg_60_0.levelPanel:ExecuteAction("UpdateTip")
end

function var_0_0.OnUnlockSystem(arg_61_0, arg_61_1)
	arg_61_0.btnContainer:OnUnlockSystem(arg_61_1)
	switch(arg_61_1, {
		[pg.island_set.main_page_function_unlock.key_value_varchar[1]] = function()
			arg_61_0.levelPanel:ExecuteAction("Show")
		end,
		[pg.island_set.main_page_function_unlock.key_value_varchar[2]] = function()
			arg_61_0.unlockTask = true

			arg_61_0.taskTrackPanel:ExecuteAction("SetUnlock")
			arg_61_0:UpdateTaskInfo()
		end,
		[pg.island_set.main_page_function_unlock.key_value_varchar[3]] = function()
			setActive(arg_61_0.visitorBtn, true)
			arg_61_0:UpdateVisitorBtn()
		end
	}, function()
		return
	end)
end

function var_0_0.OnVisitorNumChange(arg_66_0)
	arg_66_0:UpdateVisitorBtn()
end

function var_0_0.OnSceneLoaded(arg_67_0)
	arg_67_0:HandleAwardDisplay({})
	var_0_0.super.OnSceneLoaded(arg_67_0)

	local var_67_0 = arg_67_0:GetIsland():GetAblityAgency()

	if var_67_0:HasAbility(pg.island_set.main_page_function_unlock.key_value_varchar[1]) then
		arg_67_0.levelPanel:ExecuteAction("Show")
	end

	arg_67_0.unlockTask = var_67_0:HasAbility(pg.island_set.main_page_function_unlock.key_value_varchar[2])

	if arg_67_0.unlockTask then
		arg_67_0:UpdateTaskInfo()
	end

	local var_67_1 = var_67_0:HasAbility(pg.island_set.main_page_function_unlock.key_value_varchar[3])

	setActive(arg_67_0.visitorBtn, var_67_1)

	if var_67_1 then
		arg_67_0:UpdateVisitorBtn()
	end

	if arg_67_0.approachSpawnPointId then
		arg_67_0:OnApproachObject(arg_67_0.approachSpawnPointId)

		arg_67_0.approachSpawnPointId = nil
	end

	arg_67_0:SequenceCheck()
end

function var_0_0.SequenceCheck(arg_68_0)
	seriesAsync({
		function(arg_69_0)
			if pg.NewStoryMgr.GetInstance():IsPlayed("ISLAND1001001_1") then
				arg_69_0()
			else
				arg_68_0:PlayPerformance({
					name = "ISLANDPERFORMANCE1",
					callback = arg_69_0
				})
			end
		end,
		function(arg_70_0)
			arg_68_0:SeasonResetCheck(arg_70_0)
		end,
		function(arg_71_0)
			local var_71_0, var_71_1, var_71_2 = arg_68_0:GetIsland():GetSeasonAgency():IsShowResetTip()

			if var_71_0 then
				local var_71_3 = var_71_1 > 0 and i18n("island_season_window_end2", var_71_1) or i18n("island_season_window_end")

				arg_68_0:ShowMsgbox({
					hideNo = true,
					type = IslandMsgBox.TYPE_SEASON_TIP,
					tipTitle = var_71_3,
					content = i18n("island_season_window_rule"),
					onHide = function()
						arg_68_0:GetIsland():GetSeasonAgency():SetResetTipFlag(var_71_1)
						arg_71_0()
					end
				})
			else
				arg_71_0()
			end
		end,
		function(arg_73_0)
			local var_73_0 = arg_68_0:GetIsland():GetTicketAgency():GetExpiredTickets()

			if #var_73_0 > 0 then
				arg_68_0:emit(IslandMediator.REMOVE_EXPIRED_TICKETS, var_73_0, arg_73_0)
			else
				arg_73_0()
			end
		end,
		function(arg_74_0)
			local var_74_0 = arg_68_0:GetIsland():GetTicketAgency():GetExpireRemindTickets()

			if #var_74_0 > 0 then
				arg_68_0:ShowMsgbox({
					hideNo = true,
					type = IslandMsgBox.TYPE_TICKET_EXPIRED,
					body = {
						type = IslandTicketExpiredMsgBoxWindow.TYPES.REMIND,
						tickets = var_74_0
					},
					onHide = function()
						arg_68_0:GetIsland():GetTicketAgency():SetRemindFlag()
						arg_74_0()
					end
				})
			else
				arg_74_0()
			end
		end,
		function(arg_76_0)
			arg_68_0:GetIsland():GetTaskAgency():TrySubmitAutoTasks(arg_76_0)
		end,
		function(arg_77_0)
			arg_68_0:GetIsland():GetTaskAgency():TryAcceptAutoTasks(arg_77_0)
		end
	}, function()
		IslandGuideChecker.CheckOnLoaded(arg_68_0:GetIsland():GetMapId())
	end)
end

function var_0_0.SeasonResetCheck(arg_79_0, arg_79_1)
	local var_79_0, var_79_1 = IslandSeasonAgency.CheckReset()

	if var_79_0 then
		seriesAsync({
			function(arg_80_0)
				arg_79_0:ShowMsgbox({
					hideNo = true,
					type = IslandMsgBox.TYPE_COMMON,
					content = i18n("island_season_reset"),
					onHide = arg_80_0
				})
			end
		}, function()
			arg_79_0:ShowMsgbox({
				type = IslandMsgBox.TYPE_SEASON_RESET,
				body = var_79_1,
				onHide = arg_79_1
			})
		end)
	else
		arg_79_1()
	end
end

function var_0_0.UpdateVisitorBtn(arg_82_0)
	setText(arg_82_0.visitorBtn:Find("num"), arg_82_0:GetIsland():GetVisitorAgency():GetVisitorCnt())
	setText(arg_82_0.visitorBtn:Find("Text"), i18n("island_visitor_button"))
end

function var_0_0.UpdateMainAwardReward(arg_83_0, arg_83_1)
	arg_83_0.awardDisplayPanel:ExecuteAction("ShowAwards", arg_83_1)
end

function var_0_0.OnUnloadScene(arg_84_0)
	return
end

function var_0_0.OnVisible(arg_85_0)
	arg_85_0:UpdateTaskInfo()
	arg_85_0.btnContainer:Flush()

	if not arg_85_0:GetSubView(IslandStoryMgr):IsRunning() and not arg_85_0.poppingQueue:AnyPlayerIsRunning() then
		IslandGuideChecker.CheckOnLoaded(arg_85_0:GetIsland():GetMapId())
	end
end

function var_0_0.willExit(arg_86_0)
	if arg_86_0.btnContainer then
		arg_86_0.btnContainer:Dispose()

		arg_86_0.btnContainer = nil
	end

	if arg_86_0.levelPanel then
		arg_86_0.levelPanel:Destroy()

		arg_86_0.levelPanel = nil
	end

	if arg_86_0.taskTrackPanel then
		arg_86_0.taskTrackPanel:Destroy()

		arg_86_0.taskTrackPanel = nil
	end

	if arg_86_0.awardDisplayPanel then
		arg_86_0.awardDisplayPanel:Destroy()

		arg_86_0.awardDisplayPanel = nil
	end
end

function var_0_0.onBackPressed(arg_87_0)
	if arg_87_0.sceneMgr:GetPage(IslandCheaterTavernMainPage) then
		pg.m02:sendNotification(IslandProxy.PRESS_BACK)

		return
	end

	var_0_0.super.onBackPressed(arg_87_0)
end

return var_0_0
