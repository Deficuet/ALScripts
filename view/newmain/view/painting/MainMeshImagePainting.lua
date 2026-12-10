local var_0_0 = class("MainMeshImagePainting", import(".MainBasePainting"))

var_0_0.DEFAULT_HEIGHT = 0
var_0_0.TOUCH_HEIGHT = 20
var_0_0.TOUCH_LOOP = 1
var_0_0.TOUCH_DURATION = 0.1
var_0_0.CHAT_HEIGHT = 15
var_0_0.CHAT_DURATION = 0.3
var_0_0.BREATH_HEIGHT = -10
var_0_0.BREATH_DURATION = 2.3
var_0_0.PAINTING_VARIANT_NORMAL = 0
var_0_0.PAINTING_VARIANT_EX = 1

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	var_0_0.super.Ctor(arg_1_0, arg_1_1, arg_1_2)

	arg_1_0.uiCamera = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
end

function var_0_0.StaticGetPaintingName(arg_2_0)
	local var_2_0 = arg_2_0

	if checkABExist("painting/" .. var_2_0 .. "_n") and PlayerPrefs.GetInt("paint_hide_other_obj_" .. var_2_0, 0) ~= 0 then
		var_2_0 = var_2_0 .. "_n"
	end

	if HXSet.isHx() then
		return var_2_0
	end

	local var_2_1 = getProxy(SettingsProxy):GetMainPaintingVariantFlag(arg_2_0) == var_0_0.PAINTING_VARIANT_EX

	if var_2_1 and not checkABExist("painting/" .. var_2_0 .. "_ex") then
		return var_2_0
	end

	return var_2_1 and var_2_0 .. "_ex" or var_2_0
end

function var_0_0.GetPaintingName(arg_3_0)
	return var_0_0.StaticGetPaintingName(arg_3_0.paintingName)
end

function var_0_0.OnLoad(arg_4_0, arg_4_1)
	local var_4_0 = arg_4_0:GetPaintingName()

	arg_4_0:ClearScalePart()

	if IsNil(arg_4_0.container) then
		return
	end

	arg_4_0:GetLoader():GetPaintingPrefab({
		arg_4_0.container,
		var_4_0,
		"mainNormal"
	}, true, function(arg_5_0)
		if arg_4_0:IsExited() then
			arg_4_0:Unload()

			return
		end

		arg_4_0.loadPaintingName = var_4_0
		arg_4_0._paintingGO = arg_5_0

		local var_5_0 = arg_4_0:InitSpecialTouch()

		arg_4_0:InitSpecialDrag(var_5_0)

		if arg_4_0.expression then
			ShipExpressionHelper.UpdateExpression(arg_4_0._paintingGO, arg_4_0.paintingName, arg_4_0.expression)
		end

		arg_4_0:InitScalePart()
		arg_4_1()
	end)
end

function var_0_0.GetCenterPos(arg_6_0)
	if arg_6_0:IsLoaded() then
		local var_6_0 = arg_6_0._paintingGO
		local var_6_1 = (0.5 - var_6_0.pivot.x) * var_6_0.sizeDelta.x
		local var_6_2 = var_6_0.localPosition + Vector3(var_6_1, 0, 0)

		return (var_6_0:TransformPoint(var_6_2))
	else
		return var_0_0.super.GetCenterPos(arg_6_0)
	end
end

function var_0_0.PlayChangeSkinActionIn(arg_7_0, arg_7_1)
	if arg_7_1 and arg_7_1.callback then
		arg_7_1.callback({
			flag = true
		})
	end
end

function var_0_0.PlayChangeSkinActionOut(arg_8_0, arg_8_1)
	if arg_8_1 and arg_8_1.callback then
		arg_8_1.callback({
			flag = true
		})
	end
end

function var_0_0.InitSpecialTouch(arg_9_0)
	local var_9_0 = findTF(arg_9_0._paintingGO, "Touch")

	if not var_9_0 then
		return
	end

	setActive(var_9_0, true)

	local var_9_1 = {}

	eachChild(var_9_0, function(arg_10_0)
		onButton(arg_9_0, arg_10_0, function()
			local var_11_0 = arg_9_0:GetSpecialTouchEvent(arg_10_0.name)

			arg_9_0:TriggerEvent(var_11_0)
			arg_9_0:TriggerPersonalTask(arg_9_0.ship.groupId)
		end)

		var_9_1[arg_10_0] = arg_10_0.rect
	end)

	return var_9_1
end

function var_0_0.InitSpecialDrag(arg_12_0, arg_12_1)
	local var_12_0 = findTF(arg_12_0._paintingGO, "Drag")

	if not var_12_0 then
		return
	end

	if PLATFORM_CODE == PLATFORM_CH and HXSet.isHx() then
		setActive(var_12_0, false)

		return
	end

	setActive(var_12_0, true)

	local var_12_1 = GetOrAddComponent(var_12_0, typeof(EventTriggerListener))
	local var_12_2 = Vector2(0, 0)

	arg_12_0.isDrag = false

	var_12_1:AddBeginDragFunc(function(arg_13_0, arg_13_1)
		arg_12_0.isDrag = true
		var_12_2 = arg_13_1.position
	end)
	var_12_1:AddDragEndFunc(function(arg_14_0, arg_14_1)
		arg_12_0.isDrag = false

		local var_14_0 = arg_14_1.position - var_12_2

		if math.abs(var_14_0.x) > 50 or math.abs(var_14_0.y) > 50 then
			arg_12_0:SwitchToVariant(var_12_0)
		end
	end)

	if arg_12_1 and table.getCount(arg_12_1) > 0 then
		var_12_1:AddPointUpFunc(function(arg_15_0, arg_15_1)
			if arg_12_0.isDrag then
				return
			end

			local var_15_0

			for iter_15_0, iter_15_1 in pairs(arg_12_1) do
				local var_15_1 = LuaHelper.ScreenToLocal(iter_15_0, arg_15_1.position, arg_12_0.uiCamera)

				if iter_15_1:Contains(var_15_1) then
					var_15_0 = iter_15_0

					break
				end
			end

			if var_15_0 then
				triggerButton(var_15_0)
			else
				triggerButton(arg_12_0.container)
			end
		end)
	end

	local var_12_3 = GetOrAddComponent(var_12_0, "UILongPressTrigger").onLongPressed

	var_12_3:RemoveAllListeners()
	var_12_3:AddListener(function()
		arg_12_0:OnLongPress()
	end)
end

function var_0_0.SwitchToVariant(arg_17_0, arg_17_1)
	pg.UIMgr.GetInstance():LoadingOn(false)
	getProxy(SettingsProxy):SwitchMainPaintingVariantFlag(arg_17_0.paintingName)
	seriesAsync({
		function(arg_18_0)
			local var_18_0 = arg_17_0:GetPaintingName()

			pg.PoolMgr.GetInstance():PreloadAsset("painting/" .. var_18_0, "", nil, true, arg_18_0)
		end,
		function(arg_19_0)
			arg_17_0:PlayVariantEffect(arg_17_1, arg_19_0)
		end,
		function(arg_20_0)
			onDelayTick(arg_20_0, 0.5)
		end,
		function(arg_21_0)
			arg_17_0:UnloadOnlyPainting()
			arg_17_0:Load(arg_17_0.ship, function()
				return
			end)
			onDelayTick(arg_21_0, 1)
		end
	}, function()
		arg_17_0:ClearEffect()
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

function var_0_0.PlayVariantEffect(arg_24_0, arg_24_1, arg_24_2)
	local var_24_0 = getProxy(SettingsProxy):GetMainPaintingVariantFlag(arg_24_0.paintingName) == var_0_0.PAINTING_VARIANT_EX
	local var_24_1 = var_24_0 and "lihui_qiehuan01" or "lihui_qiehuan02"

	if arg_24_0.effectRequest then
		arg_24_0:GetLoader():CancelRequest(arg_24_0.effectRequest)

		arg_24_0.effectRequest = nil
	end

	arg_24_0.effectRequest = arg_24_0:GetLoader():GetPrefab("ui/" .. var_24_1, "", true, function(arg_25_0)
		pg.ViewUtils.SetLayer(arg_25_0.transform, Layer.UI)

		arg_24_0.effectGo = arg_25_0
		arg_24_0.effectGo.name = var_24_1

		if arg_24_0:IsExited() then
			arg_24_0:ClearEffect()

			return
		end

		setParent(arg_25_0, arg_24_0.container)

		arg_24_0.effectGo.transform.position = arg_24_1.position

		if var_24_0 then
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_EXPLOSIVE_SKIN)
		else
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_ANTI_EXPLOSIVE_SKIN)
		end

		arg_24_2()
	end)
end

function var_0_0.ClearEffect(arg_26_0)
	if arg_26_0.effectTimer then
		arg_26_0.effectTimer:Stop()

		arg_26_0.effectTimer = nil
	end

	if arg_26_0.effectRequest then
		arg_26_0:GetLoader():CancelRequest(arg_26_0.effectRequest)

		arg_26_0.effectRequest = nil
	end
end

function var_0_0.ClearSpecialDrag(arg_27_0)
	if PLATFORM_CODE == PLATFORM_CH and HXSet.isHx() then
		return
	end

	local var_27_0 = findTF(arg_27_0._paintingGO, "Drag")

	if not var_27_0 then
		return
	end

	local var_27_1 = GetOrAddComponent(var_27_0, typeof(EventTriggerListener))

	var_27_1:AddBeginDragFunc(nil)
	var_27_1:AddDragEndFunc(nil)
	var_27_1:AddPointUpFunc(nil)
	GetOrAddComponent(var_27_0, "UILongPressTrigger").onLongPressed:RemoveAllListeners()
end

function var_0_0.OnClick(arg_28_0)
	local var_28_0 = arg_28_0:CollectTouchEvents()
	local var_28_1 = var_28_0[math.ceil(math.random(#var_28_0))]

	arg_28_0:TriggerEvent(var_28_1)
end

function var_0_0.OnLongPress(arg_29_0)
	if arg_29_0.isFoldState then
		return
	end

	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.SHIPINFO, {
		shipId = arg_29_0.ship.id
	})
end

function var_0_0.OnEnableTimerEvent(arg_30_0)
	if arg_30_0._nextChatTime and Time.realtimeSinceStartup < arg_30_0._nextChatTime then
		return false
	end

	return true
end

function var_0_0.StartChatAnimtion(arg_31_0, arg_31_1, arg_31_2)
	var_0_0.super.StartChatAnimtion(arg_31_0, arg_31_1, arg_31_2)

	arg_31_0._nextChatTime = Time.realtimeSinceStartup + arg_31_1
end

function var_0_0.OnDisplayWorld(arg_32_0, arg_32_1)
	local var_32_0 = arg_32_0.ship:getCVIntimacy()
	local var_32_1, var_32_2 = ShipExpressionHelper.SetExpression(arg_32_0._paintingGO, arg_32_0.paintingName, arg_32_1, var_32_0, arg_32_0.ship:getSkinId())

	arg_32_0.expression = var_32_2
end

function var_0_0.OnTriggerEvent(arg_33_0)
	arg_33_0:Shake(var_0_0.TOUCH_HEIGHT, var_0_0.TOUCH_DURATION, var_0_0.TOUCH_LOOP)
end

function var_0_0.OnTriggerEventAuto(arg_34_0)
	arg_34_0:Shake(var_0_0.CHAT_HEIGHT, var_0_0.CHAT_DURATION)
end

function var_0_0.Shake(arg_35_0, arg_35_1, arg_35_2, arg_35_3)
	local var_35_0
	local var_35_1 = arg_35_1

	if var_35_0 then
		var_35_1 = arg_35_1 - var_0_0.DEFAULT_HEIGHT + var_35_0
	end

	arg_35_3 = arg_35_3 or math.random(3) - 1

	if arg_35_3 == 0 then
		return
	end

	local var_35_2 = arg_35_0._paintingGO

	if not var_35_2 then
		return
	end

	LeanTween.cancel(go(var_35_2))
	LeanTween.moveY(rtf(var_35_2), var_35_1, 0.1):setLoopPingPong(arg_35_3):setOnComplete(System.Action(function()
		arg_35_0:Breath()
	end))
end

function var_0_0.Breath(arg_37_0)
	local var_37_0 = arg_37_0._paintingGO

	if not var_37_0 then
		return
	end

	print("start breath")

	local var_37_1
	local var_37_2 = var_37_1 or var_0_0.BREATH_HEIGHT
	local var_37_3 = var_37_1 and var_37_1 - 10 or var_0_0.DEFAULT_HEIGHT

	LeanTween.cancel(go(var_37_0))
	LeanTween.moveY(rtf(var_37_0), var_37_3, var_0_0.BREATH_DURATION):setLoopPingPong():setEase(LeanTweenType.easeInOutCubic):setFrom(var_37_2)
end

function var_0_0.StopBreath(arg_38_0)
	local var_38_0 = arg_38_0._paintingGO

	if not var_38_0 then
		return
	end

	print("stop breath")
	LeanTween.cancel(go(var_38_0))
end

function var_0_0.OnEnableOrDisableDragAndZoom(arg_39_0, arg_39_1)
	if arg_39_1 then
		arg_39_0:StopBreath()
	else
		arg_39_0:Breath()
	end
end

function var_0_0.OnPaintingFade(arg_40_0, arg_40_1)
	if not arg_40_0:IsLoaded() then
		return
	end

	if arg_40_1 then
		arg_40_0:StopBreath()
	else
		arg_40_0:Breath()
	end
end

function var_0_0.GetPaintingTransform(arg_41_0)
	return tf(arg_41_0._paintingGO)
end

function var_0_0.GetPartScaleData(arg_42_0)
	return pg.ship_skin_template[arg_42_0.ship:getSkinId()].part_scale.paint
end

function var_0_0.GetPartStateType(arg_43_0)
	return MainPaintingView.STATE_PAINTING
end

function var_0_0.OnFold(arg_44_0, arg_44_1)
	if not arg_44_1 then
		arg_44_0:Breath()
	end
end

function var_0_0.GetOffset(arg_45_0)
	return MainPaintingView.MESH_POSITION_X_OFFSET
end

function var_0_0.OnResume(arg_46_0)
	checkCullResume(arg_46_0._paintingGO)
	arg_46_0:Breath()
	arg_46_0:emit(NewMainScene.PAINTING_LOAD_COMPLETE)
end

function var_0_0.Unload(arg_47_0)
	var_0_0.super.Unload(arg_47_0)

	arg_47_0.expression = nil
end

function var_0_0.OnUnload(arg_48_0)
	arg_48_0:ClearSpecialDrag()

	if arg_48_0.loadPaintingName and arg_48_0._paintingGO then
		local var_48_0 = arg_48_0._paintingGO.transform.parent.parent

		if var_48_0 then
			arg_48_0:GetLoader():RemoveInst(var_48_0)
		else
			Destroy(arg_48_0._paintingGO)
		end

		arg_48_0.loadPaintingName = nil
	end
end

function var_0_0.OnPause(arg_49_0)
	arg_49_0:StopBreath()
	arg_49_0:ClearEffect()
end

function var_0_0.Dispose(arg_50_0)
	var_0_0.super.Dispose(arg_50_0)
	arg_50_0:ClearEffect()
end

return var_0_0
