local var_0_0 = class("PileGameView")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0.controller = arg_2_1
end

function var_0_0.SetUI(arg_3_0, arg_3_1)
	pg.DelegateInfo.New(arg_3_0)

	arg_3_0._go = arg_3_1
	arg_3_0._tf = tf(arg_3_1)
	arg_3_0.bg = arg_3_0._tf:Find("AD")
	arg_3_0.curtainTF = arg_3_0._tf:Find("AD/curtain")
	arg_3_0.countDown = arg_3_0.curtainTF:Find("Text"):GetComponent(typeof(Text))
	arg_3_0.itemTpl = arg_3_0._tf:Find("AD/item")
	arg_3_0.groundTpl = arg_3_0._tf:Find("AD/ground")
	arg_3_0.gameContainer = arg_3_0._tf:Find("AD/game")
	arg_3_0.itemsContainer = arg_3_0._tf:Find("AD/game/items")
	arg_3_0.scoreTxt = arg_3_0._tf:Find("AD/score_panel/Text"):GetComponent(typeof(Text))
	arg_3_0.heats = {
		arg_3_0._tf:Find("AD/score_panel/heart1"),
		arg_3_0._tf:Find("AD/score_panel/heart2"),
		arg_3_0._tf:Find("AD/score_panel/heart3")
	}
	arg_3_0.manjuuAnim = arg_3_0._tf:Find("AD/npc/manjuu"):GetComponent(typeof(Animator))
	arg_3_0.anikiAnim = arg_3_0._tf:Find("AD/npc/aniki"):GetComponent(typeof(Animator))
	arg_3_0.manjuuPilot = arg_3_0._tf:Find("AD/npc/manjuu_pilot")
	arg_3_0.backBtn = arg_3_0._tf:Find("AD/back")
	arg_3_0.exitPanel = arg_3_0._tf:Find("AD/exit_panel")
	arg_3_0.exitPanelConfirmBtn = arg_3_0.exitPanel:Find("frame/confirm")
	arg_3_0.exitPanelCancelBtn = arg_3_0.exitPanel:Find("frame/cancel")
	arg_3_0.resultPanel = arg_3_0._tf:Find("AD/result")
	arg_3_0.endGameBtn = arg_3_0.resultPanel:Find("frame/endGame")
	arg_3_0.finalScoreTxt = arg_3_0.resultPanel:Find("frame/score/Text"):GetComponent(typeof(Text))
	arg_3_0.highestScoreText = arg_3_0.resultPanel:Find("frame/highestscore/Text"):GetComponent(typeof(Text))
	arg_3_0.itemIndexTF = arg_3_0._tf:Find("AD/score_panel/index/target")
	arg_3_0.overviewPanel = arg_3_0._tf:Find("overview")
	arg_3_0.startBtn = arg_3_0._tf:Find("overview/start")
	arg_3_0.helpBtn = arg_3_0._tf:Find("overview/help")
	arg_3_0.deathLine = arg_3_0._tf:Find("death_line")
	arg_3_0.safeLine = arg_3_0._tf:Find("safe_line")
	arg_3_0.itemCollider = arg_3_0._tf:Find("item_collider")
	arg_3_0.items = {}
	arg_3_0.itemRequests = {}
	arg_3_0.bgMgr = PileGameBgMgr.New(arg_3_0._tf:Find("AD/bgs"))
end

function var_0_0.OnEnterGame(arg_4_0, arg_4_1)
	arg_4_0.viewData = arg_4_1
	arg_4_0.gameHelpTip = arg_4_0.viewData.tip and arg_4_0.viewData.tip or nil

	setActive(arg_4_0.overviewPanel, true)
	setActive(arg_4_0.bg, false)
	onButton(arg_4_0, arg_4_0.startBtn, function()
		arg_4_0.controller:StartGame()
	end, SFX_PANEL)
	onButton(arg_4_0, arg_4_0.helpBtn, function()
		pg.MsgboxMgr.GetInstance():ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = arg_4_0.gameHelpTip or pg.gametip.pile_game_notice.tip
		})
	end, SFX_PANEL)
	onButton(arg_4_0, arg_4_0.backBtn, function()
		arg_4_0:ShowExitMsg()
	end, SFX_PANEL)
end

function var_0_0.ShowExitMsg(arg_8_0)
	pg.UIMgr.GetInstance():BlurPanel(arg_8_0.exitPanel)
	setActive(arg_8_0.exitPanel, true)

	local function var_8_0()
		setActive(arg_8_0.exitPanel, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_8_0.exitPanel, arg_8_0.bg)
	end

	onButton(arg_8_0, arg_8_0.exitPanelCancelBtn, var_8_0, SFX_PANEL)
	onButton(arg_8_0, arg_8_0.exitPanelConfirmBtn, function()
		var_8_0()
		arg_8_0.controller:OnEndGame(false)
	end, SFX_PANEL)
end

function var_0_0.DoCurtain(arg_11_0, arg_11_1)
	seriesAsync({
		function(arg_12_0)
			arg_11_0.bgMgr:Init(arg_12_0)
		end,
		function(arg_13_0)
			setActive(arg_11_0.overviewPanel, false)
			setActive(arg_11_0.bg, true)
			setActive(arg_11_0.curtainTF, true)
			setAnchoredPosition(arg_11_0.anikiAnim.gameObject, {
				x = -177,
				y = 158
			})

			local var_13_0 = 4

			arg_11_0.timer = Timer.New(function()
				var_13_0 = var_13_0 - 1

				if var_13_0 == 3 then
					pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_STEP_PILE_COUNTDOWN)
				end

				arg_11_0.countDown.text = var_13_0

				if var_13_0 == 0 then
					setActive(arg_11_0.curtainTF, false)
					arg_13_0()
				end
			end, 1, 4)

			arg_11_0.timer:Start()
			arg_11_0.timer.func()
		end
	}, arg_11_1)
end

function var_0_0.UpdateScore(arg_15_0, arg_15_1, arg_15_2)
	arg_15_0.scoreTxt.text = arg_15_1

	local var_15_0 = false

	if arg_15_1 > 0 and arg_15_1 % PileGameConst.LEVEL_TO_HAPPY_ANIM == 0 then
		arg_15_0.manjuuAnim:SetTrigger("happy")
		arg_15_0.anikiAnim:SetTrigger("nice")

		var_15_0 = true
	end

	local var_15_1 = arg_15_0.items[arg_15_2]

	if var_15_1 and var_15_0 then
		var_15_1:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("win")
	elseif var_15_1 then
		var_15_1:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("idle")
	end

	if arg_15_2 then
		local var_15_2 = arg_15_2.position.x

		arg_15_0.itemIndexTF.localPosition = Vector3(var_15_2 / PileGameConst.RATIO, 0, 0)

		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_STEP_PILE_SUCCESS)
	end
end

function var_0_0.UpdateFailedCnt(arg_16_0, arg_16_1, arg_16_2, arg_16_3, arg_16_4)
	for iter_16_0, iter_16_1 in ipairs(arg_16_0.heats) do
		setActive(iter_16_1, arg_16_2 < iter_16_0)
	end

	if arg_16_3 then
		arg_16_0.anikiAnim:SetTrigger("miss")
		arg_16_0.items[arg_16_4]:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("miss")
	end
end

function var_0_0.AddPile(arg_17_0, arg_17_1, arg_17_2, arg_17_3)
	arg_17_0.itemRequests[arg_17_1] = arg_17_0:GetLoader():GetPrefab("Stacks/" .. arg_17_1.gname, "", true, function(arg_18_0)
		local var_18_0 = tf(arg_18_0)

		SetParent(var_18_0, arg_17_0.itemsContainer)

		var_18_0.sizeDelta = arg_17_1.sizeDelta
		var_18_0.pivot = arg_17_1.pivot
		go(var_18_0).name = arg_17_1.name .. "_" .. arg_17_1.gname
		arg_17_0.items[arg_17_1] = var_18_0
		var_18_0.eulerAngles = Vector3(0, 0, 0)

		arg_17_0:OnItemPositionChange(arg_17_1)
		setActive(var_18_0, not arg_17_2)

		if not arg_17_2 then
			var_18_0:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("exit")
		end

		if PileGameConst.DEBUG then
			arg_17_0:AddPileCollider(arg_17_1)
		end

		arg_17_3()
	end)
end

function var_0_0.OnStartDrop(arg_19_0, arg_19_1, arg_19_2, arg_19_3)
	if arg_19_3 then
		arg_19_0.manjuuAnim:SetBool("despair", PileGameController.DROP_AREA_WARN == arg_19_2)
	else
		arg_19_0.manjuuAnim:SetTrigger("shock")
	end

	arg_19_0.items[arg_19_1]:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("drop")
end

function var_0_0.OnItemPositionChange(arg_20_0, arg_20_1)
	local var_20_0 = arg_20_0.items[arg_20_1]

	if var_20_0 then
		var_20_0.localPosition = arg_20_1.position
	end
end

function var_0_0.OnItemPositionChangeWithAnim(arg_21_0, arg_21_1, arg_21_2)
	local var_21_0 = arg_21_0.items[arg_21_1]

	if var_21_0 then
		LeanTween.moveLocalY(go(var_21_0), arg_21_1.position.y, PileGameConst.SINK_TIME):setOnComplete(System.Action(arg_21_2))
	end
end

function var_0_0.OnItemIndexPositionChange(arg_22_0, arg_22_1)
	local var_22_0 = arg_22_1.position.x
	local var_22_1 = arg_22_1.position.y

	arg_22_0.prevPosition = arg_22_0.prevPosition or arg_22_0.manjuuPilot.localPosition.x

	local var_22_2 = 0
	local var_22_3 = 1

	if var_22_0 - arg_22_0.prevPosition <= 0 then
		var_22_2 = var_22_0 + 140
		var_22_3 = -1
	else
		var_22_2 = var_22_0 - 140
	end

	local var_22_4 = var_22_1 + arg_22_1.sizeDelta.y + arg_22_0.manjuuPilot.rect.height / 2

	arg_22_0.manjuuPilot.localPosition = Vector3(var_22_2, var_22_4, 0)
	arg_22_0.manjuuPilot.localScale = Vector3(var_22_3, 1, 1)
	arg_22_0.prevPosition = var_22_0
end

function var_0_0.OnExceedingTheHighestScore(arg_23_0)
	arg_23_0.manjuuAnim:SetTrigger("satisfied")
end

function var_0_0.DoSink(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = getAnchoredPosition(arg_24_0.anikiAnim.gameObject)

	LeanTween.value(arg_24_0.anikiAnim.gameObject, var_24_0.y, var_24_0.y - arg_24_1, PileGameConst.SINK_TIME):setOnUpdate(System.Action_float(function(arg_25_0)
		setAnchoredPosition(arg_24_0.anikiAnim.gameObject, {
			y = arg_25_0
		})
	end)):setOnComplete(System.Action(arg_24_2))
	arg_24_0.bgMgr:DoMove(arg_24_1)
end

function var_0_0.OnRemovePile(arg_26_0, arg_26_1)
	local var_26_0 = arg_26_0.items[arg_26_1]

	if var_26_0 then
		if PileGameConst.DEBUG then
			Destroy(var_26_0:Find("collider").gameObject)
		end

		var_26_0:Find("anim"):GetComponent(typeof(Animator)):SetTrigger("exit")

		var_26_0.eulerAngles = Vector3(0, 0, 0)
		arg_26_0.items[arg_26_1] = nil
	end

	if arg_26_0.itemRequests[arg_26_1] then
		arg_26_0:GetLoader():CancelRequest(arg_26_0.itemRequests[arg_26_1])

		arg_26_0.itemRequests[arg_26_1] = nil
	end
end

function var_0_0.PlaySpeAction(arg_27_0, arg_27_1)
	local var_27_0 = arg_27_0.items[arg_27_1]

	if var_27_0 then
		local var_27_1 = arg_27_1.speActionCount

		if var_27_1 == 0 then
			return
		end

		local var_27_2 = math.random(1, var_27_1) - 1
		local var_27_3 = var_27_2 == 0 and "spe" or "spe" .. var_27_2

		var_27_0:Find("anim"):GetComponent(typeof(Animator)):SetTrigger(var_27_3)
	end
end

function var_0_0.OnGameStart(arg_28_0)
	onButton(arg_28_0, arg_28_0.bg, function()
		arg_28_0.controller:Drop()
	end, SFX_PANEL)
end

function var_0_0.OnGameExited(arg_30_0)
	setActive(arg_30_0.overviewPanel, true)
	setActive(arg_30_0.bg, false)

	arg_30_0.itemsContainer.eulerAngles = Vector3(0, 0, 0)
	arg_30_0.itemsContainer.pivot = Vector2(0.5, 0.5)

	arg_30_0.bgMgr:Clear()

	if PileGameConst.DEBUG then
		Destroy(arg_30_0.gameContainer:Find("ground").gameObject)
		Destroy(arg_30_0.gameContainer:Find("deathLineR").gameObject)
		Destroy(arg_30_0.gameContainer:Find("deathLineL").gameObject)
		Destroy(arg_30_0.gameContainer:Find("safeLineL").gameObject)
		Destroy(arg_30_0.gameContainer:Find("safeLineR").gameObject)
	end
end

function var_0_0.OnGameEnd(arg_31_0, arg_31_1, arg_31_2)
	(function()
		pg.UIMgr.GetInstance():BlurPanel(arg_31_0.resultPanel)
		setActive(arg_31_0.resultPanel, true)
		onButton(arg_31_0, arg_31_0.endGameBtn, function()
			setActive(arg_31_0.resultPanel, false)
			pg.UIMgr.GetInstance():UnOverlayPanel(arg_31_0.resultPanel, arg_31_0.bg)
			arg_31_0.controller:ExitGame()
		end)

		arg_31_0.finalScoreTxt.text = arg_31_1
		arg_31_0.highestScoreText.text = arg_31_2
	end)()
end

function var_0_0.OnShake(arg_34_0, arg_34_1)
	local var_34_0 = getAnchoredPosition(arg_34_0.anikiAnim)

	setAnchoredPosition(arg_34_0.anikiAnim, {
		x = var_34_0.x + arg_34_1
	})
end

function var_0_0.OnCollapse(arg_35_0, arg_35_1, arg_35_2, arg_35_3)
	local function var_35_0(arg_36_0, arg_36_1, arg_36_2, arg_36_3)
		LeanTween.value(go(arg_35_0.itemsContainer), arg_36_0, arg_36_1, arg_36_2):setOnUpdate(System.Action_float(function(arg_37_0)
			arg_35_0.itemsContainer.eulerAngles = Vector3(0, 0, arg_37_0)
		end)):setOnComplete(System.Action(arg_36_3))
	end

	seriesAsync({
		function(arg_38_0)
			arg_35_0.manjuuAnim:SetTrigger("shock")

			local var_38_0 = 0.5 + arg_35_1 / arg_35_0.itemsContainer.rect.width

			arg_35_0.itemsContainer.pivot = Vector2(var_38_0, 0)

			local var_38_1 = arg_35_2 == 1 and -35 or 35

			var_35_0(0, var_38_1, 0.5, function()
				arg_38_0(var_38_1)
			end)
		end,
		function(arg_40_0, arg_40_1)
			local var_40_0 = {}
			local var_40_1 = _.values(arg_35_0.items)

			table.sort(var_40_1, function(arg_41_0, arg_41_1)
				return arg_41_0.localPosition.y < arg_41_1.localPosition.y
			end)

			for iter_40_0, iter_40_1 in ipairs(var_40_1) do
				table.insert(var_40_0, function(arg_42_0)
					local var_42_0 = arg_35_2 == 1 and -90 or 90

					parallelAsync({
						function(arg_43_0)
							var_35_0(arg_40_1, var_42_0, 1, arg_43_0)
						end,
						function(arg_44_0)
							local var_44_0 = arg_35_2 == 1 and -356 or 356

							LeanTween.value(go(iter_40_1), 0, var_44_0, 1):setOnUpdate(System.Action_float(function(arg_45_0)
								iter_40_1.eulerAngles = Vector3(0, 0, arg_45_0)
							end)):setOnComplete(System.Action(arg_44_0))
						end,
						function(arg_46_0)
							LeanTween.moveLocalY(go(iter_40_1), iter_40_1.localPosition.y + 50 * iter_40_0, 1):setOnComplete(System.Action(arg_46_0))
						end
					}, arg_42_0)
				end)
			end

			parallelAsync(var_40_0, arg_40_0)
		end
	}, arg_35_3)
end

function var_0_0.InitSup(arg_47_0, arg_47_1)
	if PileGameConst.DEBUG then
		local var_47_0 = arg_47_1.ground
		local var_47_1 = cloneTplTo(arg_47_0.groundTpl, arg_47_0.gameContainer, "ground")

		var_47_1.sizeDelta = var_47_0.sizeDelta
		var_47_1.pivot = var_47_0.pivot
		var_47_1.localPosition = var_47_0.position
		cloneTplTo(arg_47_0.deathLine, arg_47_0.gameContainer, "deathLineR").localPosition = Vector3(arg_47_1.deathLine.y, 0, 0)
		cloneTplTo(arg_47_0.deathLine, arg_47_0.gameContainer, "deathLineL").localPosition = Vector3(arg_47_1.deathLine.x, 0, 0)
		cloneTplTo(arg_47_0.safeLine, arg_47_0.gameContainer, "safeLineL").localPosition = Vector3(arg_47_1.safeLine.x, 0, 0)
		cloneTplTo(arg_47_0.safeLine, arg_47_0.gameContainer, "safeLineR").localPosition = Vector3(arg_47_1.safeLine.y, 0, 0)
	end
end

function var_0_0.AddPileCollider(arg_48_0, arg_48_1)
	local var_48_0 = arg_48_0.items[arg_48_1]
	local var_48_1 = cloneTplTo(arg_48_0.itemCollider, var_48_0, "collider")
	local var_48_2 = arg_48_1.collider
	local var_48_3 = (0.5 - arg_48_1.pivot.x) * arg_48_1.sizeDelta.x + var_48_2.offset.x
	local var_48_4 = (0.5 - arg_48_1.pivot.y) * arg_48_1.sizeDelta.y + var_48_2.offset.y

	var_48_1.localPosition = Vector3(var_48_3, var_48_4, 0)
	var_48_1.sizeDelta = var_48_2.sizeDelta
end

function var_0_0.onBackPressed(arg_49_0)
	if isActive(arg_49_0.resultPanel) then
		setActive(arg_49_0.resultPanel, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_49_0.resultPanel, arg_49_0.bg)
		arg_49_0.controller:ExitGame()

		return true
	elseif isActive(arg_49_0.exitPanel) then
		setActive(arg_49_0.exitPanel, false)
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_49_0.exitPanel, arg_49_0.bg)

		return true
	elseif isActive(arg_49_0.bg) then
		arg_49_0.controller:ExitGame()

		if arg_49_0.timer then
			arg_49_0.timer:Stop()

			arg_49_0.timer = nil
		end

		return true
	end

	return false
end

function var_0_0.Dispose(arg_50_0)
	pg.DelegateInfo.Dispose(arg_50_0)

	if arg_50_0.timer then
		arg_50_0.timer:Stop()

		arg_50_0.timer = nil
	end

	arg_50_0.bgMgr:Clear()
end

return var_0_0
