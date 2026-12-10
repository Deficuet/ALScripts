local var_0_0 = class("TowerClimbingMap")

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0._tf = arg_1_1.gameView
	arg_1_0.view = arg_1_1
	arg_1_0.map = arg_1_2
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Init(arg_3_0, arg_3_1)
	arg_3_0.blocks = {}
	arg_3_0.groundContainer = arg_3_0._tf:Find("game")
	arg_3_0.blockPlayCon = arg_3_0.groundContainer:Find("block_play_con")

	setAnchoredPosition(arg_3_0.blockPlayCon, {
		x = 0,
		y = 0
	})

	arg_3_0.blockContainer = arg_3_0.blockPlayCon:Find("blocks")
	arg_3_0.hearts = {
		arg_3_0._tf:Find("prints/score/hearts/1"),
		arg_3_0._tf:Find("prints/score/hearts/2"),
		arg_3_0._tf:Find("prints/score/hearts/3")
	}
	arg_3_0.score = arg_3_0._tf:Find("prints/score/Text"):GetComponent(typeof(Text))
	arg_3_0.heartProgress = arg_3_0._tf:Find("prints/score/progress")
	arg_3_0.heartProgressTxt = arg_3_0._tf:Find("prints/score/progress/Text"):GetComponent(typeof(Text))
	arg_3_0.bg = TowerClimbBgMgr.New(arg_3_0._tf:Find("bgs"))

	arg_3_0.bg:Init(arg_3_0.map.id, arg_3_1)

	arg_3_0.npc = arg_3_0._tf:Find("prints/npc")

	arg_3_0:LoadEffect(arg_3_0.map.id)

	arg_3_0.tip = arg_3_0._tf:Find("prints/tip")

	setActive(arg_3_0.tip, false)

	arg_3_0.requestDic = {}
	arg_3_0.timers = {}
end

function var_0_0.LoadEffect(arg_4_0, arg_4_1)
	local var_4_0 = TowerClimbingGameSettings.MAPID2EFFECT[arg_4_1]

	if var_4_0 then
		for iter_4_0, iter_4_1 in ipairs(var_4_0) do
			local var_4_1 = iter_4_1[1]
			local var_4_2 = iter_4_1[2]

			arg_4_0:LoadSingleEffect(var_4_1, var_4_2)
		end
	end
end

function var_0_0.LoadSingleEffect(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	arg_5_0.requestDic[arg_5_1] = arg_5_0:GetLoader():GetPrefab("ui/" .. arg_5_1, "", true, function(arg_6_0)
		arg_6_0.name = arg_5_1

		SetParent(arg_6_0, arg_5_0.groundContainer)

		arg_6_0.transform.anchoredPosition3D = Vector3(arg_5_2[1], arg_5_2[2], -200)

		setActive(arg_6_0, true)
		existCall(arg_5_3, arg_6_0)
	end)
end

function var_0_0.ReturnEffect(arg_7_0, arg_7_1)
	local var_7_0 = TowerClimbingGameSettings.MAPID2EFFECT[arg_7_1]

	if var_7_0 then
		for iter_7_0, iter_7_1 in ipairs(var_7_0) do
			local var_7_1 = iter_7_1[1]

			if arg_7_0.requestDic[var_7_1] then
				arg_7_0:GetLoader():CancelRequest(arg_7_0.requestDic[var_7_1])

				arg_7_0.requestDic[var_7_1] = nil
			end
		end
	end
end

function var_0_0.OnReachAwardScore(arg_8_0)
	if LOCK_TOWERCLIMBING_AWARD then
		return
	end

	if arg_8_0.tipTimer then
		arg_8_0.tipTimer:Stop()

		arg_8_0.tipTimer = nil
	end

	setActive(arg_8_0.tip, true)

	arg_8_0.tipTimer = Timer.New(function()
		setActive(arg_8_0.tip, false)
		arg_8_0.tipTimer:Stop()

		arg_8_0.tipTimer = nil
	end, 3, 1)

	arg_8_0.tipTimer:Start()

	local var_8_0 = arg_8_0.groundContainer:InverseTransformPoint(arg_8_0.npc.position)
	local var_8_1 = arg_8_0.groundContainer:InverseTransformPoint(arg_8_0.player._tf.position)

	local function var_8_2()
		local function var_10_0()
			setActive(arg_8_0.awardEffect1, true)

			arg_8_0.awardTimer = Timer.New(function()
				setActive(arg_8_0.awardEffect1, false)
			end, 2, 1)

			arg_8_0.awardTimer:Start()
		end

		if not arg_8_0.awardEffect1 then
			local var_10_1 = {
				var_8_0.x,
				var_8_0.y
			}

			arg_8_0:LoadSingleEffect(TowerClimbingGameSettings.AWARDEFFECT1, var_10_1, function(arg_13_0)
				arg_8_0.awardEffect1 = arg_13_0

				var_10_0()
			end)
		else
			var_10_0()
		end
	end

	local function var_8_3()
		local var_14_0 = Vector3(var_8_0.x, var_8_1.y + 200, -200)
		local var_14_1 = {}

		table.insert(var_14_1, Vector3(var_8_1.x, var_8_1.y, -200))
		table.insert(var_14_1, var_14_0)
		table.insert(var_14_1, var_14_0)
		table.insert(var_14_1, Vector3(var_8_0.x, var_8_0.y, -200))

		arg_8_0.awardEffect.transform.localPosition = Vector3(var_8_1.x, var_8_1.y, -200)

		setActive(arg_8_0.awardEffect, true)
		LeanTween.moveLocal(arg_8_0.awardEffect, var_14_1, 1):setOnComplete(System.Action(function()
			setActive(arg_8_0.awardEffect, false)
			var_8_2()
		end))
	end

	if not arg_8_0.awardEffect then
		local var_8_4 = {
			var_8_1.x,
			var_8_1.y
		}

		arg_8_0:LoadSingleEffect(TowerClimbingGameSettings.AWARDEFFECT, var_8_4, function(arg_16_0)
			arg_8_0.awardEffect = arg_16_0

			var_8_3()
		end)
	else
		var_8_3()
	end
end

function var_0_0.GetFirstBlock(arg_17_0)
	return arg_17_0.blocks[1]
end

function var_0_0.GetHitBlock(arg_18_0, arg_18_1)
	local var_18_0 = _.detect(arg_18_0.blocks, function(arg_19_0)
		return arg_19_0.go == arg_18_1
	end)

	if var_18_0 then
		return var_18_0
	end
end

function var_0_0.OnCreateGround(arg_20_0, arg_20_1, arg_20_2)
	arg_20_0.ground = arg_20_1

	TowerClimbingResMgr.GetGround(arg_20_1.name, function(arg_21_0)
		arg_20_0.groundGo = arg_21_0
		arg_21_0.name = "manjuu"

		SetParent(arg_21_0.transform, arg_20_0.groundContainer)

		arg_21_0.transform.anchoredPosition = arg_20_1.position

		setActive(arg_21_0, true)
		arg_21_0:GetComponent("SpineAnimUI"):SetAction("normal", 0)
		setText(arg_20_0.groundGo.transform:Find("Text"), "")
		arg_20_2()
	end)
end

function var_0_0.TranslateBlockPosition(arg_22_0, arg_22_1)
	return arg_22_0.blockContainer:InverseTransformVector(arg_22_0.groundContainer:TransformVector(arg_22_1))
end

function var_0_0.OnCreateBlock(arg_23_0, arg_23_1, arg_23_2)
	TowerClimbingResMgr.GetBlock(arg_23_1.type, function(arg_24_0)
		SetParent(arg_24_0, arg_23_0.blockContainer)

		arg_24_0.transform.anchoredPosition = arg_23_0:TranslateBlockPosition(arg_23_1.position)
		arg_24_0.name = TowerClimbingGameSettings.BLOCK_NAME

		setActive(arg_24_0, true)

		local var_24_0 = arg_24_0:GetComponentsInChildren(typeof(UnityEngine.Collider2D)):ToTable()

		table.insert(arg_23_0.blocks, {
			go = arg_24_0,
			block = arg_23_1,
			colliders = var_24_0
		})
		arg_23_0:OnActiveBlock(arg_23_1)

		local var_24_1 = TowerClimbingGameSettings.FIRE_TIME[1]
		local var_24_2 = TowerClimbingGameSettings.FIRE_TIME[2]
		local var_24_3 = math.random(var_24_1, var_24_2)
		local var_24_4 = arg_24_0.transform:Find("firer")

		if var_24_4 then
			local var_24_5 = var_24_4:GetComponent(typeof(Animation))

			arg_23_0.timers[arg_23_1.level] = Timer.New(function()
				var_24_5:Play("action")
			end, var_24_3, -1)

			arg_23_0.timers[arg_23_1.level]:Start()
		end

		arg_23_2()
	end)
end

function var_0_0.OnActiveBlock(arg_26_0, arg_26_1)
	local var_26_0 = _.detect(arg_26_0.blocks, function(arg_27_0)
		return arg_27_0.block.level == arg_26_1.level
	end)

	for iter_26_0, iter_26_1 in ipairs(var_26_0.colliders) do
		iter_26_1.enabled = arg_26_1.isActive
	end
end

function var_0_0.SinkHandler(arg_28_0, arg_28_1, arg_28_2)
	local var_28_0 = arg_28_0.blockPlayCon.anchoredPosition.y
	local var_28_1 = arg_28_0.blockPlayCon.anchoredPosition.y - arg_28_1

	LeanTween.value(arg_28_0.blockPlayCon.gameObject, var_28_0, var_28_1, 0.2):setOnUpdate(System.Action_float(function(arg_29_0)
		setAnchoredPosition(arg_28_0.blockPlayCon, {
			y = arg_29_0
		})
	end)):setEase(LeanTweenType.easeOutQuad):setOnComplete(System.Action(arg_28_2))
end

function var_0_0.OnBlockDestory(arg_30_0, arg_30_1)
	if arg_30_0.timers[arg_30_1] then
		arg_30_0.timers[arg_30_1]:Stop()

		arg_30_0.timers[arg_30_1] = nil
	end

	local var_30_0 = _.detect(arg_30_0.blocks, function(arg_31_0)
		return arg_31_0.block.level == arg_30_1
	end)

	TowerClimbingResMgr.ReturnBlock(var_30_0.block.type, var_30_0.go)
end

function var_0_0.OnSink(arg_32_0, arg_32_1, arg_32_2)
	arg_32_0.bg:DoMove(arg_32_1, arg_32_2)
	arg_32_2()
end

function var_0_0.OnPlayerLifeUpdate(arg_33_0, arg_33_1)
	triggerToggle(arg_33_0.hearts[3], arg_33_1 >= 3)
	triggerToggle(arg_33_0.hearts[2], arg_33_1 >= 2)
	triggerToggle(arg_33_0.hearts[1], arg_33_1 >= 1)

	arg_33_0.heartProgressTxt.text = arg_33_1 .. "/" .. 3

	setFillAmount(arg_33_0.heartProgress, arg_33_1 / 3)
end

function var_0_0.OnScoreUpdate(arg_34_0, arg_34_1)
	arg_34_0.score.text = arg_34_1
end

function var_0_0.OnCreatePlayer(arg_35_0, arg_35_1, arg_35_2)
	arg_35_0.player = TowerClimbingPlayer.New(arg_35_0, arg_35_1)

	arg_35_0.player:Init(arg_35_2)
end

function var_0_0.OnEnableStab(arg_36_0, arg_36_1, arg_36_2)
	local var_36_0 = _.detect(arg_36_0.blocks, function(arg_37_0)
		return arg_37_0.block.level == arg_36_1.level
	end)

	assert(var_36_0)

	local var_36_1 = var_36_0.go:GetComponent(typeof(UnityEngine.Collider2D))

	for iter_36_0, iter_36_1 in ipairs(var_36_0.colliders) do
		if iter_36_1 ~= var_36_1 then
			iter_36_1.enabled = arg_36_2
		end
	end
end

function var_0_0.OnEnableGround(arg_38_0, arg_38_1)
	arg_38_0.groundGo:GetComponent(typeof(UnityEngine.Collider2D)).enabled = arg_38_1
end

function var_0_0.GetPlayer(arg_39_0)
	return arg_39_0.player
end

function var_0_0.SendEvent(arg_40_0, arg_40_1, ...)
	local var_40_0 = arg_40_0.view.controller

	var_40_0[arg_40_1](var_40_0, unpack({
		...
	}))
end

function var_0_0.OnGroundRuning(arg_41_0)
	arg_41_0.groundGo:GetComponent("SpineAnimUI"):SetAction("up", 0)
end

function var_0_0.OnGroundPositionChange(arg_42_0, arg_42_1)
	setAnchoredPosition(arg_42_0.groundGo.transform, arg_42_1)
end

function var_0_0.OnGroundSleepTimeChange(arg_43_0, arg_43_1)
	local var_43_0 = math.ceil(arg_43_1)

	if var_43_0 > 0 then
		setText(arg_43_0.groundGo.transform:Find("Text"), var_43_0)
	else
		setText(arg_43_0.groundGo.transform:Find("Text"), "")
	end
end

function var_0_0.Dispose(arg_44_0)
	if arg_44_0.awardTimer then
		arg_44_0.awardTimer:Stop()

		arg_44_0.awardTimer = nil
	end

	arg_44_0.bg:Clear()

	if arg_44_0.requestDic then
		for iter_44_0, iter_44_1 in pairs(arg_44_0.requestDic) do
			arg_44_0:GetLoader():CancelRequest(iter_44_1)
		end

		arg_44_0.requestDic = nil
	end

	if arg_44_0.tipTimer then
		arg_44_0.tipTimer:Stop()
	end

	arg_44_0.tipTimer = nil

	for iter_44_2, iter_44_3 in pairs(arg_44_0.timers or {}) do
		iter_44_3:Stop()
	end

	arg_44_0.timers = nil

	if arg_44_0.player then
		arg_44_0.player:Dispose()

		arg_44_0.player = nil
	end

	if arg_44_0.ground and not IsNil(arg_44_0.groundGo) then
		TowerClimbingResMgr.ReturnGround(arg_44_0.ground.name, arg_44_0.groundGo)
	end

	if arg_44_0.blocks then
		for iter_44_4, iter_44_5 in ipairs(arg_44_0.blocks) do
			if not IsNil(iter_44_5.go) then
				TowerClimbingResMgr.ReturnBlock(iter_44_5.block.type, iter_44_5.go)
			end
		end

		arg_44_0.blocks = nil
	end
end

return var_0_0
