local var_0_0 = class("FireworkFactoryView", import("..BaseMiniGameView"))
local var_0_1 = Mathf

function var_0_0.getUIName(arg_1_0)
	return "FireworkFactoryUI"
end

function var_0_0.preload(arg_2_0, arg_2_1)
	arg_2_0._loader:StoreBundle("ui/fireworkfactoryui_atlas", arg_2_1)
end

local var_0_2 = 50
local var_0_3 = {
	{
		color = "FFD26FFF",
		name = "na"
	},
	{
		color = "DE89ECFF",
		name = "k"
	},
	{
		color = "8F77DFFF",
		name = "rb"
	},
	{
		color = "70ad9f",
		name = "zn"
	},
	{
		color = "FF7069FF",
		name = "ca"
	},
	{
		color = "7faf6e",
		name = "cu"
	}
}
local var_0_4 = {
	"s",
	"a",
	"b",
	"c"
}

function var_0_0.TransformColor(arg_3_0)
	local var_3_0 = tonumber(string.sub(arg_3_0, 1, 2), 16)
	local var_3_1 = tonumber(string.sub(arg_3_0, 3, 4), 16)
	local var_3_2 = tonumber(string.sub(arg_3_0, 5, 6), 16)

	return Color.New(var_3_0 / 255, var_3_1 / 255, var_3_2 / 255)
end

function var_0_0.init(arg_4_0)
	arg_4_0.top = arg_4_0._tf:Find("top")
	arg_4_0.plate = arg_4_0._tf:Find("plate")
	arg_4_0.storage = arg_4_0._tf:Find("storage")
	arg_4_0.dispenseView = arg_4_0._tf:Find("top/dispenseView")

	setActive(arg_4_0.dispenseView, false)

	arg_4_0.resultWindow = arg_4_0._tf:Find("top/resultwindow")

	setActive(arg_4_0.resultWindow, false)

	arg_4_0.btn_back = arg_4_0.top:Find("noAdaptPanel/back")
	arg_4_0.btn_help = arg_4_0.top:Find("noAdaptPanel/title/help")
	arg_4_0.timesText = arg_4_0.top:Find("times/text")
	arg_4_0.ballPlate = arg_4_0.plate:Find("ball_plate")
	arg_4_0.plateRings = {}

	for iter_4_0 = 1, 3 do
		table.insert(arg_4_0.plateRings, arg_4_0.ballPlate:GetChild(iter_4_0))
	end

	arg_4_0.btn_load = arg_4_0.plate:Find("btn_load")
	arg_4_0.ballSelectPanel = arg_4_0.plate:Find("panel/layout")
	arg_4_0.ballSelects = CustomIndexLayer.Clone2Full(arg_4_0.ballSelectPanel, 3)
	arg_4_0.ballSelectStatus = {
		0,
		0,
		0
	}
	arg_4_0.lastSelectedBall = nil
	arg_4_0.ballStoragePanel = arg_4_0.storage:Find("house/layout")
	arg_4_0.ballStorages = CustomIndexLayer.Clone2Full(arg_4_0.ballStoragePanel, 6)
	arg_4_0.screen_mask = arg_4_0._tf:Find("mask")
	arg_4_0.btn_next = arg_4_0._tf:Find("Button")
	arg_4_0.btn_next_text = arg_4_0.btn_next:Find("Image")
	arg_4_0.desc_dispense = arg_4_0.dispenseView:Find("intro/Scroll View/Viewport/text")

	setText(arg_4_0.desc_dispense, i18n("help_firework_produce"))

	arg_4_0.btn_dispenseBG = arg_4_0.dispenseView:Find("bg")
	arg_4_0.btn_hammer = arg_4_0.dispenseView:Find("container/Button")
	arg_4_0.btn_hammer_text = arg_4_0.btn_hammer:Find("text")
	arg_4_0.slider_powder = arg_4_0.dispenseView:Find("container/Slider/Fill Area"):GetComponent(typeof(Slider))
	arg_4_0.slider_progress = arg_4_0.dispenseView:Find("progress/Slider"):GetComponent(typeof(Slider))
	arg_4_0.slider_progress_bg = arg_4_0.dispenseView:Find("progress/Slider/Background/progressdi")
	arg_4_0.slider_bubble = arg_4_0.dispenseView:Find("container/Slider/Fill Area/Fill/handler/bubble")
	arg_4_0.slider_bubble_text = arg_4_0.slider_bubble:Find("text")
	arg_4_0.progress_width = arg_4_0.dispenseView:Find("progress/Slider/Handle Slide Area").rect.width
	arg_4_0.progress_sub_mark_1 = arg_4_0.dispenseView:Find("progress/Slider/Handle Slide Area/submark1")
	arg_4_0.progress_sub_mark_2 = arg_4_0.dispenseView:Find("progress/Slider/Handle Slide Area/submark2")
	arg_4_0.progress_dis = {}

	for iter_4_1 = 0, arg_4_0.slider_progress_bg.childCount - 1 do
		table.insert(arg_4_0.progress_dis, arg_4_0.slider_progress_bg:GetChild(iter_4_1))
	end

	arg_4_0.result_digits = {}

	arg_4_0._loader:GetPrefab("ui/light01", "", true, function(arg_5_0)
		tf(arg_5_0):SetParent(arg_4_0.dispenseView, false)
		arg_5_0:SetActive(false)

		arg_4_0.effect_light = arg_5_0
	end)

	arg_4_0.result_bg = arg_4_0.resultWindow:Find("bg")
	arg_4_0.result_desc = arg_4_0.resultWindow:Find("window/Text")

	setText(arg_4_0.result_desc, i18n("result_firework_produce"))

	arg_4_0.btn_result_confirm = arg_4_0.resultWindow:Find("window/button")
	arg_4_0.result_pingjia = arg_4_0.resultWindow:Find("window/pingjia"):GetComponent("Image")
	arg_4_0.flagStart = false
	arg_4_0.flagDispense = false
	arg_4_0.progressDispense = 0
end

function var_0_0.SetSprite(arg_6_0, arg_6_1, arg_6_2)
	local var_6_0 = arg_6_1:GetComponent("Image")

	arg_6_0:SetImageSprite(var_6_0, arg_6_2)
end

function var_0_0.SetImageSprite(arg_7_0, arg_7_1, arg_7_2)
	local var_7_0 = tf(arg_7_1)

	arg_7_0._loader:RemoveInst(var_7_0)
	arg_7_0._loader:RegisterInst(var_7_0, arg_7_0._loader:GetAsset("ui/fireworkfactoryui_atlas", arg_7_2, typeof(Sprite), false, function(arg_8_0)
		arg_7_1.sprite = arg_8_0
	end))
end

function var_0_0.didEnter(arg_9_0)
	onButton(arg_9_0, arg_9_0.btn_back, function()
		if arg_9_0.flagDispense then
			arg_9_0:ExitDispenseView()
		elseif arg_9_0:CheckpowderDispensed() and arg_9_0.flagStart then
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = i18n("tips_firework_exit"),
				onYes = function()
					arg_9_0:emit(var_0_0.ON_BACK_PRESSED)
				end
			})
		else
			arg_9_0:emit(var_0_0.ON_BACK)
		end
	end)
	onButton(arg_9_0, arg_9_0.btn_dispenseBG, function()
		arg_9_0:ExitDispenseView()
	end)
	onButton(arg_9_0, arg_9_0.btn_help, function()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.help_xinnian2022_firework.tip
		})
	end)
	onButton(arg_9_0, arg_9_0.btn_next, function()
		if not arg_9_0.flagStart then
			arg_9_0.flagStart = true

			arg_9_0:UpdateNextBtn()
		elseif arg_9_0:CheckballLoaded() then
			arg_9_0:EnterDispenseView()
		end
	end)
	onButton(arg_9_0, arg_9_0.btn_hammer, function()
		local var_15_0 = arg_9_0.progressDispense

		if var_15_0 == 0 then
			arg_9_0:ResetHammerAnim()
			arg_9_0:FindNextPowderProgress()
			arg_9_0:UpdateContainer()
		elseif var_15_0 == 1 then
			arg_9_0.result_digits[1] = arg_9_0.slider_powder.value * 100

			arg_9_0:FindandStopProgress()
			arg_9_0:UpdateContainer()
		elseif var_15_0 == 2 then
			arg_9_0.result_digits[2] = arg_9_0.slider_powder.value * 100

			arg_9_0:FindandStopProgress()
			arg_9_0:UpdateContainer()
		elseif var_15_0 == 3 then
			arg_9_0.result_digits[3] = arg_9_0.slider_powder.value * 100

			arg_9_0:FindandStopProgress()
			arg_9_0:UpdateContainer()
		end
	end)
	onButton(arg_9_0, arg_9_0.btn_result_confirm, function()
		arg_9_0:ShowResult()
	end)
	onButton(arg_9_0, arg_9_0.result_bg, function()
		arg_9_0:ShowResult()
	end)

	for iter_9_0 = 1, #arg_9_0.ballStorages do
		local var_9_0 = arg_9_0.ballStorages[iter_9_0]

		arg_9_0:UpdateBall(var_9_0, iter_9_0)
		onButton(arg_9_0, var_9_0:Find("mask"), function()
			if not arg_9_0.lastSelectedBall or arg_9_0.lastSelectedBall <= 0 then
				return
			end

			arg_9_0.ballSelectStatus[arg_9_0.lastSelectedBall] = iter_9_0

			arg_9_0:UpdateRing(arg_9_0.lastSelectedBall, iter_9_0)
			arg_9_0:UpdateBall(arg_9_0.ballSelects[arg_9_0.lastSelectedBall]:Find("ball"), iter_9_0)
			arg_9_0:UdpateSelectedBall(arg_9_0.lastSelectedBall + 1)
			arg_9_0:UpdateNextBtn()
		end)
	end

	for iter_9_1 = 1, #arg_9_0.ballSelects do
		local var_9_1 = arg_9_0.ballSelects[iter_9_1]

		arg_9_0:UpdateBall(var_9_1:Find("ball"), 0)
		arg_9_0:UpdateRing(iter_9_1, 0)
		onButton(arg_9_0, var_9_1:Find("mask"), function()
			arg_9_0.ballSelectStatus[iter_9_1] = 0

			arg_9_0:UpdateBall(arg_9_0.ballSelects[iter_9_1]:Find("ball"), 0)
			arg_9_0:UpdateRing(iter_9_1, 0)
			arg_9_0:UdpateSelectedBall(iter_9_1)
			arg_9_0:UpdateNextBtn()
		end)
	end

	arg_9_0:ResetView()
	pg.UIMgr.GetInstance():OverlayPanel(arg_9_0.top)

	local var_9_2 = arg_9_0:GetMGData():GetSimpleValue("score_reference")
	local var_9_3 = {}

	var_9_3[1] = 0

	for iter_9_2, iter_9_3 in ipairs(var_9_2) do
		var_9_3[#var_9_2 - iter_9_2 + 2] = iter_9_3[1]
		var_9_3[#var_9_2 + iter_9_2 + 1] = iter_9_3[2]
	end

	var_9_3[#var_9_3] = 300

	for iter_9_4 = 1, #var_9_3 - 1 do
		local var_9_4 = var_9_3[iter_9_4] / 300
		local var_9_5 = var_9_3[iter_9_4 + 1] / 300

		arg_9_0.progress_dis[iter_9_4].anchorMin = Vector2(var_9_4, 0)
		arg_9_0.progress_dis[iter_9_4].anchorMax = Vector2(var_9_5, 1)
		arg_9_0.progress_dis[iter_9_4].sizeDelta = Vector2.zero
	end
end

function var_0_0.UpdateNextBtn(arg_20_0)
	if not arg_20_0.flagStart then
		local var_20_0 = "dispense_ready"
		local var_20_1 = arg_20_0:GetMGData():GetRuntimeData("elements")

		if var_20_1 and #var_20_1 > 3 and var_20_1[4] == SummerFeastScene.GetCurrentDay() then
			var_20_0 = "dispense_retry"
		end

		arg_20_0:SetSprite(arg_20_0.btn_next_text, var_20_0)
	else
		arg_20_0:SetSprite(arg_20_0.btn_next_text, "dispense_confirm")
	end

	setActive(arg_20_0.screen_mask, not arg_20_0.flagStart)

	local var_20_2 = not arg_20_0.flagStart or arg_20_0:CheckballLoaded()

	setButtonEnabled(arg_20_0.btn_next, var_20_2)
end

function var_0_0.UpdateDispenseBtn(arg_21_0)
	local var_21_0 = arg_21_0:CheckpowderDispensed()

	arg_21_0:SetImageSprite(arg_21_0.btn_load_img, var_21_0 and "btn_loadcompleted" or "btn_load")
	arg_21_0:SetSprite(arg_21_0.btn_load_text, var_21_0 and "load_completed" or "load_ready")
	setButtonEnabled(arg_21_0.btn_load, not var_21_0)
end

local var_0_5 = {
	"start",
	"first_time",
	"second_time",
	"third_time",
	"finish_time"
}

function var_0_0.FindandStopProgress(arg_22_0)
	arg_22_0:StopHammerAnim()
	setButtonEnabled(arg_22_0.btn_hammer, false)
	setButtonEnabled(arg_22_0.btn_dispenseBG, false)
	setText(arg_22_0.slider_bubble_text, math.ceil(arg_22_0.result_digits[#arg_22_0.result_digits]) .. "%")
	setActive(arg_22_0.slider_bubble, true)
	setActive(arg_22_0.effect_light, true)

	arg_22_0.progressDispense = #arg_22_0.result_digits >= 3 and 4 or 0

	local var_22_0 = 0

	for iter_22_0 = 1, 3 do
		local var_22_1 = arg_22_0.result_digits[iter_22_0]

		if var_22_1 then
			var_22_0 = var_22_0 + var_22_1
		end
	end

	local var_22_2 = 0

	for iter_22_1 = 1, #arg_22_0.result_digits - 1 do
		local var_22_3 = arg_22_0.result_digits[iter_22_1]

		if var_22_3 then
			var_22_2 = var_22_2 + var_22_3

			if iter_22_1 == 1 then
				setActive(arg_22_0.progress_sub_mark_1, true)

				local var_22_4 = Vector2(arg_22_0.progress_width * var_22_2 / 300, 27)

				arg_22_0.progress_sub_mark_1.anchoredPosition = var_22_4
			elseif iter_22_1 == 2 then
				setActive(arg_22_0.progress_sub_mark_2, true)

				local var_22_5 = Vector2(arg_22_0.progress_width * var_22_2 / 300, 27)

				arg_22_0.progress_sub_mark_2.anchoredPosition = var_22_5
			end
		end
	end

	local var_22_6 = arg_22_0.slider_bubble.transform.position
	local var_22_7 = arg_22_0.slider_progress.transform.position
	local var_22_8 = arg_22_0.slider_progress.value

	arg_22_0.progressAnim = LeanTween.value(arg_22_0.slider_progress.gameObject, 0, 1, 1.5):setEase(LeanTweenType.linear):setOnUpdate(System.Action_float(function(arg_23_0)
		arg_22_0.slider_progress.value = var_0_1.Lerp(var_22_8, var_22_0 / 300, arg_23_0)

		if arg_22_0.effect_light then
			arg_22_0.effect_light.transform.position = Vector3.Lerp(var_22_6, var_22_7, arg_23_0 * 3) - Vector3(0, 0, 2)

			if arg_23_0 * 3 > 1 then
				setActive(arg_22_0.effect_light, false)
			end
		end
	end)):setOnComplete(System.Action(function()
		setButtonEnabled(arg_22_0.btn_hammer, true)
		setButtonEnabled(arg_22_0.btn_dispenseBG, true)

		if arg_22_0.progressDispense > 3 then
			arg_22_0:FindNextPowderProgress()
		end
	end))
end

function var_0_0.FindNextPowderProgress(arg_25_0)
	arg_25_0.progressDispense = #arg_25_0.result_digits + 1

	if arg_25_0.progressDispense > 3 then
		arg_25_0:StopHammerAnim()
		setButtonEnabled(arg_25_0.btn_hammer, false)
		arg_25_0:ShowResultWindow()
	end
end

function var_0_0.ShowResultWindow(arg_26_0)
	if #arg_26_0.result_digits < 3 then
		return
	end

	setActive(arg_26_0.resultWindow, true)

	local var_26_0 = arg_26_0:GetMGData():GetSimpleValue("score_reference")
	local var_26_1 = 0

	for iter_26_0 = 1, 3 do
		var_26_1 = var_26_1 + arg_26_0.result_digits[iter_26_0]
	end

	local var_26_2 = 4

	for iter_26_1, iter_26_2 in ipairs(var_26_0) do
		if var_26_1 >= iter_26_2[1] and var_26_1 <= iter_26_2[2] then
			var_26_2 = iter_26_1

			break
		end
	end

	if var_26_2 <= 0 then
		return
	end

	arg_26_0:SetImageSprite(arg_26_0.result_pingjia, var_0_4[var_26_2])
end

function var_0_0.ShowResult(arg_27_0)
	if arg_27_0:GetMGHubData().count <= 0 then
		arg_27_0:AfterResult()
	else
		arg_27_0:GetReward()
	end

	setActive(arg_27_0.resultWindow, false)
end

function var_0_0.OnGetAwardDone(arg_28_0, arg_28_1)
	local var_28_0 = arg_28_0:GetMGHubData()
	local var_28_1 = var_28_0.ultimate == 0 and var_28_0.usedtime >= var_28_0:getConfig("reward_need")

	if arg_28_1.cmd == MiniGameOPCommand.CMD_COMPLETE and var_28_1 then
		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = var_28_0.id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
	elseif arg_28_1.cmd == MiniGameOPCommand.CMD_ULTIMATE then
		arg_28_0:AfterResult()
	else
		arg_28_0:AfterResult()
	end
end

function var_0_0.AfterResult(arg_29_0)
	local var_29_0 = SummerFeastScene.GetCurrentDay()
	local var_29_1 = Clone(arg_29_0.ballSelectStatus)

	table.insert(var_29_1, var_29_0)
	arg_29_0:StoreDataToServer(var_29_1)
	onNextTick(function()
		arg_29_0:emit(var_0_0.ON_BACK)
	end)
end

function var_0_0.reset(arg_31_0)
	arg_31_0:ExitDispenseView()

	arg_31_0.flagStart = false
	arg_31_0.flagDispense = false
	arg_31_0.progressDispense = 0
	arg_31_0.result_digits = {}

	arg_31_0:ResetView()
	arg_31_0:UpdateNextBtn()
end

function var_0_0.GetReward(arg_32_0)
	if #arg_32_0.result_digits < 3 then
		return
	end

	local var_32_0 = arg_32_0:GetMGData():GetSimpleValue("score_reference")
	local var_32_1 = 0

	for iter_32_0 = 1, 3 do
		var_32_1 = var_32_1 + arg_32_0.result_digits[iter_32_0]
	end

	local var_32_2 = 4

	for iter_32_1, iter_32_2 in ipairs(var_32_0) do
		if var_32_1 >= iter_32_2[1] and var_32_1 <= iter_32_2[2] then
			var_32_2 = iter_32_1

			break
		end
	end

	if var_32_2 <= 0 then
		return
	end

	arg_32_0:SendSuccess(var_32_2)
end

function var_0_0.ResetHammerAnim(arg_33_0)
	if arg_33_0.hammerAnim then
		arg_33_0:StopHammerAnim()
	end

	setActive(arg_33_0.slider_bubble, false)

	local var_33_0 = (arg_33_0:GetMGData():GetSimpleValue("roundTime") or var_0_2) / 100

	arg_33_0.hammerAnim = LeanTween.value(arg_33_0.slider_powder.gameObject, 0, 1, var_33_0 * 2):setEase(LeanTweenType.linear):setLoopPingPong():setOnUpdate(System.Action_float(function(arg_34_0)
		arg_33_0.slider_powder.value = arg_34_0
	end))
end

function var_0_0.StopHammerAnim(arg_35_0)
	if not arg_35_0.hammerAnim then
		return
	end

	LeanTween.cancel(arg_35_0.hammerAnim.uniqueId)

	arg_35_0.hammerAnim = nil
end

function var_0_0.UpdateContainer(arg_36_0)
	arg_36_0:SetSprite(arg_36_0.btn_hammer_text, var_0_5[arg_36_0.progressDispense + 1])

	local var_36_0 = 0
	local var_36_1 = true

	for iter_36_0 = 1, 3 do
		local var_36_2 = arg_36_0.result_digits[iter_36_0]

		var_36_1 = var_36_1 and var_36_2 ~= nil

		if var_36_2 then
			var_36_0 = var_36_0 + var_36_2
		end
	end

	arg_36_0.slider_progress.value = var_36_0 / 300
end

function var_0_0.StopProgressAnim(arg_37_0)
	if not arg_37_0.progressAnim then
		return
	end

	LeanTween.cancel(arg_37_0.progressAnim.uniqueId)

	arg_37_0.progressAnim = nil
end

function var_0_0.CheckballLoaded(arg_38_0)
	return _.all(arg_38_0.ballSelectStatus, function(arg_39_0)
		return arg_39_0 > 0
	end)
end

function var_0_0.CheckpowderDispensed(arg_40_0)
	return #arg_40_0.result_digits >= 3
end

function var_0_0.UpdateBall(arg_41_0, arg_41_1, arg_41_2)
	setActive(arg_41_1, arg_41_2 > 0)

	if arg_41_2 <= 0 then
		return
	end

	arg_41_1:GetComponent("Image").color = arg_41_0.TransformColor(var_0_3[arg_41_2].color)

	arg_41_0:SetSprite(arg_41_1:Find("symbol"), var_0_3[arg_41_2].name)
end

function var_0_0.UpdateRing(arg_42_0, arg_42_1, arg_42_2)
	if arg_42_1 <= 0 or arg_42_1 > 3 then
		return
	end

	local var_42_0 = arg_42_0.plateRings[arg_42_1]

	setActive(var_42_0, arg_42_2 > 0)

	if arg_42_2 <= 0 then
		return
	end

	var_42_0:GetComponent("Image").color = arg_42_0.TransformColor(var_0_3[arg_42_2].color)
end

function var_0_0.ResetView(arg_43_0)
	_.each(arg_43_0.plateRings, function(arg_44_0)
		setActive(arg_44_0, false)
	end)
	_.each(arg_43_0.ballSelects, function(arg_45_0)
		setActive(arg_45_0:Find("ball"), false)
		setActive(arg_45_0:Find("selected"), false)
	end)

	local var_43_0 = arg_43_0:GetMGHubData()

	setText(arg_43_0.timesText, var_43_0.count)

	local var_43_1 = arg_43_0:GetMGData():GetRuntimeData("elements")

	if var_43_1 and #var_43_1 > 3 and var_43_1[4] == SummerFeastScene.GetCurrentDay() then
		for iter_43_0 = 1, 3 do
			local var_43_2 = var_43_1[iter_43_0]

			arg_43_0.ballSelectStatus[iter_43_0] = var_43_2

			if var_43_2 > 0 then
				arg_43_0:UpdateRing(iter_43_0, var_43_2)

				local var_43_3 = arg_43_0.ballSelects[iter_43_0]:Find("ball")

				arg_43_0:UpdateBall(var_43_3, var_43_2)
			end
		end
	end

	arg_43_0:UdpateSelectedBall(1)
	arg_43_0:UpdateNextBtn()
	setActive(arg_43_0.slider_bubble, false)
	setActive(arg_43_0.progress_sub_mark_1, false)
	setActive(arg_43_0.progress_sub_mark_2, false)
end

function var_0_0.UdpateSelectedBall(arg_46_0, arg_46_1)
	if arg_46_1 <= 0 or arg_46_1 > 3 then
		return
	end

	if arg_46_0.lastSelectedBall then
		if arg_46_0.lastSelectedBall == arg_46_1 then
			return
		end

		setActive(arg_46_0.ballSelects[arg_46_0.lastSelectedBall]:Find("selected"), false)
	end

	setActive(arg_46_0.ballSelects[arg_46_1]:Find("selected"), true)

	arg_46_0.lastSelectedBall = arg_46_1
end

function var_0_0.EnterDispenseView(arg_47_0)
	setActive(arg_47_0.dispenseView, true)

	arg_47_0.flagDispense = true
	arg_47_0.progressDispense = #arg_47_0.result_digits >= 3 and 4 or 0

	arg_47_0:UpdateContainer()

	arg_47_0.slider_powder.value = 0
end

function var_0_0.ExitDispenseView(arg_48_0)
	if not arg_48_0.flagDispense then
		return
	end

	arg_48_0:UpdateNextBtn()
	arg_48_0:StopHammerAnim()
	arg_48_0:StopProgressAnim()

	arg_48_0.progressDispense = 0

	setActive(arg_48_0.dispenseView, false)
	setButtonEnabled(arg_48_0.btn_hammer, true)

	local var_48_0 = arg_48_0:GetMGHubData()

	setText(arg_48_0.timesText, var_48_0.count)
	setActive(arg_48_0.slider_bubble, false)

	if arg_48_0.effect_light then
		setActive(arg_48_0.effect_light, false)
	end

	arg_48_0.flagDispense = false
end

function var_0_0.willExit(arg_49_0)
	arg_49_0:ExitDispenseView()
	pg.UIMgr.GetInstance():UnOverlayPanel(arg_49_0.top, arg_49_0._tf)

	if arg_49_0.OPTimer then
		arg_49_0.OPTimer:Stop()

		arg_49_0.OPTimer = nil
	end
end

return var_0_0
