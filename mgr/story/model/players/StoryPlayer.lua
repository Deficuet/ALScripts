local var_0_0 = class("StoryPlayer", import("..animation.StoryAnimtion"))
local var_0_1 = 0
local var_0_2 = 1
local var_0_3 = 2
local var_0_4 = 3
local var_0_5 = 4
local var_0_6 = 5
local var_0_7 = 6
local var_0_8 = 7
local var_0_9 = 0
local var_0_10 = 1
local var_0_11 = 2

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	var_0_0.super.Ctor(arg_2_0)
	pg.DelegateInfo.New(arg_2_0)

	arg_2_0._go = arg_2_1
	arg_2_0._tf = arg_2_1.transform
	arg_2_0.animationPlayer = arg_2_0._tf:GetComponent(typeof(Animation))
	arg_2_0.front = arg_2_0._tf:Find("front")
	arg_2_0.actorTr = arg_2_0._tf:Find("actor")
	arg_2_0.frontTr = arg_2_0._tf:Find("front")
	arg_2_0.backPanel = arg_2_0._tf:Find("back")
	arg_2_0.goCG = GetOrAddComponent(arg_2_0._tf, typeof(CanvasGroup))
	arg_2_0.asidePanel = arg_2_0._tf:Find("front/aside_panel")
	arg_2_0.bgGlitch = arg_2_0._tf:Find("back/bg_glitch")
	arg_2_0.oldPhoto = arg_2_0._tf:Find("front/oldphoto"):GetComponent(typeof(Image))
	arg_2_0.bgPanel = arg_2_0._tf:Find("back/bg")
	arg_2_0.bgPanelCg = arg_2_0.bgPanel:GetComponent(typeof(CanvasGroup))

	setActive(arg_2_0._tf:Find("back/bg/sub"), false)

	arg_2_0.bgImage = arg_2_0.bgPanel:Find("image"):GetComponent(typeof(Image))
	arg_2_0.mainImg = arg_2_0._tf:GetComponent(typeof(Image))
	arg_2_0.castPanel = arg_2_0._tf:Find("front/cast_panel")
	arg_2_0.spAnimPanel = arg_2_0._tf:Find("front/sp_anim_panel")
	arg_2_0.centerPanel = arg_2_0._tf:Find("center")
	arg_2_0.actorPanel = arg_2_0._tf:Find("actor")
	arg_2_0.dialoguePanel = arg_2_0._tf:Find("front/dialogue")
	arg_2_0.effectPanel = arg_2_0._tf:Find("front/effect")
	arg_2_0.movePanel = arg_2_0._tf:Find("front/move_layer")
	arg_2_0.curtain = arg_2_0._tf:Find("back/curtain")
	arg_2_0.curtainCg = arg_2_0.curtain:GetComponent(typeof(CanvasGroup))
	arg_2_0.flash = arg_2_0._tf:Find("front/flash")
	arg_2_0.flashImg = arg_2_0.flash:GetComponent(typeof(Image))
	arg_2_0.flashCg = arg_2_0.flash:GetComponent(typeof(CanvasGroup))
	arg_2_0.curtainF = arg_2_0._tf:Find("back/curtain_front")
	arg_2_0.curtainFCg = arg_2_0.curtainF:GetComponent(typeof(CanvasGroup))
	arg_2_0.locationTr = arg_2_0._tf:Find("front/location")
	arg_2_0.locationTxt = arg_2_0._tf:Find("front/location/Text"):GetComponent(typeof(Text))
	arg_2_0.locationTrPos = arg_2_0.locationTr.localPosition
	arg_2_0.locationAnim = arg_2_0.locationTr:GetComponent(typeof(Animation))
	arg_2_0.locationAniEvent = arg_2_0.locationTr:GetComponent(typeof(DftAniEvent))
	arg_2_0.iconImage = arg_2_0._tf:Find("front/icon"):GetComponent(typeof(Image))
	arg_2_0.topEffectTr = arg_2_0._tf:Find("top/effect")
	arg_2_0.dialogueWin = nil
	arg_2_0.bgs = {}
	arg_2_0.branchCodeList = {}
	arg_2_0.stop = false
	arg_2_0.pause = false
	arg_2_0.spineChars = {}
end

function var_0_0.Disable(arg_3_0)
	setActive(arg_3_0._tf, false)
end

function var_0_0.Enable(arg_4_0)
	setActive(arg_4_0._tf, true)
end

function var_0_0.StoryStart(arg_5_0, arg_5_1)
	arg_5_0.branchCodeList = {}

	eachChild(arg_5_0.dialoguePanel, function(arg_6_0)
		setActive(arg_6_0, false)
	end)

	arg_5_0.dialogueWin = arg_5_0.dialoguePanel:Find(arg_5_1:GetDialogueStyleName())

	setActive(arg_5_0.dialogueWin, true)

	arg_5_0.optionLUIlist = UIItemList.New(arg_5_0.dialogueWin:Find("options_panel/options_l"), arg_5_0.dialogueWin:Find("options_panel/options_l/option_tpl"))
	arg_5_0.optionCUIlist = UIItemList.New(arg_5_0.dialogueWin:Find("options_panel/options_c"), arg_5_0.dialogueWin:Find("options_panel/options_c/option_tpl"))
	arg_5_0.optionsCg = arg_5_0.dialogueWin:Find("options_panel"):GetComponent(typeof(CanvasGroup))

	arg_5_0:OnStart(arg_5_1)
end

function var_0_0.GetOptionContainer(arg_7_0, arg_7_1)
	local var_7_0 = arg_7_1:GetOptionCnt()

	if arg_7_0.script:IsDialogueStyle2() then
		setActive(arg_7_0.optionLUIlist.container, true)
		setActive(arg_7_0.optionCUIlist.container, false)

		return arg_7_0.optionLUIlist, true
	end

	if var_7_0 <= 3 or arg_7_1:IsOptionForceCenter() then
		setActive(arg_7_0.optionLUIlist.container, false)
		setActive(arg_7_0.optionCUIlist.container, true)

		return arg_7_0.optionCUIlist, false
	else
		setActive(arg_7_0.optionLUIlist.container, true)
		setActive(arg_7_0.optionCUIlist.container, false)

		return arg_7_0.optionLUIlist, true
	end
end

function var_0_0.Pause(arg_8_0)
	arg_8_0.pause = true

	arg_8_0:PauseAllAnimation()
	pg.ViewUtils.SetLayer(arg_8_0.effectPanel, Layer.UIHidden)
end

function var_0_0.Resume(arg_9_0)
	arg_9_0.pause = false

	arg_9_0:ResumeAllAnimation()
	pg.ViewUtils.SetLayer(arg_9_0.effectPanel, Layer.UI)
end

function var_0_0.Stop(arg_10_0)
	arg_10_0.stop = true

	arg_10_0:NextOneImmediately()
end

function var_0_0.Play(arg_11_0, arg_11_1, arg_11_2, arg_11_3)
	if not arg_11_1 then
		arg_11_3()

		return
	end

	if arg_11_1:GetNextScriptName() or arg_11_0.stop then
		arg_11_3()

		return
	end

	local var_11_0 = arg_11_1:GetStepByIndex(arg_11_2)

	if not var_11_0 then
		arg_11_3()

		return
	end

	if var_11_0:GetMode() == Story.MODE_SUBPAGE and not var_11_0:ShouldShowSubPage() then
		arg_11_3()

		return
	end

	pg.NewStoryMgr.GetInstance():AddRecord(var_11_0)

	if var_11_0:ShouldJumpToNextScript() then
		arg_11_1:SetNextScriptName(var_11_0:GetNextScriptName())
		arg_11_3()

		return
	end

	local var_11_1 = arg_11_1:ShouldSkipAll()

	if var_11_1 then
		arg_11_0:ClearEffects()
	end

	local var_11_2 = false

	if var_11_1 and var_11_0:IsImport() and not pg.NewStoryMgr.GetInstance():IsReView() then
		var_11_2 = true
	elseif var_11_1 then
		arg_11_3()

		return
	end

	arg_11_0.script = arg_11_1
	arg_11_0.callback = arg_11_3
	arg_11_0.step = var_11_0
	arg_11_0.autoNext = arg_11_1:GetAutoPlayFlag()
	arg_11_0.stage = var_0_1

	local var_11_3 = arg_11_1:GetTriggerDelayTime()

	var_11_0:MarkIsExecuted()

	if arg_11_0.autoNext and var_11_0:IsImport() and not var_11_0.optionSelCode then
		arg_11_0.autoNext = nil
	end

	arg_11_0:SetTimeScale(1 - arg_11_1:GetPlaySpeed() * 0.1)

	local var_11_4 = arg_11_1:GetPrevStep(arg_11_2)

	seriesAsync({
		function(arg_12_0)
			if not arg_11_0:NextStage(var_0_2) then
				return
			end

			parallelAsync({
				function(arg_13_0)
					arg_11_0:Reset(var_11_0, var_11_4, arg_13_0)
					arg_11_0:UpdateBg(var_11_0)
					arg_11_0:PlayBgm(var_11_0)
				end,
				function(arg_14_0)
					arg_11_0:LoadEffects(var_11_0, arg_14_0)
				end,
				function(arg_15_0)
					arg_11_0:ApplyEffects(var_11_0, arg_15_0)
				end,
				function(arg_16_0)
					arg_11_0:flashin(var_11_0, arg_16_0)
				end
			}, arg_12_0)
		end,
		function(arg_17_0)
			if var_11_2 then
				arg_11_1:StopSkip()
			end

			var_11_2 = false

			arg_17_0()
		end,
		function(arg_18_0)
			if not arg_11_0:NextStage(var_0_3) then
				return
			end

			parallelAsync({
				function(arg_19_0)
					arg_11_0:OnInit(var_11_0, var_11_4, arg_19_0)
				end,
				function(arg_20_0)
					arg_11_0:PlaySoundEffect(var_11_0)
					arg_11_0:StartUIAnimations(var_11_0, arg_20_0)
				end,
				function(arg_21_0)
					arg_11_0:OnEnter(var_11_0, var_11_4, arg_21_0)
				end,
				function(arg_22_0)
					arg_11_0:StartMoveNode(var_11_0, arg_22_0)
				end,
				function(arg_23_0)
					arg_11_0:UpdateIcon(var_11_0, arg_23_0)
				end,
				function(arg_24_0)
					arg_11_0:SetLocation(var_11_0, arg_24_0)
				end,
				function(arg_25_0)
					if arg_11_0:DispatcherEvent(var_11_0, arg_25_0) then
						arg_11_0.autoNext = true
						var_11_3 = 0
					end
				end
			}, arg_18_0)
		end,
		function(arg_26_0)
			arg_11_0:ClearCheckDispatcher()

			if not arg_11_0:NextStage(var_0_4) then
				return
			end

			if not var_11_0:ShouldDelayEvent() then
				arg_26_0()

				return
			end

			arg_11_0:DelayCall(var_11_0:GetEventDelayTime(), arg_26_0)
		end,
		function(arg_27_0)
			if not arg_11_0:NextStage(var_0_5) then
				return
			end

			if arg_11_0.skipOption then
				arg_27_0()

				return
			end

			if var_11_0:SkipEventForOption() then
				arg_27_0()

				return
			end

			if arg_11_0:ShouldAutoTrigger() then
				arg_11_0:UnscaleDelayCall(var_11_3, arg_27_0)

				return
			end

			arg_11_0:RegisetEvent(var_11_0, arg_27_0)
			arg_11_0:TriggerEventIfAuto(var_11_3)
		end,
		function(arg_28_0)
			if not arg_11_0:NextStage(var_0_6) then
				return
			end

			if not var_11_0:ExistOption() then
				arg_28_0()

				return
			end

			if arg_11_0.skipOption then
				arg_11_0.skipOption = false

				arg_28_0()

				return
			end

			arg_11_0:InitBranches(arg_11_1, var_11_0, function(arg_29_0)
				arg_28_0()
			end, function()
				arg_11_0:TriggerOptionIfAuto(var_11_3, var_11_0)
			end)
		end,
		function(arg_31_0)
			if not arg_11_0:NextStage(var_0_7) then
				return
			end

			arg_11_0.autoNext = nil

			local var_31_0 = arg_11_1:GetNextStep(arg_11_2)

			seriesAsync({
				function(arg_32_0)
					arg_11_0:ClearAnimation()
					arg_11_0:ClearApplyEffect()
					arg_11_0:OnWillExit(var_11_0, var_31_0, arg_32_0)
				end,
				function(arg_33_0)
					parallelAsync({
						function(arg_34_0)
							if not var_31_0 then
								arg_34_0()

								return
							end

							arg_11_0:Flashout(var_31_0, arg_34_0)
						end,
						function(arg_35_0)
							if var_31_0 then
								arg_35_0()

								return
							end

							arg_11_0:FadeOutStory(arg_11_0.script, arg_35_0)
						end
					}, arg_33_0)
				end
			}, arg_31_0)
		end,
		function(arg_36_0)
			if not arg_11_0:NextStage(var_0_8) then
				return
			end

			arg_11_0:OnWillClear(var_11_0)
			arg_11_0:Clear(arg_36_0)
		end
	}, arg_11_3)
end

function var_0_0.NextStage(arg_37_0, arg_37_1)
	if arg_37_0.stage == arg_37_1 - 1 then
		arg_37_0.stage = arg_37_1

		return true
	end

	return false
end

function var_0_0.ApplyEffects(arg_38_0, arg_38_1, arg_38_2)
	if arg_38_1:ShouldShake() then
		arg_38_0:ApplyShakeEffect(arg_38_1)
	end

	arg_38_2()
end

function var_0_0.ApplyShakeEffect(arg_39_0, arg_39_1)
	if not arg_39_1:ShouldShake() then
		return
	end

	arg_39_0.animationPlayer:Play("anim_storyrecordUI_shake_loop")

	local var_39_0 = arg_39_1:GetShakeTime()

	arg_39_0.playingShakeAnim = true

	arg_39_0:DelayCall(var_39_0, function()
		arg_39_0:ClearShakeEffect()
	end)
end

function var_0_0.ClearShakeEffect(arg_41_0)
	if arg_41_0.playingShakeAnim then
		arg_41_0.animationPlayer:Play("anim_storyrecordUI_shake_reset")

		arg_41_0.playingShakeAnim = nil
	end
end

function var_0_0.ClearApplyEffect(arg_42_0)
	arg_42_0:ClearShakeEffect()
end

function var_0_0.DispatcherEvent(arg_43_0, arg_43_1, arg_43_2)
	if not arg_43_1:ExistDispatcher() then
		arg_43_2()

		return
	end

	local var_43_0 = arg_43_1:GetDispatcher()

	pg.NewStoryMgr.GetInstance():ClearStoryEvent()
	pg.m02:sendNotification(var_43_0.name, {
		data = var_43_0.data,
		callbackData = var_43_0.callbackData,
		flags = arg_43_0.branchCodeList[arg_43_1:GetId()] or {}
	})

	if arg_43_1:ShouldHideUI() then
		setActive(arg_43_0._tf, false)
	end

	if arg_43_1:IsRecallDispatcher() then
		arg_43_0:CheckDispatcher(arg_43_1, arg_43_2)
	else
		arg_43_2()
	end

	return var_43_0.nextOne
end

function var_0_0.WaitForEvent(arg_44_0)
	return arg_44_0.checkTimer ~= nil
end

function var_0_0.CheckDispatcher(arg_45_0, arg_45_1, arg_45_2)
	local var_45_0 = arg_45_1:GetDispatcherRecallName()

	arg_45_0:ClearCheckDispatcher()

	arg_45_0.checkTimer = Timer.New(function()
		if pg.NewStoryMgr.GetInstance():CheckStoryEvent(var_45_0) then
			local var_46_0 = pg.NewStoryMgr.GetInstance():GetStoryEventArg(var_45_0)

			if var_46_0 then
				existCall(var_46_0.notifiCallback)
			end

			if var_46_0 and var_46_0.optionIndex then
				arg_45_0:SetBranchCode(arg_45_0.script, arg_45_1, var_46_0.optionIndex)

				arg_45_0.skipOption = true
			end

			if arg_45_1:ShouldHideUI() then
				setActive(arg_45_0._tf, true)
			end

			arg_45_0:ClearCheckDispatcher()
			arg_45_2()
		end
	end, 1, -1)

	arg_45_0.checkTimer:Start()
	arg_45_0.checkTimer.func()
end

function var_0_0.ClearCheckDispatcher(arg_47_0)
	if arg_47_0.checkTimer then
		arg_47_0.checkTimer:Stop()

		arg_47_0.checkTimer = nil
	end
end

function var_0_0.TriggerEventIfAuto(arg_48_0, arg_48_1)
	if not arg_48_0:ShouldAutoTrigger() then
		return
	end

	arg_48_0:UnscaleDelayCall(arg_48_1, function()
		if not arg_48_0.autoNext then
			setButtonEnabled(arg_48_0._go, true)

			return
		end

		triggerButton(arg_48_0._go)
	end)
end

function var_0_0.TriggerOptionIfAuto(arg_50_0, arg_50_1, arg_50_2)
	if not arg_50_0:ShouldAutoTrigger() then
		return
	end

	if not arg_50_2 or not arg_50_2:ExistOption() then
		return
	end

	arg_50_0:UnscaleDelayCall(arg_50_1, function()
		if not arg_50_0.autoNext then
			return
		end

		local var_51_0 = arg_50_2:GetOptionIndexByAutoSel()

		if var_51_0 ~= nil then
			local var_51_1 = arg_50_0:GetOptionContainer(arg_50_2).container:GetChild(var_51_0 - 1)

			triggerButton(var_51_1)
		end
	end)
end

function var_0_0.ShouldAutoTrigger(arg_52_0)
	if arg_52_0.pause or arg_52_0.stop then
		return false
	end

	return arg_52_0.autoNext
end

function var_0_0.CanSkip(arg_53_0)
	return arg_53_0.step and not arg_53_0.step:IsImport()
end

function var_0_0.CancelAuto(arg_54_0)
	arg_54_0.autoNext = false
end

function var_0_0.NextOne(arg_55_0)
	arg_55_0.timeScale = 0.0001

	if arg_55_0.stage == var_0_1 then
		arg_55_0.autoNext = true
	elseif arg_55_0.stage == var_0_5 then
		arg_55_0.autoNext = true

		arg_55_0:TriggerEventIfAuto(0)
	elseif arg_55_0.stage == var_0_6 then
		arg_55_0:TriggerOptionIfAuto(0, arg_55_0.step)
	end
end

function var_0_0.NextOneImmediately(arg_56_0)
	local var_56_0 = arg_56_0.callback

	if var_56_0 then
		arg_56_0:ClearAnimation()
		arg_56_0:Clear()
		var_56_0()
	end
end

function var_0_0.SetLocation(arg_57_0, arg_57_1, arg_57_2)
	if not arg_57_1:ExistLocation() then
		arg_57_0.locationAniEvent:SetEndEvent(nil)
		arg_57_2()

		return
	end

	setActive(arg_57_0.locationTr, true)

	local var_57_0 = arg_57_1:GetLocation()

	arg_57_0.locationTxt.text = var_57_0.text

	local function var_57_1()
		arg_57_0:DelayCall(var_57_0.time, function()
			arg_57_0.locationAnim:Play("anim_newstoryUI_iocation_out")

			arg_57_0.locationStatus = var_0_11
		end)
	end

	arg_57_0.locationAniEvent:SetEndEvent(function()
		if arg_57_0.locationStatus == var_0_10 then
			var_57_1()
			arg_57_2()
		elseif arg_57_0.locationStatus == var_0_11 then
			setActive(arg_57_0.locationTr, false)

			arg_57_0.locationStatus = var_0_9
		end
	end)
	arg_57_0.locationAnim:Play("anim_newstoryUI_iocation_in")

	arg_57_0.locationStatus = var_0_10
end

function var_0_0.UpdateIcon(arg_61_0, arg_61_1, arg_61_2)
	if not arg_61_1:ExistIcon() then
		setActive(arg_61_0.iconImage.gameObject, false)
		arg_61_2()

		return
	end

	local var_61_0 = arg_61_1:GetIconData()

	arg_61_0.iconImage.sprite = LoadSprite(var_61_0.image)

	arg_61_0.iconImage:SetNativeSize()

	local var_61_1 = arg_61_0.iconImage.gameObject.transform

	if var_61_0.pos then
		var_61_1.localPosition = Vector3(var_61_0.pos[1], var_61_0.pos[2], 0)
	else
		var_61_1.localPosition = Vector3.one
	end

	var_61_1.localScale = Vector3(var_61_0.scale or 1, var_61_0.scale or 1, 1)

	setActive(arg_61_0.iconImage.gameObject, true)
	arg_61_2()
end

function var_0_0.UpdateOptionTxt(arg_62_0, arg_62_1, arg_62_2, arg_62_3, arg_62_4)
	local var_62_0 = arg_62_2:GetComponent(typeof(LayoutElement))
	local var_62_1 = arg_62_2:Find("content")

	if arg_62_1 then
		local var_62_2 = GetPerceptualSize(arg_62_3)
		local var_62_3 = arg_62_2:Find("content_max")
		local var_62_4 = var_62_2 >= 17
		local var_62_5 = var_62_4 and var_62_3 or var_62_1

		setActive(var_62_1, not var_62_4)
		setActive(var_62_3, var_62_4)
		setText(var_62_5:Find("Text"), arg_62_3)

		var_62_0.preferredHeight = var_62_5.rect.height
	else
		setText(var_62_1:Find("Text"), arg_62_3)

		var_62_0.preferredHeight = var_62_1.rect.height
	end

	arg_62_0:UpdateOptionBGWithTB(var_62_1, arg_62_4)
end

function var_0_0.UpdateOptionBGWithTB(arg_63_0, arg_63_1, arg_63_2)
	local var_63_0 = getProxy(NewEducateProxy):GetCurChar()
	local var_63_1 = arg_63_1:Find("type1")
	local var_63_2 = arg_63_1:Find("type2")

	if var_63_1 then
		setActive(var_63_1, false)
	end

	if var_63_2 then
		setActive(var_63_2, false)
	end

	if var_63_0 and var_63_1 then
		local var_63_3 = arg_63_2 and arg_63_2 == 1

		if var_63_3 then
			local var_63_4 = var_63_0:GetPersonalityTagOptionBg(arg_63_2)

			LoadImageSpriteAsync("neweducateicon/" .. var_63_4, "", var_63_1)
		end

		setActive(var_63_1, var_63_3)
	end

	if var_63_0 and var_63_2 then
		local var_63_5 = arg_63_2 and arg_63_2 == 2

		if var_63_5 then
			local var_63_6 = var_63_0:GetPersonalityTagOptionBg(arg_63_2)

			LoadImageSpriteAsync("neweducateicon/" .. var_63_6, "", var_63_2)
		end

		setActive(var_63_2, var_63_5)
	end

	if arg_63_1:Find("type3") then
		if arg_63_2 and arg_63_2 == 3 then
			arg_63_1:Find("Text").localPosition = Vector2(20, 0)

			setActive(arg_63_1:Find("type3"), true)
		else
			arg_63_1:Find("Text").localPosition = Vector2.zero

			setActive(arg_63_1:Find("type3"), false)
		end
	end

	if arg_63_2 and arg_63_2 == 3 and arg_63_1:Find("icon") then
		setActive(arg_63_1:Find("icon"), false)

		local var_63_7 = LoadSprite("ui/story_atlas", "option_bg_left_global")

		setImageSprite(arg_63_1, var_63_7)
	end
end

function var_0_0.InitBranches(arg_64_0, arg_64_1, arg_64_2, arg_64_3, arg_64_4)
	local var_64_0 = false
	local var_64_1 = arg_64_2:GetOptions()
	local var_64_2, var_64_3 = arg_64_0:GetOptionContainer(arg_64_2)
	local var_64_4 = arg_64_2:GetId()
	local var_64_5 = arg_64_0.branchCodeList[var_64_4] or {}
	local var_64_6 = GetOrAddComponent(var_64_2.container, typeof(CanvasGroup))

	var_64_6.blocksRaycasts = true
	arg_64_0.selectedBranchID = nil

	var_64_2:make(function(arg_65_0, arg_65_1, arg_65_2)
		if arg_65_0 == UIItemList.EventUpdate then
			local var_65_0 = arg_65_2
			local var_65_1 = var_64_1[arg_65_1 + 1][1]
			local var_65_2 = var_64_1[arg_65_1 + 1][2]
			local var_65_3 = var_64_1[arg_65_1 + 1][3]
			local var_65_4 = var_64_1[arg_65_1 + 1][4]
			local var_65_5 = table.contains(var_64_5, var_65_2)

			onButton(arg_64_0, var_65_0, function()
				if arg_64_0.pause or arg_64_0.stop then
					return
				end

				if not var_64_0 then
					return
				end

				var_64_0 = false

				seriesAsync({
					function(arg_67_0)
						arg_64_0:PlayOptionEffect(arg_64_1, arg_64_2, arg_65_1, arg_65_2, var_65_1, var_65_2, var_65_4, var_64_6, var_64_0, arg_67_0)
					end
				}, function()
					pg.m02:sendNotification(STORY_EVENT.OPTION_SELECTED, {
						optionalFlag = var_65_2
					})
					arg_64_3(var_65_1)
				end)
			end, SFX_PANEL)
			setButtonEnabled(var_65_0, not var_65_5)

			GetOrAddComponent(arg_65_2, typeof(CanvasGroup)).alpha = var_65_5 and 0.5 or 1

			if var_65_4 then
				var_65_3 = 3
			end

			arg_64_0:UpdateOptionTxt(var_64_3, var_65_0, var_65_1, var_65_3)

			if arg_64_0.script:IsDialogueStyle2() then
				setActive(var_65_0, arg_65_1 == 0)

				if arg_65_1 > 0 then
					LeanTween.delayedCall(0.066 * arg_65_1, System.Action(function()
						setActive(var_65_0, true)
					end))
				end
			end
		end
	end)
	var_64_2:align(#var_64_1)
	arg_64_0:ShowBranches(arg_64_2, function()
		var_64_0 = true

		if arg_64_4 then
			arg_64_4()
		end
	end)
end

function var_0_0.PlayOptionEffect(arg_71_0, arg_71_1, arg_71_2, arg_71_3, arg_71_4, arg_71_5, arg_71_6, arg_71_7, arg_71_8, arg_71_9, arg_71_10)
	local var_71_0, var_71_1 = arg_71_2:GetOptionEffects()

	if not var_71_0 or #var_71_0 <= 0 then
		arg_71_0:OnBranchSelected(arg_71_1, arg_71_2, arg_71_3, arg_71_4, arg_71_5, arg_71_6, arg_71_7, arg_71_8, arg_71_9, arg_71_10)

		return
	end

	local var_71_2 = var_71_0[1]
	local var_71_3 = var_71_0[2]
	local var_71_4 = var_71_1 == StoryStep.OPTION_ANIM_ONLY_BTN or var_71_1 == StoryStep.OPTION_ANIM_BOTH
	local var_71_5 = var_71_1 == StoryStep.OPTION_ANIM_ONLY_ICON or var_71_1 == StoryStep.OPTION_ANIM_BOTH
	local var_71_6 = pg.PoolMgr.GetInstance()

	local function var_71_7(arg_72_0, arg_72_1, arg_72_2)
		var_71_6:LoadPoolAssetAsync("ui/" .. arg_72_0, "", typeof(GameObject), function(arg_73_0)
			local var_73_0 = arg_73_0.transform

			setParent(var_73_0, arg_72_1, false)

			local var_73_1 = var_73_0:GetComponent(typeof(DftAniEvent))

			var_73_1:SetEndEvent(function()
				var_73_1:SetEndEvent(nil)
				var_71_6:ReturnPoolAsset(arg_72_0, "", arg_73_0)
				arg_72_2()
			end)
			setActive(var_73_0, true)
		end)
	end

	local var_71_8 = {}

	if var_71_4 then
		table.insert(var_71_8, function(arg_75_0)
			var_71_7(var_71_2, arg_71_4, arg_75_0)
		end)
	end

	table.insert(var_71_8, function(arg_76_0)
		arg_71_0:OnBranchSelected(arg_71_1, arg_71_2, arg_71_3, arg_71_4, arg_71_5, arg_71_6, arg_71_7, arg_71_8, arg_71_9, arg_76_0)
	end)

	local var_71_9 = {
		function(arg_77_0)
			seriesAsync(var_71_8, arg_77_0)
		end
	}

	if var_71_5 then
		table.insert(var_71_9, function(arg_78_0)
			var_71_7(var_71_3, arg_71_0.frontTr, arg_78_0)
		end)
	end

	arg_71_8.blocksRaycasts = false

	parallelAsync(var_71_9, function()
		arg_71_8.blocksRaycasts = true

		arg_71_10()
	end)
end

function var_0_0.OnBranchSelected(arg_80_0, arg_80_1, arg_80_2, arg_80_3, arg_80_4, arg_80_5, arg_80_6, arg_80_7, arg_80_8, arg_80_9, arg_80_10)
	arg_80_0.selectedBranchID = arg_80_3

	arg_80_0:SetBranchCode(arg_80_1, arg_80_2, arg_80_6)

	if arg_80_7 then
		arg_80_0:SetGlobalOptionFlag(arg_80_7)
	end

	pg.NewStoryMgr.GetInstance():TrackingOption(arg_80_2:GetOptionIndex(), arg_80_6)

	local var_80_0 = arg_80_4:GetComponent(typeof(Animation))

	if var_80_0 then
		arg_80_8.blocksRaycasts = false

		var_80_0:Play(arg_80_0.script:GetAnimPrefix() .. "confirm")
		arg_80_4:GetComponent(typeof(DftAniEvent)):SetEndEvent(function()
			setActive(arg_80_0.optionsCg.gameObject, false)

			arg_80_8.blocksRaycasts = true

			arg_80_0:HideBranchesWithoutSelected(arg_80_2)
			arg_80_10()
		end)
	else
		setActive(arg_80_0.optionsCg.gameObject, false)
		arg_80_0:HideBranchesWithoutSelected(arg_80_2)
		arg_80_10()
	end
end

function var_0_0.SetBranchCode(arg_82_0, arg_82_1, arg_82_2, arg_82_3)
	arg_82_2:SetBranchCode(arg_82_3)
	arg_82_1:SetBranchCode(arg_82_3)

	local var_82_0 = arg_82_2:GetId()

	if not arg_82_0.branchCodeList[var_82_0] then
		arg_82_0.branchCodeList[var_82_0] = {}
	end

	table.insert(arg_82_0.branchCodeList[var_82_0], arg_82_3)
end

function var_0_0.SetGlobalOptionFlag(arg_83_0, arg_83_1)
	local var_83_0 = StoryStep.GetGlobalFlagKey(arg_83_1.flagID) .. arg_83_1.flagIndex

	PlayerPrefs.SetInt(var_83_0, arg_83_1.flagValue)
end

function var_0_0.ShowBranches(arg_84_0, arg_84_1, arg_84_2)
	setActive(arg_84_0.optionsCg.gameObject, true)

	local var_84_0 = arg_84_0:GetOptionContainer(arg_84_1)

	for iter_84_0 = 0, var_84_0.container.childCount - 1 do
		local var_84_1 = var_84_0.container:GetChild(iter_84_0):GetComponent(typeof(Animation))

		if var_84_1 then
			var_84_1:Play(arg_84_0.script:GetAnimPrefix() .. "in")
		end
	end

	arg_84_2()
end

function var_0_0.HideBranchesWithoutSelected(arg_85_0, arg_85_1)
	local var_85_0 = arg_85_0:GetOptionContainer(arg_85_1)

	for iter_85_0 = 0, var_85_0.container.childCount - 1 do
		if iter_85_0 ~= arg_85_0.selectedBranchID then
			local var_85_1 = var_85_0.container:GetChild(iter_85_0):GetComponent(typeof(Animation))

			if var_85_1 then
				var_85_1:Play(arg_85_0.script:GetAnimPrefix() .. "unselected")
			end
		end
	end
end

function var_0_0.StartMoveNode(arg_86_0, arg_86_1, arg_86_2)
	if not arg_86_1:ExistMovableNode() then
		arg_86_2()

		return
	end

	local var_86_0 = arg_86_1:GetMovableNode()
	local var_86_1 = {}
	local var_86_2 = {}

	for iter_86_0, iter_86_1 in pairs(var_86_0) do
		table.insert(var_86_1, function(arg_87_0)
			arg_86_0:LoadMovableNode(iter_86_1, function(arg_88_0)
				var_86_2[iter_86_0] = arg_88_0

				arg_87_0()
			end)
		end)
	end

	parallelAsync(var_86_1, function()
		arg_86_0:MoveAllNode(arg_86_1, var_86_2, var_86_0)
		arg_86_2()
	end)
end

function var_0_0.MoveAllNode(arg_90_0, arg_90_1, arg_90_2, arg_90_3)
	local var_90_0 = {}

	for iter_90_0, iter_90_1 in pairs(arg_90_2) do
		table.insert(var_90_0, function(arg_91_0)
			local var_91_0 = arg_90_3[iter_90_0]
			local var_91_1 = var_91_0.path
			local var_91_2 = var_91_0.time
			local var_91_3 = var_91_0.easeType
			local var_91_4 = var_91_0.delay

			arg_90_0:moveLocalPath(iter_90_1, var_91_1, var_91_2, var_91_4, var_91_3, arg_91_0)
		end)
	end

	arg_90_0.moveTargets = arg_90_2

	parallelAsync(var_90_0, function()
		arg_90_0:ClearMoveNodes(arg_90_1)
	end)
end

local function var_0_12(arg_93_0, arg_93_1, arg_93_2, arg_93_3, arg_93_4)
	local var_93_0 = SpineAnimChar.New()

	var_93_0:SetPaint(arg_93_1)
	var_93_0:Load(true, function(arg_94_0)
		arg_94_0:SetParent(arg_93_0.movePanel)
		arg_94_0:SetLocalScale(Vector3(arg_93_2.scale, arg_93_2.scale, 0))
		arg_94_0:SetLocalPosition(arg_93_3)
		arg_94_0:SetAction(arg_93_2.action, 0)
		arg_94_0:SetName(arg_93_1)

		arg_93_0.spineChars[var_93_0:GetModel()] = var_93_0

		if arg_93_4 then
			arg_93_4(var_93_0:GetModel())
		end
	end)
end

local function var_0_13(arg_95_0, arg_95_1, arg_95_2, arg_95_3)
	local var_95_0 = GameObject.New("movable")

	var_95_0.transform:SetParent(arg_95_0.movePanel)

	var_95_0.transform.localScale = Vector3.zero

	local var_95_1 = GetOrAddComponent(var_95_0, typeof(RectTransform))
	local var_95_2 = GetOrAddComponent(var_95_0, typeof(Image))

	LoadSpriteAsync(arg_95_1, "", function(arg_96_0)
		var_95_2.sprite = arg_96_0

		var_95_2:SetNativeSize()

		var_95_1.localScale = Vector3.one
		var_95_1.localPosition = arg_95_2

		arg_95_3(var_95_1.gameObject)
	end)
end

function var_0_0.LoadMovableNode(arg_97_0, arg_97_1, arg_97_2)
	local var_97_0 = arg_97_1.path[1] or Vector3.zero

	if arg_97_1.isSpine then
		var_0_12(arg_97_0, arg_97_1.name, arg_97_1.spineData, var_97_0, arg_97_2)
	else
		var_0_13(arg_97_0, arg_97_1.name, var_97_0, arg_97_2)
	end
end

function var_0_0.ClearMoveNodes(arg_98_0, arg_98_1)
	if not arg_98_1:ExistMovableNode() then
		return
	end

	if arg_98_0.movePanel.childCount <= 0 then
		return
	end

	for iter_98_0, iter_98_1 in ipairs(arg_98_0.moveTargets or {}) do
		if iter_98_1:GetComponent(typeof(SpineAnimUI)) == nil then
			Destroy(arg_98_0.movePanel:GetChild(iter_98_0 - 1))
		end
	end

	arg_98_0.moveTargets = {}

	for iter_98_2, iter_98_3 in pairs(arg_98_0.spineChars) do
		iter_98_3:Dispose()

		arg_98_0.spineChars[iter_98_2] = nil
	end

	arg_98_0.spineChars = {}
end

function var_0_0.FadeOutStory(arg_99_0, arg_99_1, arg_99_2)
	if not arg_99_1:ShouldFadeout() then
		arg_99_2()

		return
	end

	local var_99_0 = arg_99_1:GetFadeoutTime()

	if not arg_99_1:ShouldWaitFadeout() then
		arg_99_0:fadeTransform(arg_99_0._go, 1, 0.3, var_99_0, true)
		arg_99_2()
	else
		arg_99_0:fadeTransform(arg_99_0._go, 1, 0.3, var_99_0, true, arg_99_2)
	end
end

function var_0_0.GetFadeColor(arg_100_0, arg_100_1)
	local var_100_0 = {}
	local var_100_1 = {}
	local var_100_2 = arg_100_1:GetComponentsInChildren(typeof(Image)):ToTable()

	for iter_100_0, iter_100_1 in ipairs(var_100_2) do
		local var_100_3 = {
			name = "_Color",
			color = Color.white
		}

		if iter_100_1.material.shader.name == "UI/GrayScale" then
			var_100_3 = {
				name = "_GrayScale",
				color = Color.New(0.21176470588235294, 0.7137254901960784, 0.07058823529411765)
			}
		elseif iter_100_1.material.shader.name == "UI/Line_Add_Blue" then
			var_100_3 = {
				name = "_GrayScale",
				color = Color.New(1, 1, 1, 0.5882352941176471)
			}
		end

		table.insert(var_100_1, var_100_3)

		if iter_100_1.material == iter_100_1.defaultGraphicMaterial then
			iter_100_1.material = Material.Instantiate(iter_100_1.defaultGraphicMaterial)
		end

		table.insert(var_100_0, iter_100_1.material)
	end

	return var_100_0, var_100_1
end

function var_0_0._SetFadeColor(arg_101_0, arg_101_1, arg_101_2, arg_101_3)
	for iter_101_0, iter_101_1 in ipairs(arg_101_1) do
		if not IsNil(iter_101_1) then
			iter_101_1:SetColor(arg_101_2[iter_101_0].name, arg_101_2[iter_101_0].color * Color.New(arg_101_3, arg_101_3, arg_101_3))
		end
	end
end

function var_0_0.SetFadeColor(arg_102_0, arg_102_1, arg_102_2)
	local var_102_0, var_102_1 = arg_102_0:GetFadeColor(arg_102_1)

	arg_102_0:_SetFadeColor(var_102_0, var_102_1, arg_102_2)
end

function var_0_0._RevertFadeColor(arg_103_0, arg_103_1, arg_103_2)
	arg_103_0:_SetFadeColor(arg_103_1, arg_103_2, 1)
end

function var_0_0.RevertFadeColor(arg_104_0, arg_104_1)
	local var_104_0, var_104_1 = arg_104_0:GetFadeColor(arg_104_1)

	arg_104_0:_RevertFadeColor(var_104_0, var_104_1)
end

function var_0_0.fadeTransform(arg_105_0, arg_105_1, arg_105_2, arg_105_3, arg_105_4, arg_105_5, arg_105_6)
	if arg_105_4 <= 0 then
		if arg_105_6 then
			arg_105_6()
		end

		return
	end

	local var_105_0, var_105_1 = arg_105_0:GetFadeColor(arg_105_1)

	LeanTween.value(go(arg_105_1), arg_105_2, arg_105_3, arg_105_4):setOnUpdate(System.Action_float(function(arg_106_0)
		arg_105_0:_SetFadeColor(var_105_0, var_105_1, arg_106_0)
	end)):setOnComplete(System.Action(function()
		if arg_105_5 then
			arg_105_0:_RevertFadeColor(var_105_0, var_105_1)
		end

		if arg_105_6 then
			arg_105_6()
		end
	end))
end

function var_0_0.setPaintingAlpha(arg_108_0, arg_108_1, arg_108_2)
	local var_108_0 = {}
	local var_108_1 = {}
	local var_108_2 = arg_108_1:GetComponentsInChildren(typeof(Image)):ToTable()

	for iter_108_0, iter_108_1 in ipairs(var_108_2) do
		local var_108_3 = {
			name = "_Color",
			color = Color.white
		}

		if iter_108_1.material.shader.name == "UI/GrayScale" then
			var_108_3 = {
				name = "_GrayScale",
				color = Color.New(0.21176470588235294, 0.7137254901960784, 0.07058823529411765)
			}
		elseif iter_108_1.material.shader.name == "UI/Line_Add_Blue" then
			var_108_3 = {
				name = "_GrayScale",
				color = Color.New(1, 1, 1, 0.5882352941176471)
			}
		end

		table.insert(var_108_1, var_108_3)

		if iter_108_1.material == iter_108_1.defaultGraphicMaterial then
			iter_108_1.material = Material.Instantiate(iter_108_1.defaultGraphicMaterial)
		end

		table.insert(var_108_0, iter_108_1.material)
	end

	for iter_108_2, iter_108_3 in ipairs(var_108_0) do
		if not IsNil(iter_108_3) then
			iter_108_3:SetColor(var_108_1[iter_108_2].name, var_108_1[iter_108_2].color * Color.New(arg_108_2, arg_108_2, arg_108_2))
		end
	end
end

function var_0_0.RegisetEvent(arg_109_0, arg_109_1, arg_109_2)
	setButtonEnabled(arg_109_0._go, not arg_109_0.autoNext)
	onButton(arg_109_0, arg_109_0._go, function()
		if arg_109_0.pause or arg_109_0.stop then
			return
		end

		removeOnButton(arg_109_0._go)
		arg_109_2()
	end, SFX_PANEL)
end

function var_0_0.flashEffect(arg_111_0, arg_111_1, arg_111_2, arg_111_3, arg_111_4, arg_111_5, arg_111_6)
	arg_111_0.flashImg.color = arg_111_4 and Color(0, 0, 0) or Color(1, 1, 1)
	arg_111_0.flashCg.alpha = arg_111_1

	setActive(arg_111_0.flash, true)
	arg_111_0:TweenValueForcanvasGroup(arg_111_0.flashCg, arg_111_1, arg_111_2, arg_111_3, arg_111_5, arg_111_6)
end

function var_0_0.Flashout(arg_112_0, arg_112_1, arg_112_2)
	local var_112_0, var_112_1, var_112_2, var_112_3 = arg_112_1:GetFlashoutData()

	if not var_112_0 then
		arg_112_2()

		return
	end

	arg_112_0:flashEffect(var_112_0, var_112_1, var_112_2, var_112_3, 0, arg_112_2)
end

function var_0_0.flashin(arg_113_0, arg_113_1, arg_113_2)
	local var_113_0, var_113_1, var_113_2, var_113_3, var_113_4 = arg_113_1:GetFlashinData()

	if not var_113_0 then
		arg_113_2()

		return
	end

	arg_113_0:flashEffect(var_113_0, var_113_1, var_113_2, var_113_3, var_113_4, arg_113_2)
end

function var_0_0.UpdateBg(arg_114_0, arg_114_1)
	if arg_114_1:ShouldBgGlitchArt() then
		arg_114_0:SetBgGlitchArt(arg_114_1)
	else
		local var_114_0 = arg_114_1:GetBgName()

		if var_114_0 then
			setActive(arg_114_0.bgPanel, true)

			arg_114_0.bgPanelCg.alpha = 1

			local var_114_1 = arg_114_0.bgImage

			var_114_1.color = Color.New(1, 1, 1)
			var_114_1.sprite = arg_114_0:GetBg(var_114_0)
		end

		local var_114_2 = arg_114_1:GetBgShadow()

		if var_114_2 then
			local var_114_3 = arg_114_0.bgImage

			arg_114_0:TweenValue(var_114_3, var_114_2[1], var_114_2[2], var_114_2[3], 0, function(arg_115_0)
				var_114_3.color = Color.New(arg_115_0, arg_115_0, arg_115_0)
			end, nil)
		end

		if arg_114_1:IsBlackBg() then
			setActive(arg_114_0.curtain, true)

			arg_114_0.curtainCg.alpha = 1
		end

		local var_114_4, var_114_5 = arg_114_1:IsBlackFrontGround()

		if var_114_4 then
			arg_114_0.curtainFCg.alpha = var_114_5
		end

		setActive(arg_114_0.curtainF, var_114_4)
	end

	arg_114_0:ApplyOldPhotoEffect(arg_114_1)
	arg_114_0:OnBgUpdate(arg_114_1)

	local var_114_6 = arg_114_1:GetBgColor()

	arg_114_0.curtain:GetComponent(typeof(Image)).color = var_114_6
end

function var_0_0.ApplyOldPhotoEffect(arg_116_0, arg_116_1)
	local var_116_0 = arg_116_1:OldPhotoEffect()
	local var_116_1 = var_116_0 ~= nil

	setActive(arg_116_0.oldPhoto.gameObject, var_116_1)

	if var_116_1 then
		if type(var_116_0) == "table" then
			arg_116_0.oldPhoto.color = Color.New(var_116_0[1], var_116_0[2], var_116_0[3], var_116_0[4])
		else
			arg_116_0.oldPhoto.color = Color.New(0.62, 0.58, 0.14, 0.36)
		end
	end
end

function var_0_0.SetBgGlitchArt(arg_117_0, arg_117_1)
	setActive(arg_117_0.bgPanel, false)
	setActive(arg_117_0.bgGlitch, true)
end

function var_0_0.GetBg(arg_118_0, arg_118_1)
	if not arg_118_0.bgs[arg_118_1] then
		arg_118_0.bgs[arg_118_1] = LoadSprite("bg/" .. arg_118_1)
	end

	return arg_118_0.bgs[arg_118_1]
end

function var_0_0.LoadEffects(arg_119_0, arg_119_1, arg_119_2)
	local var_119_0 = arg_119_1:GetEffects()

	if #var_119_0 <= 0 then
		arg_119_2()

		return
	end

	local var_119_1 = {}

	for iter_119_0, iter_119_1 in ipairs(var_119_0) do
		local var_119_2 = iter_119_1.name
		local var_119_3 = iter_119_1.active
		local var_119_4 = iter_119_1.interlayer
		local var_119_5 = iter_119_1.center
		local var_119_6 = iter_119_1.adapt
		local var_119_7 = arg_119_0.effectPanel:Find(var_119_2) or arg_119_0.centerPanel:Find(var_119_2)

		if var_119_7 then
			setActive(var_119_7, var_119_3)
			setParent(var_119_7, var_119_5 and arg_119_0.centerPanel or arg_119_0.effectPanel.transform)

			if var_119_4 then
				arg_119_0:UpdateEffectInterLayer(var_119_2, var_119_7)
			end

			if not var_119_3 then
				arg_119_0:ClearEffectInterlayer(var_119_2)
			elseif isActive(var_119_7) then
				setActive(var_119_7, false)
				setActive(var_119_7, true)
			end

			if var_119_6 then
				arg_119_0:AdaptEffect(var_119_7)
			end
		else
			local var_119_8 = ""

			if checkABExist("ui/" .. var_119_2) then
				var_119_8 = "ui"
			elseif checkABExist("effect/" .. var_119_2) then
				var_119_8 = "effect"
			end

			if var_119_8 and var_119_8 ~= "" then
				table.insert(var_119_1, function(arg_120_0)
					LoadAnyAsync(var_119_8 .. "/" .. var_119_2, "", typeof(GameObject), function(arg_121_0)
						setParent(arg_121_0, var_119_5 and arg_119_0.centerPanel or arg_119_0.effectPanel.transform)

						arg_121_0.transform.localScale = Vector3.one

						setActive(arg_121_0, var_119_3)

						arg_121_0.name = var_119_2

						if var_119_4 then
							arg_119_0:UpdateEffectInterLayer(var_119_2, arg_121_0)
						end

						if var_119_3 == false then
							arg_119_0:ClearEffectInterlayer(var_119_2)
						end

						if var_119_6 then
							arg_119_0:AdaptEffect(arg_121_0)
						end

						arg_120_0()
					end)
				end)
			else
				originalPrint("not found effect", var_119_2)
			end
		end
	end

	parallelAsync(var_119_1, arg_119_2)
end

function var_0_0.AdaptEffect(arg_122_0, arg_122_1)
	local var_122_0 = 1.7777777777777777
	local var_122_1 = pg.UIMgr.GetInstance().OverlayMain.parent.sizeDelta
	local var_122_2 = var_122_1.x / var_122_1.y
	local var_122_3 = 1

	if var_122_0 < var_122_2 then
		var_122_3 = var_122_2 / var_122_0
	else
		var_122_3 = var_122_0 / var_122_2
	end

	tf(arg_122_1).localScale = Vector3(var_122_3, var_122_3, var_122_3)
end

function var_0_0.UpdateEffectInterLayer(arg_123_0, arg_123_1, arg_123_2)
	local var_123_0 = arg_123_0._go:GetComponent(typeof(Canvas)).sortingOrder
	local var_123_1 = arg_123_2:GetComponentsInChildren(typeof("UnityEngine.ParticleSystemRenderer")):ToTable()

	for iter_123_0, iter_123_1 in ipairs(var_123_1) do
		local var_123_2 = iter_123_1.sortingOrder

		if var_123_0 < var_123_2 then
			var_123_0 = var_123_2
		end
	end

	local var_123_3 = var_123_0 + 1
	local var_123_4 = GetOrAddComponent(arg_123_0.actorTr, typeof(Canvas))

	var_123_4.overrideSorting = true
	var_123_4.sortingOrder = var_123_3

	local var_123_5 = GetOrAddComponent(arg_123_0.frontTr, typeof(Canvas))

	var_123_5.overrideSorting = true
	var_123_5.sortingOrder = var_123_3 + 10
	arg_123_0.activeInterLayer = arg_123_1

	GetOrAddComponent(arg_123_0.frontTr, typeof(GraphicRaycaster))
end

function var_0_0.ClearEffectInterlayer(arg_124_0, arg_124_1)
	if arg_124_0.activeInterLayer == arg_124_1 then
		RemoveComponent(arg_124_0.frontTr, "GraphicRaycaster")
		RemoveComponent(arg_124_0.actorTr, "Canvas")
		RemoveComponent(arg_124_0.frontTr, "Canvas")

		arg_124_0.activeInterLayer = nil
	end
end

function var_0_0.ClearEffects(arg_125_0)
	removeAllChildren(arg_125_0.effectPanel)
	removeAllChildren(arg_125_0.centerPanel)

	if arg_125_0.activeInterLayer ~= nil then
		arg_125_0:ClearEffectInterlayer(arg_125_0.activeInterLayer)
	end
end

function var_0_0.PlaySoundEffect(arg_126_0, arg_126_1)
	if arg_126_1:ShouldPlaySoundEffect() then
		local var_126_0, var_126_1 = arg_126_1:GetSoundeffect()

		arg_126_0:DelayCall(var_126_1, function()
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(var_126_0)
		end)
	end

	if arg_126_1:ShouldPlayVoice() then
		arg_126_0:PlayVoice(arg_126_1)
	elseif arg_126_1:ShouldStopVoice() then
		arg_126_0:StopVoice()
	end
end

function var_0_0.StopVoice(arg_128_0)
	if arg_128_0.currentVoice then
		arg_128_0.currentVoice:Stop(true)

		arg_128_0.currentVoice = nil
	end
end

function var_0_0.PlayVoice(arg_129_0, arg_129_1)
	if arg_129_0.voiceDelayTimer then
		arg_129_0.voiceDelayTimer:Stop()

		arg_129_0.voiceDelayTimer = nil
	end

	arg_129_0:StopVoice()

	local var_129_0, var_129_1 = arg_129_1:GetVoice()
	local var_129_2

	var_129_2 = arg_129_0:CreateDelayTimer(var_129_1, function()
		if var_129_2 then
			var_129_2:Stop()
		end

		if arg_129_0.voiceDelayTimer then
			arg_129_0.voiceDelayTimer = nil
		end

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(var_129_0, function(arg_131_0)
			if arg_131_0 then
				arg_129_0.currentVoice = arg_131_0.playback
			end
		end)
	end)
	arg_129_0.voiceDelayTimer = var_129_2
end

function var_0_0.Reset(arg_132_0, arg_132_1, arg_132_2, arg_132_3)
	setActive(arg_132_0.spAnimPanel, false)
	setActive(arg_132_0.castPanel, false)
	setActive(arg_132_0.bgPanel, false)
	setActive(arg_132_0.frontTr, true)

	if arg_132_1 and arg_132_1:IsDialogueMode() and arg_132_2 and arg_132_2:IsDialogueMode() then
		-- block empty
	else
		setActive(arg_132_0.dialoguePanel, false)
	end

	setActive(arg_132_0.asidePanel, false)
	setActive(arg_132_0.curtain, false)
	setActive(arg_132_0.flash, false)
	setActive(arg_132_0.optionsCg.gameObject, false)
	setActive(arg_132_0.bgGlitch, false)
	setActive(arg_132_0.locationTr, false)

	arg_132_0.locationTr.localPosition = arg_132_0.locationTrPos
	arg_132_0.locationStatus = var_0_9
	arg_132_0.flashCg.alpha = 1
	arg_132_0.goCG.alpha = 1

	arg_132_0.animationPlayer:Stop()
	arg_132_0:OnReset(arg_132_1, arg_132_2, arg_132_3)
end

function var_0_0.Clear(arg_133_0, arg_133_1)
	if arg_133_0.step then
		arg_133_0:ClearMoveNodes(arg_133_0.step)
	end

	arg_133_0.bgs = {}
	arg_133_0.skipOption = nil
	arg_133_0.step = nil
	arg_133_0.goCG.alpha = 1
	arg_133_0.callback = nil
	arg_133_0.autoNext = nil
	arg_133_0.script = nil
	arg_133_0.bgImage.sprite = nil

	arg_133_0:OnClear()

	if arg_133_1 then
		arg_133_1()
	end

	pg.DelegateInfo.New(arg_133_0)
end

function var_0_0.StoryEnd(arg_134_0, arg_134_1)
	setActive(arg_134_0.iconImage.gameObject, false)

	arg_134_0.iconImage.sprite = nil
	arg_134_0.branchCodeList = {}
	arg_134_0.stop = false
	arg_134_0.pause = false

	if arg_134_0.voiceDelayTimer then
		arg_134_0.voiceDelayTimer:Stop()

		arg_134_0.voiceDelayTimer = nil
	end

	if arg_134_0.currentVoice then
		arg_134_0.currentVoice:Stop(true)

		arg_134_0.currentVoice = nil
	end

	arg_134_0:ClearCheckDispatcher()
	arg_134_0:ClearEffects()
	arg_134_0:Clear()
	arg_134_0:OnEnd(arg_134_1)
end

function var_0_0.PlayBgm(arg_135_0, arg_135_1)
	if arg_135_1:ShouldStopBgm() then
		arg_135_0:StopBgm()
	end

	if arg_135_1:ShoulePlayBgm() then
		local var_135_0, var_135_1, var_135_2 = arg_135_1:GetBgmData()

		arg_135_0:DelayCall(var_135_1, function()
			arg_135_0:RevertBgmVolume()
			pg.BgmMgr.GetInstance():TempPlay(var_135_0)
		end)

		if var_135_2 and var_135_2 > 0 then
			arg_135_0.defaultBgmVolume = pg.CriMgr.GetInstance():getBGMVolume()

			pg.CriMgr.GetInstance():setBGMVolume(var_135_2)
		end
	end
end

function var_0_0.StopBgm(arg_137_0, arg_137_1)
	arg_137_0:RevertBgmVolume()
	pg.BgmMgr.GetInstance():StopPlay()
end

function var_0_0.RevertBgmVolume(arg_138_0)
	if arg_138_0.defaultBgmVolume then
		pg.CriMgr.GetInstance():setBGMVolume(arg_138_0.defaultBgmVolume)

		arg_138_0.defaultBgmVolume = nil
	end
end

function var_0_0.StartUIAnimations(arg_139_0, arg_139_1, arg_139_2)
	parallelAsync({
		function(arg_140_0)
			arg_139_0:StartBlinkAnimation(arg_139_1, arg_140_0)
		end,
		function(arg_141_0)
			arg_139_0:StartBlinkWithColorAnimation(arg_139_1, arg_141_0)
		end,
		function(arg_142_0)
			arg_139_0:OnStartUIAnimations(arg_139_1, arg_142_0)
		end
	}, arg_139_2)
end

function var_0_0.StartBlinkAnimation(arg_143_0, arg_143_1, arg_143_2)
	if arg_143_1:ShouldBlink() then
		local var_143_0 = arg_143_1:GetBlinkData()
		local var_143_1 = var_143_0.black
		local var_143_2 = var_143_0.number
		local var_143_3 = var_143_0.dur
		local var_143_4 = var_143_0.delay
		local var_143_5 = var_143_0.alpha[1]
		local var_143_6 = var_143_0.alpha[2]
		local var_143_7 = var_143_0.wait

		arg_143_0.flashImg.color = var_143_1 and Color(0, 0, 0) or Color(1, 1, 1)

		setActive(arg_143_0.flash, true)

		local var_143_8 = {}

		for iter_143_0 = 1, var_143_2 do
			table.insert(var_143_8, function(arg_144_0)
				arg_143_0:TweenAlpha(arg_143_0.flash, var_143_5, var_143_6, var_143_3 / 2, 0, function()
					arg_143_0:TweenAlpha(arg_143_0.flash, var_143_6, var_143_5, var_143_3 / 2, var_143_7, arg_144_0)
				end)
			end)
		end

		seriesAsync(var_143_8, function()
			setActive(arg_143_0.flash, false)
		end)
	end

	arg_143_2()
end

function var_0_0.StartBlinkWithColorAnimation(arg_147_0, arg_147_1, arg_147_2)
	if arg_147_1:ShouldBlinkWithColor() then
		local var_147_0 = arg_147_1:GetBlinkWithColorData()
		local var_147_1 = var_147_0.color
		local var_147_2 = var_147_0.alpha

		arg_147_0.flashImg.color = Color(var_147_1[1], var_147_1[2], var_147_1[3], var_147_1[4])

		setActive(arg_147_0.flash, true)

		local var_147_3 = {}

		for iter_147_0, iter_147_1 in ipairs(var_147_2) do
			local var_147_4 = iter_147_1[1]
			local var_147_5 = iter_147_1[2]
			local var_147_6 = iter_147_1[3]
			local var_147_7 = iter_147_1[4]

			table.insert(var_147_3, function(arg_148_0)
				arg_147_0:TweenValue(arg_147_0.flash, var_147_4, var_147_5, var_147_6, var_147_7, function(arg_149_0)
					arg_147_0.flashCg.alpha = arg_149_0
				end, arg_148_0)
			end)
		end

		parallelAsync(var_147_3, function()
			setActive(arg_147_0.flash, false)
		end)
	end

	arg_147_2()
end

function var_0_0.OnStart(arg_151_0, arg_151_1)
	return
end

function var_0_0.OnReset(arg_152_0, arg_152_1, arg_152_2, arg_152_3)
	arg_152_3()
end

function var_0_0.OnBgUpdate(arg_153_0, arg_153_1)
	return
end

function var_0_0.OnInit(arg_154_0, arg_154_1, arg_154_2, arg_154_3)
	if arg_154_3 then
		arg_154_3()
	end
end

function var_0_0.OnStartUIAnimations(arg_155_0, arg_155_1, arg_155_2)
	if arg_155_2 then
		arg_155_2()
	end
end

function var_0_0.OnEnter(arg_156_0, arg_156_1, arg_156_2, arg_156_3)
	if arg_156_3 then
		arg_156_3()
	end
end

function var_0_0.OnWillExit(arg_157_0, arg_157_1, arg_157_2, arg_157_3)
	arg_157_3()
end

function var_0_0.OnWillClear(arg_158_0, arg_158_1)
	return
end

function var_0_0.OnClear(arg_159_0)
	return
end

function var_0_0.OnEnd(arg_160_0, arg_160_1)
	return
end

return var_0_0
