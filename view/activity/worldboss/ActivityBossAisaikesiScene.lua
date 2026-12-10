local var_0_0 = class("ActivityBossAisaikesiScene", import(".ActivityBossSceneTemplate"))

var_0_0.ASKSRemasterStage = 1201204

function var_0_0.getUIName(arg_1_0)
	return "ActivityBossAisaikesiUI"
end

function var_0_0.didEnter(arg_2_0)
	var_0_0.super.didEnter(arg_2_0)

	local var_2_0 = 0

	onButton(arg_2_0, arg_2_0.mainTF:Find("logo"), function()
		var_2_0 = var_2_0 + 1

		if var_2_0 >= 10 then
			arg_2_0:RemasterSuffering()

			var_2_0 = 0

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(10 - var_2_0)
	end)
end

function var_0_0.UpdatePage(arg_4_0)
	var_0_0.super.UpdatePage(arg_4_0)
end

function var_0_0.EnterAnim(arg_5_0)
	local function var_5_0()
		var_0_0.super.EnterAnim(arg_5_0)
		arg_5_0._loader:GetPrefab("ui/ASKS_Loop", "", true, function(arg_7_0)
			setParent(arg_7_0, arg_5_0.mainTF)
			setAnchoredPosition(arg_7_0, {
				x = -154.7,
				y = -120.9
			})
			tf(arg_7_0):SetAsFirstSibling()

			arg_5_0.raidarAnim = arg_7_0

			setActive(arg_7_0, true)
		end)
	end

	if not arg_5_0.contextData.showAni then
		var_5_0()

		return
	end

	arg_5_0.contextData.showAni = nil

	local var_5_1 = arg_5_0.mainTF:Find("logo")

	setActive(var_5_1, false)

	local var_5_2

	local function var_5_3()
		setActive(var_5_1, true)
		setActive(var_5_2, false)

		if arg_5_0.requestAnim then
			arg_5_0._loader:CancelRequest(arg_5_0.requestAnim)

			arg_5_0.requestAnim = nil
		end
	end

	arg_5_0.requestAnim = arg_5_0._loader:GetPrefab("ui/asks", "asks", true, function(arg_9_0)
		setParent(arg_9_0, arg_5_0._tf)

		var_5_2 = arg_9_0

		local var_9_0
		local var_9_1 = arg_9_0:GetComponent("DftAniEvent")

		var_9_1:SetEndEvent(var_5_3)
		var_9_1:SetTriggerEvent(function()
			var_5_0()

			var_9_0 = true
		end)
		onButton(arg_5_0, arg_9_0, function()
			var_9_0 = var_9_0 or var_5_0() or true

			var_5_3()
		end)
	end)
end

function var_0_0.RemasterSuffering(arg_12_0)
	local var_12_0 = GameObject.New("Mask")
	local var_12_1 = var_12_0:AddComponent(typeof(RectTransform))

	var_12_1.anchorMin = Vector2.zero
	var_12_1.anchorMax = Vector2.one

	local var_12_2 = var_12_0:AddComponent(typeof(Image))

	var_12_2.color = Color.New(0, 0, 0, 1)
	var_12_2.raycastTarget = false

	var_12_1:SetParent(arg_12_0._tf)
	pg.NewStoryMgr.GetInstance():Play("AISAIKESICAIDAN", function()
		arg_12_0:emit(arg_12_0.contextData.mediatorClass.ON_PERFORM_COMBAT, arg_12_0.ASKSRemasterStage)
	end)
end

function var_0_0.willExit(arg_14_0)
	var_0_0.super.willExit(arg_14_0)
end

return var_0_0
