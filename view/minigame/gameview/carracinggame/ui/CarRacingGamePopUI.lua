local var_0_0 = class("CarRacingGamePopUI")

var_0_0.COUNT_DOWN = "CarRacingGamePopUI:COUNT_DOWN"
var_0_0.PAUSE_GAME = "CarRacingGamePopUI:PAUSE_GAME"
var_0_0.LEAVE_GAME = "CarRacingGamePopUI:LEAVE_GAME"
var_0_0.BACK_MENU = "CarRacingGamePopUI:BACK_MENU"

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_0._event = arg_1_2
	arg_1_0._panels = {}
	arg_1_0._gameVo = arg_1_3
	arg_1_0.countUI = arg_1_0:CreatePopup(arg_1_1, "CountUI")
	arg_1_0.pauseUI = arg_1_0:CreatePopup(arg_1_1, "PauseUI")
	arg_1_0.leaveUI = arg_1_0:CreatePopup(arg_1_1, "LeaveUI")
	arg_1_0.settlementUI = arg_1_0:CreatePopup(arg_1_1, "SettleMentUI")

	local var_1_0 = "ad/desc"

	arg_1_0.countUI:SetEndEvent(function()
		arg_1_0:ClearUI()
		arg_1_0._event:emit(var_0_0.COUNT_DOWN)
	end)
	arg_1_0.pauseUI:SetTFText(var_1_0, i18n("CarRacingGame_Pause_Text"))
	arg_1_0.pauseUI:BindButton("ad/btnConfirm", function()
		arg_1_0:ResumeGame()
	end)
	arg_1_0.leaveUI:SetTFText(var_1_0, i18n("CarRacingGame_Leave_Text"))
	arg_1_0.leaveUI:BindButton("ad/btnConfirm", function()
		arg_1_0:ClearUI()
		arg_1_0._event:emit(var_0_0.LEAVE_GAME)
	end, SFX_CANCEL)
	arg_1_0.leaveUI:BindButton("ad/btnCancel", function()
		arg_1_0:ResumeGame()
	end, SFX_CANCEL)
	arg_1_0.settlementUI:BindButton("ad/btnOver", function()
		arg_1_0:ClearUI()
		arg_1_0._event:emit(var_0_0.BACK_MENU)
	end)
end

function var_0_0.CreatePopup(arg_7_0, arg_7_1, arg_7_2)
	local var_7_0 = CarRacingGamePopup.New(findTF(arg_7_1, "pop/" .. arg_7_2), arg_7_0._event)

	table.insert(arg_7_0._panels, var_7_0)

	return var_7_0
end

function var_0_0.ShowPopup(arg_8_0, arg_8_1, arg_8_2)
	if arg_8_2 == false then
		arg_8_1:Show(false)

		return
	end

	arg_8_0:ClearUI()
	arg_8_1:Show(true)
end

function var_0_0.ReadyStart(arg_9_0)
	arg_9_0:PopCountUI(true)
end

function var_0_0.PopCountUI(arg_10_0, arg_10_1)
	arg_10_0:ShowPopup(arg_10_0.countUI, arg_10_1)
end

function var_0_0.PopPauseUI(arg_11_0)
	arg_11_0:ShowPopup(arg_11_0.pauseUI, true)
	arg_11_0._event:emit(var_0_0.PAUSE_GAME, true)
end

function var_0_0.PopLeaveUI(arg_12_0)
	arg_12_0:ShowPopup(arg_12_0.leaveUI, true)
	arg_12_0._event:emit(var_0_0.PAUSE_GAME, true)
end

function var_0_0.PopSettlementUI(arg_13_0, arg_13_1)
	local var_13_0 = CarRacingGameHelper.GetTimeHHMM(arg_13_0._gameVo:GetBestTime())
	local var_13_1 = CarRacingGameHelper.GetTimeHHMM(arg_13_0._gameVo:GetFinishTime())

	arg_13_0.settlementUI:SetTFText("ad/this_time/Text", i18n("CarRacingGame_Settlement_This_Text") .. var_13_1)
	arg_13_0.settlementUI:SetTFText("ad/best_time/Text", i18n("CarRacingGame_Settlement_best_Text") .. var_13_0)
	arg_13_0:ShowPopup(arg_13_0.settlementUI, arg_13_1)
end

function var_0_0.ResumeGame(arg_14_0)
	arg_14_0:ClearUI()
	arg_14_0._event:emit(var_0_0.PAUSE_GAME, false)
end

function var_0_0.BackPressed(arg_15_0)
	if arg_15_0.pauseUI:IsShowing() or arg_15_0.leaveUI:IsShowing() then
		arg_15_0:ResumeGame()

		return true
	end

	return arg_15_0.countUI:IsShowing() or arg_15_0.settlementUI:IsShowing()
end

function var_0_0.ClearUI(arg_16_0)
	for iter_16_0, iter_16_1 in ipairs(arg_16_0._panels) do
		iter_16_1:Show(false)
	end
end

function var_0_0.Dispose(arg_17_0)
	for iter_17_0, iter_17_1 in ipairs(arg_17_0._panels) do
		iter_17_1:Dispose()
	end

	arg_17_0._panels = {}
	arg_17_0._event = nil
end

return var_0_0
