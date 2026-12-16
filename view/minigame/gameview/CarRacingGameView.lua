local var_0_0 = class("CarRacingGameView", import("..BaseMiniGameView"))
local var_0_1 = 91

function var_0_0.getUIName(arg_1_0)
	return "CarRacingGameUI"
end

function var_0_0.initEvent(arg_2_0)
	if not arg_2_0.handle then
		arg_2_0.handle = UpdateBeat:CreateListener(arg_2_0.OnUpdate, arg_2_0)

		UpdateBeat:AddListener(arg_2_0.handle)
	end

	arg_2_0:bind(CarRacingGameCarMgr.ALL_FINISH, function()
		arg_2_0._gameVo:SetFinishTime()

		arg_2_0.allFinish = true
	end)
	arg_2_0:bind(CarRacingGameCarMgr.ALL_STOP, function()
		arg_2_0.allStop = true

		if arg_2_0.finishEndEffect == true then
			arg_2_0:onGameOver()
		end
	end)
	arg_2_0:bind(CarRacingGameScene.FINISH_END_EFFECT, function()
		arg_2_0.finishEndEffect = true

		if arg_2_0.allStop == true then
			arg_2_0:onGameOver()
		end
	end)
	arg_2_0:bind(CarRacingGamePopUI.COUNT_DOWN, function()
		arg_2_0:gameStart()
	end)
	arg_2_0:bind(CarRacingGamePopUI.PAUSE_GAME, function(arg_7_0, arg_7_1)
		if arg_7_1 then
			arg_2_0:pauseGame()
		else
			arg_2_0:resumeGame()
		end
	end)
	arg_2_0:bind(CarRacingGamePopUI.LEAVE_GAME, function()
		arg_2_0:closeView()
	end)
	arg_2_0:bind(CarRacingGamePopUI.BACK_MENU, function()
		arg_2_0:closeView()
	end)
	arg_2_0:bind(CarRacingGameConst.ADD_TASK, function(arg_10_0, arg_10_1)
		arg_2_0._taskQue:push(arg_10_1)
	end)
	arg_2_0:bind(CarRacingGameConst.USE_TASK, function()
		arg_2_0._taskQue:pop()
	end)
end

function var_0_0.didEnter(arg_12_0)
	arg_12_0:initEvent()

	arg_12_0._gameVo = CarRacingGameVo.New()

	arg_12_0._gameVo:SetBestTime(CarRacingGameHelper.GetBestTime())

	arg_12_0._taskQue = CrossRoadGameQue.New()
	arg_12_0.menuUI = findTF(arg_12_0._tf, "ui/menuUI")
	arg_12_0._menuParent = arg_12_0.menuUI.parent
	arg_12_0._menuOverlaid = false
	arg_12_0.gamingUI = findTF(arg_12_0._tf, "ui/gamingUI")
	arg_12_0.menuUIBg = findTF(arg_12_0._tf, "ui/bg")

	setActive(findTF(arg_12_0._tf, "tpl"), false)
	setActive(findTF(arg_12_0._tf, "clickMask"), false)

	arg_12_0.popUI = CarRacingGamePopUI.New(arg_12_0._tf, arg_12_0, arg_12_0._gameVo)
	arg_12_0.gameScene = CarRacingGameScene.New(arg_12_0._tf, arg_12_0, arg_12_0._gameVo)
	arg_12_0._bestTime = findTF(arg_12_0.gamingUI, "top/time/best_time/Text")
	arg_12_0._thisTime = findTF(arg_12_0.gamingUI, "top/time/this_time/Text")
	arg_12_0.head = findTF(arg_12_0.gamingUI, "top/head")
	arg_12_0.chatHead = findTF(arg_12_0.head, "charater")
	arg_12_0.chatText = findTF(arg_12_0.head, "talk/Text")
	arg_12_0.Camera_toggle = findTF(arg_12_0.gamingUI, "top/Camera_toggle")
	arg_12_0.CameraText = findTF(arg_12_0.Camera_toggle, "bg/Text")
	arg_12_0.allFinish = false
	arg_12_0.allStop = false
	arg_12_0.finishEndEffect = false

	arg_12_0:InitMenu()
	arg_12_0:showMenu()
end

function var_0_0.InitMenu(arg_13_0)
	onButton(arg_13_0, findTF(arg_13_0.menuUI, "ui/btnStart"), function()
		arg_13_0:readyStart()
	end, SFX_CONFIRM)
	onButton(arg_13_0, findTF(arg_13_0.menuUI, "ui/btnBack"), function()
		arg_13_0:HideMenu()
		arg_13_0:closeView()
	end, SFX_CANCEL)
	onButton(arg_13_0, findTF(arg_13_0.menuUI, "ui/btnRule"), function()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.carracing_minigame_help.tip
		})
	end, SFX_CANCEL)
	onButton(arg_13_0, findTF(arg_13_0.gamingUI, "back"), function()
		if arg_13_0._state == "playing" then
			arg_13_0.popUI:PopLeaveUI()
		end
	end, SFX_CANCEL)
	onButton(arg_13_0, findTF(arg_13_0.gamingUI, "pause"), function()
		if arg_13_0._state == "playing" then
			arg_13_0.popUI:PopPauseUI()
		end
	end, SFX_CONFIRM)
	setText(arg_13_0.CameraText, i18n("CarRacingGame_Settlement_Time_Text"))
	onToggle(arg_13_0, arg_13_0.Camera_toggle, function(arg_19_0)
		local var_19_0 = CarRacingGameConst.SET_CAMERA_AUTO

		if PlayerPrefs.GetInt(var_19_0, 0) == 1 == arg_19_0 then
			return
		end

		arg_13_0:SwitchKey(var_19_0, arg_19_0)
	end, SFX_CONFIRM)
end

function var_0_0.showMenu(arg_20_0)
	arg_20_0._state = "menu"

	arg_20_0.popUI:ClearUI()
	setActive(arg_20_0.menuUI, true)
	setActive(arg_20_0.menuUIBg, true)

	if not arg_20_0._menuOverlaid then
		pg.UIMgr.GetInstance():BlurPanel(arg_20_0.menuUI)

		arg_20_0._menuOverlaid = true
	end

	setActive(arg_20_0.gamingUI, false)

	local var_20_0 = getProxy(PlayerProxy):getRawData().id
	local var_20_1 = CarRacingGameConst.FIRST_CLICK_GAME .. "_" .. var_20_0

	if not PlayerPrefs.HasKey(var_20_1) then
		arg_20_0:SwitchKey(var_20_1, true)
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.carracing_minigame_help.tip
		})
	end
end

function var_0_0.HideMenu(arg_21_0)
	if arg_21_0._menuOverlaid then
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_21_0.menuUI, arg_21_0._menuParent)

		arg_21_0._menuOverlaid = false
	end

	if arg_21_0.menuUI then
		setActive(arg_21_0.menuUI, false)
	end

	if arg_21_0.menuUIBg then
		setActive(arg_21_0.menuUIBg, false)
	end
end

function var_0_0.readyStart(arg_22_0)
	if arg_22_0._state ~= "menu" then
		return
	end

	arg_22_0._gameVo:Prepare()

	arg_22_0.allFinish = false
	arg_22_0.allStop = false
	arg_22_0.finishEndEffect = false

	arg_22_0._gameVo:SetBestTime(CarRacingGameHelper.GetBestTime())

	arg_22_0._state = "countdown"

	local var_22_0 = CarRacingGameConst.SET_CAMERA_AUTO

	if not PlayerPrefs.HasKey(var_22_0) then
		arg_22_0:SwitchKey(var_22_0, true)
	end

	triggerToggle(arg_22_0.Camera_toggle, PlayerPrefs.GetInt(var_22_0, 0) == 1)
	arg_22_0:HideMenu()
	setActive(arg_22_0.gamingUI, true)
	arg_22_0.popUI:ReadyStart()
	arg_22_0.gameScene:Prepare()
end

function var_0_0.gameStart(arg_23_0)
	if arg_23_0._state ~= "countdown" then
		return
	end

	arg_23_0._gameVo:SetPaused(false)
	arg_23_0._gameVo:SetSettlement(false)

	arg_23_0._state = "playing"
	arg_23_0._hasPlayed = true
	arg_23_0._playRecordSubmitted = false

	setActive(arg_23_0.head, false)
	arg_23_0:RefreshTime()
end

function var_0_0.pauseGame(arg_24_0)
	if arg_24_0._state ~= "playing" then
		return
	end

	arg_24_0._gameVo:SetPaused(true)

	arg_24_0._state = "paused"
end

function var_0_0.resumeGame(arg_25_0)
	if arg_25_0._state ~= "paused" then
		return
	end

	arg_25_0._gameVo:SetPaused(false)

	arg_25_0._state = "playing"
end

function var_0_0.OnUpdate(arg_26_0)
	arg_26_0:gameStep()
end

function var_0_0.gameStep(arg_27_0)
	if arg_27_0._state ~= "playing" then
		return
	end

	arg_27_0.gameScene:Step()
	arg_27_0:RefreshTime()
	arg_27_0:RefreshHead()
end

function var_0_0.RefreshTime(arg_28_0)
	if arg_28_0.allFinish then
		return
	end

	local var_28_0 = CarRacingGameHelper.GetTimeHHMM(arg_28_0._gameVo:GetBestTime())
	local var_28_1 = CarRacingGameHelper.GetTimeHHMM(arg_28_0._gameVo:GetElapsedTime())

	setText(arg_28_0._bestTime, var_28_0)
	setText(arg_28_0._thisTime, var_28_1)
end

function var_0_0.RefreshHead(arg_29_0)
	local var_29_0 = arg_29_0._gameVo:GetTaskShowTime()
	local var_29_1 = arg_29_0._gameVo:GetElapsedTime()

	if var_29_1 < var_29_0 then
		return
	end

	if arg_29_0._taskQue:empty() then
		setActive(arg_29_0.head, false)
	else
		setActive(arg_29_0.head, true)

		local var_29_2 = arg_29_0._taskQue:head()
		local var_29_3 = pg.activity_event_racing_chat[var_29_2]
		local var_29_4 = var_29_3.show_time / 1000

		setText(arg_29_0.chatText, var_29_3.text)
		LoadImageSpriteAsync("qicon/" .. var_29_3.character, "", arg_29_0.chatHead)
		arg_29_0._taskQue:pop()
		arg_29_0._gameVo:SetTaskShowTime(var_29_4 + var_29_1)
	end
end

function var_0_0.SubmitPlayRecord(arg_30_0)
	if not arg_30_0._hasPlayed or arg_30_0._playRecordSubmitted then
		return
	end

	arg_30_0._playRecordSubmitted = true
	arg_30_0._playRecordPending = arg_30_0:GetMGHubData().count > 0

	arg_30_0:SendSuccess(0)
end

function var_0_0.closeView(arg_31_0)
	if arg_31_0._exitCommitted or arg_31_0._state == "closed" then
		return
	end

	arg_31_0._exitRequested = true
	arg_31_0._state = "exiting"

	if arg_31_0._gameVo then
		arg_31_0._gameVo:SetPaused(true)
	end

	arg_31_0:SubmitPlayRecord()

	if arg_31_0._playRecordPending or arg_31_0._exitCommitted then
		return
	end

	arg_31_0._exitCommitted = true

	var_0_0.super.closeView(arg_31_0)
end

function var_0_0.OnGetAwardDone(arg_32_0, arg_32_1)
	if not arg_32_0._playRecordPending then
		return
	end

	if arg_32_1.hubid ~= arg_32_0:GetMGHubData().id or arg_32_1.cmd ~= MiniGameOPCommand.CMD_COMPLETE then
		return
	end

	arg_32_0._playRecordPending = false

	if arg_32_0._exitRequested then
		arg_32_0:closeView()
	end
end

function var_0_0.onGameOver(arg_33_0)
	if arg_33_0._state ~= "playing" and arg_33_0._state ~= "paused" then
		return
	end

	arg_33_0._gameVo:SetPaused(false)
	arg_33_0._gameVo:SetSettlement(true)

	arg_33_0._state = "settlement"

	local var_33_0 = CarRacingGameHelper.TimeToScore(arg_33_0._gameVo:GetFinishTime())

	getProxy(MiniGameProxy):UpdataHighScore(var_0_1, {
		var_33_0,
		1
	})
	arg_33_0:SubmitPlayRecord()
	arg_33_0._gameVo:SetBestTime(CarRacingGameHelper.GetBestTime())
	arg_33_0:RefreshTime()
	arg_33_0.popUI:PopSettlementUI(true)
	arg_33_0.gameScene:Dispose()
end

function var_0_0.OnApplicationPaused(arg_34_0, arg_34_1)
	if arg_34_1 == false or arg_34_0._state ~= "playing" then
		return
	end

	arg_34_0.popUI:PopPauseUI()
end

function var_0_0.onBackPressed(arg_35_0)
	if arg_35_0._exitRequested then
		return
	end

	if not arg_35_0.popUI then
		return
	end

	if arg_35_0.popUI:BackPressed() then
		return
	end

	if arg_35_0._state == "playing" then
		arg_35_0.popUI:PopLeaveUI()
	elseif arg_35_0._state == "menu" then
		arg_35_0:HideMenu()
		arg_35_0:closeView()
	end
end

function var_0_0.SwitchKey(arg_36_0, arg_36_1, arg_36_2)
	PlayerPrefs.SetInt(arg_36_1, arg_36_2 and 1 or 0)
	PlayerPrefs.Save()
end

function var_0_0.willExit(arg_37_0)
	arg_37_0:HideMenu()

	arg_37_0._state = "closed"

	if arg_37_0.handle then
		UpdateBeat:RemoveListener(arg_37_0.handle)

		arg_37_0.handle = nil
	end

	if arg_37_0.gameScene then
		arg_37_0.gameScene:Dispose()

		arg_37_0.gameScene = nil
	end

	if arg_37_0.popUI then
		arg_37_0.popUI:Dispose()

		arg_37_0.popUI = nil
	end

	if arg_37_0._gameVo then
		arg_37_0._gameVo:Clear()

		arg_37_0._gameVo = nil
	end
end

return var_0_0
