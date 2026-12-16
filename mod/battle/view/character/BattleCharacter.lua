ys = ys or {}

local var_0_0 = ys
local var_0_1 = var_0_0.Battle.BattleUnitEvent
local var_0_2 = var_0_0.Battle.BattleBuffEvent
local var_0_3 = var_0_0.Battle.BattleConst
local var_0_4 = var_0_0.Battle.BattleConfig
local var_0_5 = var_0_0.Battle.BattleResourceManager
local var_0_6 = var_0_0.Battle.BattleFormulas
local var_0_7 = class("BattleCharacter", var_0_0.Battle.BattleSceneObject)

var_0_0.Battle.BattleCharacter = var_0_7
var_0_7.__name = "BattleCharacter"

local var_0_8 = Vector2(-1200, -1200)
local var_0_9 = Vector3.New(0.3, -1.8, 0)

var_0_7.AIM_OFFSET = Vector3.New(0, -3.5, 0)

function var_0_7.Ctor(arg_1_0)
	var_0_7.super.Ctor(arg_1_0)
	arg_1_0:Init()
end

function var_0_7.Init(arg_2_0)
	var_0_0.EventListener.AttachEventListener(arg_2_0)
	arg_2_0:InitBulletFactory()
	arg_2_0:InitEffectView()

	arg_2_0._tagFXList = {}
	arg_2_0._cacheFXList = {}
	arg_2_0._allFX = {}
	arg_2_0._bulletCache = {}
	arg_2_0._weaponRegisterList = {}
	arg_2_0._characterPos = Vector3.zero
	arg_2_0._orbitCount = 0
	arg_2_0._orbitList = {}
	arg_2_0._orbitSpineOrderOffset = 0
	arg_2_0._orbitActionCacheList = {}
	arg_2_0._orbitSpeedUpdateList = {}
	arg_2_0._orbitActionUpdateList = {}
	arg_2_0._inViewArea = false
	arg_2_0._alwaysHideArrow = false
	arg_2_0._hideHP = false
	arg_2_0._referenceVector = Vector3.zero
	arg_2_0._referenceVectorCache = Vector3.zero
	arg_2_0._referenceVectorTemp = Vector3.zero
	arg_2_0._referenceUpdateFlag = false
	arg_2_0._referenceVectorBorn = nil
	arg_2_0._hpBarPos = Vector3.zero
	arg_2_0._arrowVector = Vector3.zero
	arg_2_0._arrowAngleVector = Vector3.zero
	arg_2_0._blinkDict = {}
	arg_2_0._blinkList = {}
	arg_2_0._blinkSeq = 0
	arg_2_0._blinkTweenId = nil
	arg_2_0._instantBlink = false
	arg_2_0._blinkCurColor = nil
	arg_2_0._coverSpineHPBarOffset = 0
	arg_2_0._shaderType = nil
	arg_2_0._color = nil
	arg_2_0._actionIndex = nil
end

function var_0_7.InitBulletFactory(arg_3_0)
	arg_3_0._bulletFactoryList = var_0_0.Battle.BattleBulletFactory.GetFactoryList()
end

function var_0_7.SetUnitData(arg_4_0, arg_4_1)
	arg_4_0._unitData = arg_4_1

	arg_4_0:AddUnitEvent()
end

function var_0_7.SetBoneList(arg_5_0)
	arg_5_0._boneList = {}
	arg_5_0._remoteBoneTable = {}
	arg_5_0._bonePosTable = nil
	arg_5_0._posMatrix = nil

	local var_5_0 = arg_5_0:GetInitScale()

	for iter_5_0, iter_5_1 in pairs(arg_5_0._unitData:GetTemplate().bound_bone) do
		if iter_5_0 ~= "remote" then
			arg_5_0:insertBondList(iter_5_0, iter_5_1)
		end
	end

	for iter_5_2, iter_5_3 in pairs(var_0_4.CommonBone) do
		arg_5_0:insertBondList(iter_5_2, iter_5_3)
	end
end

function var_0_7.insertBondList(arg_6_0, arg_6_1, arg_6_2)
	for iter_6_0, iter_6_1 in ipairs(arg_6_2) do
		if type(iter_6_1) == "table" then
			local var_6_0 = {}

			var_6_0[#var_6_0 + 1] = Vector3(iter_6_1[1], iter_6_1[2], iter_6_1[3])
			arg_6_0._boneList[arg_6_1] = var_6_0
		end
	end
end

function var_0_7.SpawnBullet(arg_7_0, arg_7_1, arg_7_2, arg_7_3, arg_7_4)
	local var_7_0 = arg_7_0._bulletFactoryList[arg_7_1:GetTemplate().type]
	local var_7_1 = arg_7_0._unitData:GetRemoteBoundBone(arg_7_2)
	local var_7_2 = arg_7_4 or var_7_1 or arg_7_0:GetBonePos(arg_7_2)

	var_7_0:CreateBullet(arg_7_0._tf, arg_7_1, var_7_2, arg_7_3, arg_7_0._unitData:GetDirection())
end

function var_0_7.GetBonePos(arg_8_0, arg_8_1)
	local var_8_0 = arg_8_0._boneList[arg_8_1]

	if var_8_0 == nil or #var_8_0 == 0 then
		for iter_8_0, iter_8_1 in pairs(arg_8_0._boneList) do
			var_8_0 = iter_8_1

			break
		end
	end

	local var_8_1

	if not arg_8_0._posMatrix then
		var_8_1 = arg_8_0._tf.localToWorldMatrix
		arg_8_0._posMatrix = var_8_1
		arg_8_0._bonePosTable = {}
	else
		var_8_1 = arg_8_0._posMatrix
	end

	local var_8_2 = arg_8_0._bonePosTable[arg_8_1]

	if var_8_2 == nil then
		var_8_2 = {}

		for iter_8_2, iter_8_3 in ipairs(var_8_0) do
			var_8_2[#var_8_2 + 1] = var_8_1:MultiplyPoint3x4(iter_8_3)
		end

		arg_8_0._bonePosTable[arg_8_1] = var_8_2
	end

	if #var_8_2 == 1 then
		return var_8_2[1]
	else
		return var_8_2[math.floor(math.Random(0, #var_8_2)) + 1]
	end
end

function var_0_7.GetBoneList(arg_9_0)
	return arg_9_0._boneList
end

function var_0_7.AddFXOffsets(arg_10_0, arg_10_1, arg_10_2)
	arg_10_0._FXAttachPoint = arg_10_1
	arg_10_0._FXOffset = arg_10_2
end

function var_0_7.GetFXOffsets(arg_11_0, arg_11_1)
	arg_11_1 = arg_11_1 or 1

	return arg_11_0._FXOffset[arg_11_1]
end

function var_0_7.GetAttachPoint(arg_12_0)
	return arg_12_0._FXAttachPoint
end

function var_0_7.GetSpecificFXScale(arg_13_0)
	return {}
end

function var_0_7.PlayFX(arg_14_0, arg_14_1)
	local var_14_0 = arg_14_0:GetFactory():GetFXPool():GetFX(arg_14_1)

	pg.EffectMgr.GetInstance():PlayBattleEffect(var_14_0, arg_14_0:GetPosition(), true)
end

function var_0_7.AddFX(arg_15_0, arg_15_1, arg_15_2, arg_15_3, arg_15_4)
	local var_15_0 = arg_15_0:GetFactory():GetFXPool():GetCharacterFX(arg_15_1, arg_15_0, not arg_15_2, function(arg_16_0)
		if arg_15_4 then
			arg_15_4()
		end

		arg_15_0._allFX[arg_16_0] = nil
	end, arg_15_3)

	if arg_15_2 then
		local var_15_1 = arg_15_0._cacheFXList[arg_15_1] or {}

		table.insert(var_15_1, var_15_0)

		arg_15_0._cacheFXList[arg_15_1] = var_15_1
	end

	arg_15_0._allFX[var_15_0] = true

	return var_15_0
end

function var_0_7.RemoveFX(arg_17_0, arg_17_1)
	if arg_17_0._allFX and arg_17_0._allFX[arg_17_1] then
		arg_17_0._allFX[arg_17_1] = nil

		var_0_5.GetInstance():DestroyOb(arg_17_1)
	end
end

function var_0_7.RemoveCacheFX(arg_18_0, arg_18_1)
	local var_18_0 = arg_18_0._cacheFXList[arg_18_1]

	if var_18_0 ~= nil and #var_18_0 > 0 then
		local var_18_1 = table.remove(var_18_0)

		arg_18_0._allFX[var_18_1] = nil

		var_0_5.GetInstance():DestroyOb(var_18_1)
	end
end

function var_0_7.AddWaveFX(arg_19_0, arg_19_1)
	arg_19_0._waveFX = arg_19_0:AddFX(arg_19_1)
end

function var_0_7.RemoveWaveFX(arg_20_0)
	if not arg_20_0._waveFX then
		return
	end

	arg_20_0:RemoveFX(arg_20_0._waveFX)
end

function var_0_7.onAddBuffClock(arg_21_0, arg_21_1)
	local var_21_0 = arg_21_1.Data

	if var_21_0.isActive then
		if not arg_21_0._buffClock then
			arg_21_0._factory:MakeBuffClock(arg_21_0)
		end

		arg_21_0._buffClock:Casting(var_21_0)
	else
		arg_21_0._buffClock:Interrupt(var_21_0)
	end
end

function var_0_7.AddBlink(arg_22_0, arg_22_1, arg_22_2, arg_22_3, arg_22_4, arg_22_5, arg_22_6, arg_22_7)
	if arg_22_0._unitData:GetDiveInvisible() then
		return nil
	end

	if not arg_22_0._unitData:GetExposed() then
		return nil
	end

	arg_22_4 = arg_22_4 or 0.1
	arg_22_5 = arg_22_5 or 0.1
	arg_22_6 = arg_22_6 or false
	arg_22_7 = arg_22_7 or 0.18

	local var_22_0 = {
		r = arg_22_1,
		g = arg_22_2,
		b = arg_22_3,
		a = arg_22_7,
		peroid = arg_22_4,
		duration = arg_22_5
	}
	local var_22_1 = -1

	if not arg_22_6 then
		var_22_1 = arg_22_0:pushBlinkData(var_22_0)
	end

	arg_22_0:setBlink(Color.New(arg_22_1, arg_22_2, arg_22_3, arg_22_7), arg_22_4, arg_22_5, arg_22_6)

	return var_22_1
end

function var_0_7.RemoveBlink(arg_23_0, arg_23_1)
	local var_23_0 = arg_23_0._blinkDict[arg_23_1]

	if var_23_0 then
		arg_23_0._blinkDict[arg_23_1] = nil

		for iter_23_0 = #arg_23_0._blinkList, 1, -1 do
			if arg_23_0._blinkList[iter_23_0] == var_23_0 then
				table.remove(arg_23_0._blinkList, iter_23_0)

				break
			end
		end
	end

	local var_23_1 = #arg_23_0._blinkList

	if var_23_1 == 0 then
		if arg_23_0._blinkTweenId and LeanTween.isTweening(arg_23_0._blinkTweenId) and arg_23_0._instantBlink then
			return
		end

		arg_23_0:cancelBlinkTween()
		arg_23_0:setBlinkColor(Color.New(0, 0, 0, 0))

		arg_23_0._instantBlink = false
	else
		local var_23_2 = arg_23_0._blinkList[var_23_1]

		arg_23_0:setBlink(Color.New(var_23_2.r, var_23_2.g, var_23_2.b, var_23_2.a), var_23_2.peroid, var_23_2.duration, false)
	end
end

function var_0_7.pushBlinkData(arg_24_0, arg_24_1)
	local var_24_0 = arg_24_0._blinkSeq

	arg_24_0._blinkSeq = arg_24_0._blinkSeq + 1
	arg_24_0._blinkDict[var_24_0] = arg_24_1

	table.insert(arg_24_0._blinkList, arg_24_1)

	return var_24_0
end

function var_0_7.getSpineRenderer(arg_25_0)
	if not arg_25_0._go then
		return nil
	end

	if arg_25_0._blinkRendererGo ~= arg_25_0._go then
		arg_25_0._blinkRendererGo = arg_25_0._go
		arg_25_0._blinkRenderer = arg_25_0._go:GetComponent(typeof(Renderer))
	end

	return arg_25_0._blinkRenderer
end

function var_0_7.setBlinkColor(arg_26_0, arg_26_1)
	arg_26_0._blinkCurColor = arg_26_1

	local var_26_0 = arg_26_0:getSpineRenderer()

	if not var_26_0 then
		return
	end

	local var_26_1 = var_26_0.sharedMaterials

	for iter_26_0 = 0, var_26_1.Length - 1 do
		local var_26_2 = var_26_1[iter_26_0]

		if var_26_2 and var_26_2:HasProperty("_Color") then
			var_26_2:SetColor("_Color", arg_26_1)
		end
	end
end

function var_0_7.cancelBlinkTween(arg_27_0)
	if arg_27_0._blinkTweenId and LeanTween.isTweening(arg_27_0._blinkTweenId) then
		LeanTween.cancel(arg_27_0._blinkTweenId)
	end

	arg_27_0._blinkTweenId = nil
end

function var_0_7.setBlink(arg_28_0, arg_28_1, arg_28_2, arg_28_3, arg_28_4)
	if not arg_28_0._go then
		return
	end

	local var_28_0 = true
	local var_28_1 = Color.New(0, 0, 0, 0)

	if arg_28_0._blinkTweenId and LeanTween.isTweening(arg_28_0._blinkTweenId) then
		if arg_28_0._instantBlink and arg_28_4 then
			LeanTween.cancel(arg_28_0._blinkTweenId)
		elseif not arg_28_0._instantBlink then
			LeanTween.cancel(arg_28_0._blinkTweenId)

			var_28_1 = arg_28_0._blinkCurColor or var_28_1
		else
			var_28_0 = false
		end
	end

	if not var_28_0 then
		return
	end

	arg_28_0._instantBlink = arg_28_4

	local var_28_2 = arg_28_1
	local var_28_3 = math.floor(arg_28_3 / arg_28_2 + 0.0001)

	arg_28_0._blinkTweenId = LeanTween.value(arg_28_0._go, 0, 1, arg_28_2):setLoopPingPong(var_28_3):setOnUpdate(System.Action_float(function(arg_29_0)
		arg_28_0:setBlinkColor(Color.Lerp(var_28_1, var_28_2, arg_29_0))
	end)):setOnComplete(System.Action(function()
		arg_28_0._blinkTweenId = nil

		local var_30_0 = #arg_28_0._blinkList

		if var_30_0 == 0 then
			arg_28_0:setBlinkColor(Color.New(0, 0, 0, 0))

			arg_28_0._instantBlink = false
		else
			local var_30_1 = arg_28_0._blinkList[var_30_0]

			arg_28_0:setBlink(Color.New(var_30_1.r, var_30_1.g, var_30_1.b, var_30_1.a), var_30_1.peroid, var_30_1.duration, false)
		end
	end)).id
end

function var_0_7.AddShaderColor(arg_31_0, arg_31_1)
	if not arg_31_0._unitData:GetExposed() then
		return
	end

	arg_31_1 = arg_31_1 or Color.New(0, 0, 0, 0)

	arg_31_0:setBlinkColor(arg_31_1)
end

function var_0_7.GetPosition(arg_32_0)
	return arg_32_0._characterPos
end

function var_0_7.GetUnitData(arg_33_0)
	return arg_33_0._unitData
end

function var_0_7.GetDestroyFXID(arg_34_0)
	return arg_34_0:GetUnitData():GetTemplate().bomb_fx
end

function var_0_7.GetOffsetPos(arg_35_0)
	return (BuildVector3(arg_35_0._unitData:GetTemplate().position_offset))
end

function var_0_7.GetReferenceVector(arg_36_0, arg_36_1)
	if arg_36_1 == nil then
		return arg_36_0._referenceVector
	else
		arg_36_0._referenceVectorTemp:Set(arg_36_0._characterPos.x, arg_36_0._characterPos.y, arg_36_0._characterPos.z)
		arg_36_0._referenceVectorTemp:Sub(arg_36_1)
		var_0_0.Battle.BattleVariable.CameraPosToUICameraByRef(arg_36_0._referenceVectorTemp)

		arg_36_0._referenceVectorTemp.z = 2

		return arg_36_0._referenceVectorTemp
	end
end

function var_0_7.GetInitScale(arg_37_0)
	return arg_37_0._unitData:GetAttrByName("modelScale")
end

function var_0_7.AddUnitEvent(arg_38_0)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.SPAWN_CACHE_BULLET, arg_38_0.onSpawnCacheBullet)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.CREATE_TEMPORARY_WEAPON, arg_38_0.onNewWeapon)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.POP_UP, arg_38_0.onPopup)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.VOICE, arg_38_0.onVoice)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.PLAY_FX, arg_38_0.onPlayFX)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.REMOVE_WEAPON, arg_38_0.onRemoveWeapon)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.ADD_BLINK, arg_38_0.onBlink)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.SUBMARINE_VISIBLE, arg_38_0.onUpdateDiveInvisible)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.SUBMARINE_DETECTED, arg_38_0.onDetected)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.SUBMARINE_FORCE_DETECTED, arg_38_0.onForceDetected)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.BLIND_VISIBLE, arg_38_0.onUpdateBlindInvisible)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.BLIND_EXPOSE, arg_38_0.onBlindExposed)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.INIT_ANIT_SUB_VIGILANCE, arg_38_0.onInitVigilantState)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.INIT_CLOAK, arg_38_0.onInitCloak)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.UPDATE_CLOAK_CONFIG, arg_38_0.onUpdateCloakConfig)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.UPDATE_CLOAK_LOCK, arg_38_0.onUpdateCloakLock)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.INIT_AIMBIAS, arg_38_0.onInitAimBias)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.UPDATE_AIMBIAS_LOCK, arg_38_0.onUpdateAimBiasLock)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.HOST_AIMBIAS, arg_38_0.onHostAimBias)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.REMOVE_AIMBIAS, arg_38_0.onRemoveAimBias)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.HIDE_WAVE_FX, arg_38_0.RemoveWaveFX)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.ADD_BUFF_CLOCK, arg_38_0.onAddBuffClock)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.SWITCH_SPINE, arg_38_0.onSwitchSpine)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.SWITCH_SHADER, arg_38_0.onSwitchShader)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_1.UPDATE_SCORE, arg_38_0.onUpdateScore)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_2.BUFF_EFFECT_CHNAGE_SIZE, arg_38_0.onChangeSize)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_2.BUFF_EFFECT_NEW_WEAPON, arg_38_0.onNewWeapon)
	arg_38_0._unitData:RegisterEventListener(arg_38_0, var_0_2.BUFF_EFFECT_RECOIL_SHIELD, arg_38_0.onRecoilShield)

	local var_38_0 = arg_38_0._unitData:GetAutoWeapons()

	for iter_38_0, iter_38_1 in ipairs(var_38_0) do
		arg_38_0:RegisterWeaponListener(iter_38_1)
	end

	arg_38_0._effectOb:SetUnitDataEvent(arg_38_0._unitData)
end

function var_0_7.RemoveUnitEvent(arg_39_0)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.UPDATE_HP)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.CREATE_TEMPORARY_WEAPON)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.CHANGE_ACTION)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.SPAWN_CACHE_BULLET)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.POP_UP)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.VOICE)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.PLAY_FX)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.REMOVE_WEAPON)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.ADD_BLINK)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.SUBMARINE_VISIBLE)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.SUBMARINE_DETECTED)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.SUBMARINE_FORCE_DETECTED)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.BLIND_VISIBLE)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.BLIND_EXPOSE)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.UPDATE_SCORE)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.CHANGE_ANTI_SUB_VIGILANCE)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.INIT_ANIT_SUB_VIGILANCE)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.ANTI_SUB_VIGILANCE_SONAR_CHECK)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.UPDATE_CLOAK_CONFIG)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.UPDATE_CLOAK_LOCK)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.INIT_CLOAK)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.HOST_AIMBIAS)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.UPDATE_AIMBIAS_LOCK)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.INIT_AIMBIAS)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.REMOVE_AIMBIAS)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.ADD_BUFF_CLOCK)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.SWITCH_SPINE)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_1.SWITCH_SHADER)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_2.BUFF_EFFECT_CHNAGE_SIZE)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_2.BUFF_EFFECT_NEW_WEAPON)
	arg_39_0._unitData:UnregisterEventListener(arg_39_0, var_0_2.BUFF_EFFECT_RECOIL_SHIELD)

	for iter_39_0, iter_39_1 in pairs(arg_39_0._weaponRegisterList) do
		arg_39_0:UnregisterWeaponListener(iter_39_0)
	end
end

function var_0_7.Update(arg_40_0)
	local var_40_0 = pg.TimeMgr.GetInstance():GetCombatTime()

	arg_40_0._bonePosSet = nil

	arg_40_0:UpdateUIComponentPosition()
	arg_40_0:UpdateHPPop()
	arg_40_0:UpdateAniEffect(var_40_0)
	arg_40_0:UpdateTagEffect(var_40_0)

	if arg_40_0._referenceUpdateFlag then
		arg_40_0:UpdateHPBarPosition()
		arg_40_0:UpdateHPPopContainerPosition()
	end

	arg_40_0:UpdateChatPosition()
	arg_40_0:UpdateHpBar()
	arg_40_0:updateSomkeFX()
	arg_40_0:UpdateAimBiasBar()
	arg_40_0:UpdateShieldBar()
	arg_40_0:UpdateBuffClock()
	arg_40_0:UpdateOrbit()
end

function var_0_7.RegisterWeaponListener(arg_41_0, arg_41_1)
	if arg_41_0._weaponRegisterList[arg_41_1] then
		return
	end

	arg_41_1:RegisterEventListener(arg_41_0, var_0_1.CREATE_BULLET, arg_41_0.onCreateBullet)
	arg_41_1:RegisterEventListener(arg_41_0, var_0_1.FIRE, arg_41_0.onCannonFire)

	arg_41_0._weaponRegisterList[arg_41_1] = true
end

function var_0_7.UnregisterWeaponListener(arg_42_0, arg_42_1)
	arg_42_0._weaponRegisterList[arg_42_1] = nil

	arg_42_1:UnregisterEventListener(arg_42_0, var_0_1.CREATE_BULLET)
	arg_42_1:UnregisterEventListener(arg_42_0, var_0_1.FIRE)
end

function var_0_7.onCreateBullet(arg_43_0, arg_43_1)
	local var_43_0 = arg_43_1.Data.bullet
	local var_43_1 = arg_43_1.Data.spawnBound
	local var_43_2 = arg_43_1.Data.fireFxID
	local var_43_3 = arg_43_1.Data.position

	arg_43_0:SpawnBullet(var_43_0, var_43_1, var_43_2, var_43_3)
end

function var_0_7.onCannonFire(arg_44_0, arg_44_1)
	local var_44_0 = arg_44_1.Dispatcher
	local var_44_1 = arg_44_1.Data.target
	local var_44_2 = arg_44_1.Data.actionIndex or "attack"
	local var_44_3 = arg_44_0._unitData:NeedWeaponCache()
	local var_44_4

	if not var_44_3 then
		if arg_44_0._cacheWeapon == nil then
			var_44_4 = false
		else
			var_44_4 = true
		end
	else
		arg_44_0._cacheWeapon = {}
		var_44_4 = true

		arg_44_0._unitData:StateChange(var_0_0.Battle.UnitState.STATE_ATTACK, var_44_2)
	end

	if var_44_4 == true then
		local var_44_5 = {
			weapon = var_44_0,
			target = var_44_1,
			weapon = var_44_0,
			target = var_44_1
		}

		arg_44_0._cacheWeapon[#arg_44_0._cacheWeapon + 1] = var_44_5
	else
		var_44_0:DoAttack(var_44_1)
	end
end

function var_0_7.onSpawnCacheBullet(arg_45_0)
	if arg_45_0._cacheWeapon then
		for iter_45_0, iter_45_1 in ipairs(arg_45_0._cacheWeapon) do
			iter_45_1.weapon:DoAttack(iter_45_1.target)

			if not arg_45_0._unitData:IsAlive() then
				break
			end
		end

		arg_45_0._cacheWeapon = nil
	end
end

function var_0_7.onNewWeapon(arg_46_0, arg_46_1)
	local var_46_0 = arg_46_1.Data.weapon

	arg_46_0:RegisterWeaponListener(var_46_0)
end

function var_0_7.onPopup(arg_47_0, arg_47_1)
	local var_47_0 = arg_47_1.Data
	local var_47_1 = var_47_0.content
	local var_47_2 = var_47_0.duration
	local var_47_3 = var_47_0.key

	arg_47_0:SetPopup(var_47_1, var_47_2, var_47_3)
end

function var_0_7.onVoice(arg_48_0, arg_48_1)
	local var_48_0 = arg_48_1.Data
	local var_48_1 = var_48_0.content
	local var_48_2 = var_48_0.key

	arg_48_0:Voice(var_48_1, var_48_2)
end

function var_0_7.onPlayFX(arg_49_0, arg_49_1)
	local var_49_0 = arg_49_1.Data.fxName

	if arg_49_1.Data.notAttach then
		arg_49_0:PlayFX(var_49_0)
	else
		arg_49_0:AddFX(var_49_0)
	end
end

function var_0_7.onRemoveWeapon(arg_50_0, arg_50_1)
	local var_50_0 = arg_50_1.Data.weapon

	if arg_50_0._cacheWeapon then
		for iter_50_0, iter_50_1 in ipairs(arg_50_0._cacheWeapon) do
			if iter_50_1.weapon == var_50_0 then
				table.remove(arg_50_0._cacheWeapon, iter_50_0)

				break
			end
		end
	end

	arg_50_0:UnregisterWeaponListener(var_50_0)
end

function var_0_7.onBlink(arg_51_0, arg_51_1)
	local var_51_0 = arg_51_1.Data.blink
	local var_51_1 = var_51_0.red
	local var_51_2 = var_51_0.green
	local var_51_3 = var_51_0.blue
	local var_51_4 = var_51_0.alpha
	local var_51_5 = var_51_0.peroid
	local var_51_6 = var_51_0.duration

	arg_51_0:AddBlink(var_51_1, var_51_2, var_51_3, var_51_5, var_51_6, true, var_51_4)
end

function var_0_7.onUpdateDiveInvisible(arg_52_0, arg_52_1)
	arg_52_0:UpdateDiveInvisible()
end

function var_0_7.UpdateDiveInvisible(arg_53_0, arg_53_1)
	if not arg_53_0._go then
		return
	end

	local var_53_0 = not arg_53_0._unitData:GetForceExpose() and arg_53_0._unitData:GetDiveInvisible()
	local var_53_1 = arg_53_0._unitData:GetIFF() == var_0_4.FOE_CODE

	if var_53_0 then
		local var_53_2 = arg_53_0:GetFactory():GetDivingFilterColor()

		arg_53_0:updateInvisible(var_53_0, var_53_1 and "GRID_TRANSPARENT" or "SEMI_TRANSPARENT", var_53_2)

		if not arg_53_1 and var_53_1 then
			arg_53_0:spineSemiTransparentFade(0, 0.7, 0)
		end
	else
		arg_53_0:updateInvisible(var_53_0)

		if not var_53_1 then
			arg_53_0:AddShaderColor()
		end
	end

	if var_53_1 then
		arg_53_0:updateComponentVisible()
	end
end

function var_0_7.onUpdateBlindInvisible(arg_54_0, arg_54_1)
	arg_54_0:UpdateBlindInvisible()
end

function var_0_7.UpdateBlindInvisible(arg_55_0)
	local var_55_0 = arg_55_0._unitData:GetExposed()

	arg_55_0:GetTf():GetComponent(typeof(Renderer)).enabled = var_55_0

	arg_55_0:updateComponentVisible()
end

function var_0_7.updateInvisible(arg_56_0, arg_56_1, arg_56_2, arg_56_3)
	if arg_56_1 then
		arg_56_0:SwitchShader(arg_56_2, arg_56_3)
		arg_56_0._animator:ChangeRenderQueue(2999)
	else
		arg_56_0:SwitchShader("COLORED_ALPHA")
		arg_56_0._animator:ChangeRenderQueue(3000)
	end

	if arg_56_0._waveFX then
		SetActive(arg_56_0._waveFX.transform, not arg_56_1)
	end
end

function var_0_7.onDetected(arg_57_0, arg_57_1)
	if not arg_57_0._go then
		return
	end

	if arg_57_0._unitData:GetDiveDetected() and arg_57_0._unitData:GetIFF() == var_0_4.FOE_CODE then
		arg_57_0._shockFX = arg_57_0:AddFX("shock", true, true)
	else
		arg_57_0:RemoveCacheFX("shock")
	end

	if arg_57_0._unitData:GetIFF() == var_0_4.FOE_CODE then
		arg_57_0:UpdateCharacterDetected()
	end

	arg_57_0:updateComponentVisible()
end

function var_0_7.UpdateCharacterDetected(arg_58_0)
	if arg_58_0._unitData:GetIFF() == var_0_4.FRIENDLY_CODE or arg_58_0._unitData:GetDiveDetected() then
		arg_58_0:spineSemiTransparentFade(0, 0.7, var_0_4.SUB_FADE_IN_DURATION)
	else
		arg_58_0:spineSemiTransparentFade(0.7, 0, var_0_4.SUB_FADE_OUT_DURATION)
	end
end

function var_0_7.onForceDetected(arg_59_0, arg_59_1)
	arg_59_0:UpdateCharacterForceDetected()
end

function var_0_7.UpdateCharacterForceDetected(arg_60_0)
	if arg_60_0._unitData:GetIFF() == var_0_4.FOE_CODE and arg_60_0._unitData:GetForceExpose() then
		arg_60_0:spineSemiTransparentFade(0, 0.7, var_0_4.SUB_FADE_IN_DURATION)
		arg_60_0:updateComponentVisible()
	end
end

function var_0_7.onBlindExposed(arg_61_0, arg_61_1)
	local var_61_0 = arg_61_0._unitData:GetExposed()

	arg_61_0:GetTf():GetComponent(typeof(Renderer)).enabled = var_61_0

	arg_61_0:updateComponentVisible()
end

function var_0_7.updateComponentVisible(arg_62_0)
	local var_62_0

	if arg_62_0._unitData:GetIFF() ~= var_0_4.FOE_CODE then
		var_62_0 = arg_62_0._unitData:GetAttrByName(var_0_0.Battle.BattleBuffSetBattleUnitType.ATTR_KEY) > var_0_4.FUSION_ELEMENT_UNIT_TYPE
	else
		local var_62_1 = arg_62_0._unitData:GetExposed()
		local var_62_2 = arg_62_0._unitData:GetDiveDetected()
		local var_62_3 = arg_62_0._unitData:GetDiveInvisible()

		var_62_0 = arg_62_0._unitData:GetForceExpose() or var_62_1 and (not var_62_3 or not not var_62_2)
	end

	SetActive(arg_62_0._arrowBarTf, var_62_0)
	SetActive(arg_62_0._HPBarTf, var_62_0)
	SetActive(arg_62_0._FXAttachPoint, var_62_0)
	SetActive(arg_62_0._hpPopContainerTF, var_62_0)

	if arg_62_0._hpCloakBar then
		arg_62_0._hpCloakBar:SetActive(var_62_0)
	end

	if arg_62_0._cloakBar then
		arg_62_0._cloakBar:SetActive(var_62_0)
	end

	if arg_62_0._aimBiarBar then
		arg_62_0._aimBiarBar:SetActive(var_62_0)
	end

	if arg_62_0._shieldBar then
		arg_62_0._shieldBar:SetActive(var_62_0)
	end
end

function var_0_7.updateComponentDiveInvisible(arg_63_0)
	local var_63_0 = arg_63_0._unitData:GetDiveDetected() and arg_63_0._unitData:GetIFF() == var_0_4.FOE_CODE
	local var_63_1 = arg_63_0._unitData:GetDiveInvisible()
	local var_63_2
	local var_63_3 = (var_63_0 or not var_63_1) and true or false

	SetActive(arg_63_0._arrowBarTf, var_63_3)
	SetActive(arg_63_0._HPBarTf, var_63_3)
	SetActive(arg_63_0._FXAttachPoint, var_63_3)
end

function var_0_7.updateComponentBlindInvisible(arg_64_0)
	local var_64_0 = arg_64_0._unitData:GetExposed()

	arg_64_0:GetTf():GetComponent(typeof(Renderer)).enabled = var_64_0

	SetActive(arg_64_0._arrowBarTf, var_64_0)
	SetActive(arg_64_0._HPBarTf, var_64_0)
	SetActive(arg_64_0._FXAttachPoint, var_64_0)
end

function var_0_7.spineSemiTransparentFade(arg_65_0, arg_65_1, arg_65_2, arg_65_3)
	LeanTween.cancel(arg_65_0._go)
	onDelayTick(function()
		if not arg_65_0._go then
			return
		end

		arg_65_3 = arg_65_3 or 0

		local var_66_0 = arg_65_0._go:GetComponent(typeof(Renderer))

		if not var_66_0 then
			return
		end

		local function var_66_1(arg_67_0)
			local var_67_0 = var_66_0.sharedMaterials

			for iter_67_0 = 0, var_67_0.Length - 1 do
				local var_67_1 = var_67_0[iter_67_0]

				if var_67_1 and var_67_1:HasProperty("_Invisible") then
					var_67_1:SetFloat("_Invisible", arg_67_0)
				end
			end
		end

		if arg_65_3 == 0 then
			var_66_1(arg_65_2)
		else
			LeanTween.value(arg_65_0._go, arg_65_1, arg_65_2, arg_65_3):setOnUpdate(System.Action_float(var_66_1))
		end
	end, 0.06)
end

function var_0_7.onInitVigilantState(arg_68_0, arg_68_1)
	arg_68_0._factory:MakeVigilantBar(arg_68_0)

	range = arg_68_1.Data.sonarRange * 0.5

	local var_68_0 = arg_68_0:AddFX("AntiSubArea", true).transform

	var_68_0.localScale = Vector3(range, 0, range)

	local function var_68_1()
		local var_69_0 = var_68_0:Find("Quad"):GetComponent(typeof(Animator))

		var_69_0.enabled = true

		var_69_0:Play("antiSubZoom", -1, 0)
	end

	arg_68_0._unitData:RegisterEventListener(arg_68_0, var_0_1.CHANGE_ANTI_SUB_VIGILANCE, arg_68_0.onVigilantStateChange)
	arg_68_0._unitData:RegisterEventListener(arg_68_0, var_0_1.ANTI_SUB_VIGILANCE_SONAR_CHECK, var_68_1)
end

function var_0_7.onVigilantStateChange(arg_70_0, arg_70_1)
	arg_70_0:updateVigilantMark()
end

function var_0_7.updateVigilantMark(arg_71_0)
	if arg_71_0._vigilantBar then
		arg_71_0._vigilantBar:UpdateVigilantMark()
	end
end

function var_0_7.OnActionChange(arg_72_0, arg_72_1)
	local var_72_0 = arg_72_1.Data.actionType

	arg_72_0:PlayAction(var_72_0)
end

function var_0_7.PlayAction(arg_73_0, arg_73_1)
	local var_73_0 = arg_73_1
	local var_73_1 = false

	if arg_73_0._skeletonRenderer then
		var_73_0, var_73_1 = SpineAnimUtil.GetCharAnimDirect(arg_73_0._skeletonRenderer, math.sign(arg_73_0._modelScale.x), var_73_0)
	end

	if var_73_1 then
		local var_73_2 = Vector3(math.abs(arg_73_0._modelScale.x), arg_73_0._modelScale.y, arg_73_0._modelScale.z)

		arg_73_0:setLocalScale(var_73_2, true)
	end

	arg_73_0._animator:SetAction(var_73_0, 0, var_0_3.ActionLoop[arg_73_1])

	arg_73_0._actionIndex = arg_73_1

	if arg_73_1 == var_0_3.ActionName.VICTORY or arg_73_1 == var_0_3.ActionName.VICTORY_SWIM then
		arg_73_0._effectOb:ClearEffect()
	end

	if #arg_73_0._orbitActionUpdateList > 0 then
		for iter_73_0, iter_73_1 in ipairs(arg_73_0._orbitActionUpdateList) do
			local var_73_3 = iter_73_1.orbit
			local var_73_4 = iter_73_1.change
			local var_73_5 = var_73_4.condition.param
			local var_73_6 = false

			for iter_73_2, iter_73_3 in ipairs(var_73_5) do
				if string.find(arg_73_1, iter_73_3) then
					var_73_6 = true

					break
				end
			end

			if var_73_6 then
				arg_73_0:changeOrbitAction(var_73_3, var_73_4)

				break
			end
		end
	end
end

function var_0_7.SetAnimaSpeed(arg_74_0, arg_74_1)
	arg_74_0._skeletonRenderer = arg_74_0._skeletonRenderer or arg_74_0:GetTf():GetComponent("SkeletonRenderer")
	arg_74_0._skeletonAnimation = arg_74_0._skeletonAnimation or arg_74_0:GetTf():GetComponent("SkeletonAnimation")
	arg_74_1 = arg_74_1 or 1
	arg_74_0._skeletonAnimation.timeScale = arg_74_1
end

function var_0_7.UpdatePosition(arg_75_0)
	if not arg_75_0._go then
		return
	end

	local var_75_0 = arg_75_0._unitData:GetPosition()

	if arg_75_0._unitData:GetSpeed() == Vector3.zero and arg_75_0._characterPos == var_75_0 then
		return
	end

	arg_75_0._characterPos = var_75_0
	arg_75_0._tf.localPosition = arg_75_0:getCharacterPos()
end

function var_0_7.getCharacterPos(arg_76_0)
	return arg_76_0._characterPos
end

function var_0_7.UpdateMatrix(arg_77_0)
	arg_77_0._bonePosTable = nil
	arg_77_0._posMatrix = nil
end

function var_0_7.UpdateUIComponentPosition(arg_78_0)
	local var_78_0 = arg_78_0._unitData:GetPosition()

	arg_78_0._referenceVector:Set(var_78_0.x, var_78_0.y, var_78_0.z)
	var_0_0.Battle.BattleVariable.CameraPosToUICameraByRef(arg_78_0._referenceVector)

	arg_78_0._referenceVector.z = 10
	arg_78_0._referenceUpdateFlag = not arg_78_0._referenceVector:Equals(arg_78_0._referenceVectorCache)

	if arg_78_0._referenceUpdateFlag then
		arg_78_0._referenceVectorCache:Copy(arg_78_0._referenceVector)
	end
end

function var_0_7.UpdateHPPopContainerPosition(arg_79_0)
	arg_79_0._hpPopContainerTF.position = arg_79_0._referenceVector
end

function var_0_7.UpdateHPBarPosition(arg_80_0)
	if not arg_80_0._hideHP then
		arg_80_0._hpBarPos:Copy(arg_80_0._referenceVector):Add(arg_80_0._hpBarOffset)

		arg_80_0._HPBarTf.position = arg_80_0._hpBarPos
	end
end

function var_0_7.SetBarHidden(arg_81_0, arg_81_1, arg_81_2)
	arg_81_0._alwaysHideArrow = arg_81_1
	arg_81_0._hideHP = arg_81_2

	if arg_81_0._arrowBar then
		if arg_81_0._alwaysHideArrow then
			arg_81_0._arrowBarTf.anchoredPosition = var_0_8
		else
			arg_81_0._arrowBarTf.position = arg_81_0._arrowVector
		end
	end
end

function var_0_7.UpdateCastClockPosition(arg_82_0)
	arg_82_0._castClock:UpdateCastClockPosition(arg_82_0._referenceVector)
end

function var_0_7.UpdateBarrierClockPosition(arg_83_0)
	arg_83_0._barrierClock:UpdateBarrierClockPosition(arg_83_0._referenceVector)
end

function var_0_7.SetArrowPoint(arg_84_0)
	arg_84_0._arrowVector:Set()

	arg_84_0._cameraUtil = var_0_0.Battle.BattleCameraUtil.GetInstance()
	arg_84_0._arrowCenterPos = arg_84_0._cameraUtil:GetArrowCenterPos()
end

local var_0_10 = Vector3(-1, 1, 1)
local var_0_11 = Vector3(1, 1, 1)

function var_0_7.UpdateArrowBarPosition(arg_85_0)
	local var_85_0 = arg_85_0._cameraUtil:GetCharacterArrowBarPosition(arg_85_0._referenceVector, arg_85_0._arrowVector)

	if not var_85_0 then
		if not arg_85_0._inViewArea then
			arg_85_0._inViewArea = true
			arg_85_0._arrowBarTf.anchoredPosition = var_0_8
		end
	else
		local var_85_1 = arg_85_0._unitData:GetBornPosition()

		if var_85_1 and var_85_1 ~= arg_85_0._unitData:GetPosition() then
			var_85_0 = arg_85_0._cameraUtil:GetCharacterArrowBarPosition(arg_85_0._referenceVectorBorn, arg_85_0._arrowVector)
		end

		arg_85_0._arrowVector = var_85_0
		arg_85_0._inViewArea = false

		if not arg_85_0._alwaysHideArrow then
			arg_85_0._arrowBarTf.position = arg_85_0._arrowVector

			if arg_85_0._arrowVector.x > 0 then
				arg_85_0._arrowBarTf.localScale = var_0_10
			else
				arg_85_0._arrowBarTf.localScale = var_0_11
			end
		end
	end
end

function var_0_7.UpdateArrowBarRotation(arg_86_0)
	if arg_86_0._inViewArea then
		return
	end

	local var_86_0 = arg_86_0._arrowVector.x
	local var_86_1 = arg_86_0._arrowVector.y
	local var_86_2 = math.rad2Deg * math.atan2(var_86_1 - arg_86_0._arrowCenterPos.y, var_86_0 - arg_86_0._arrowCenterPos.x)

	arg_86_0._arrowAngleVector.z = var_86_2
	arg_86_0._arrowBarTf.eulerAngles = arg_86_0._arrowAngleVector
end

function var_0_7.UpdateChatPosition(arg_87_0)
	if not arg_87_0._popGO then
		return
	end

	if arg_87_0._inViewArea then
		arg_87_0._popTF.position = arg_87_0:GetReferenceVector()
	else
		arg_87_0._popTF.position = arg_87_0._arrowVector + var_0_9
	end
end

function var_0_7.Dispose(arg_88_0)
	if arg_88_0._popGO then
		LeanTween.cancel(arg_88_0._popGO)
	end

	if arg_88_0._popNumBundle then
		arg_88_0._hpPopContainerTF = nil

		arg_88_0._popNumBundle:Clear()

		arg_88_0._popNumBundle = nil
	end

	arg_88_0._popNumPool = nil

	arg_88_0:cancelBlinkTween()
	Object.Destroy(arg_88_0._popGO)

	if arg_88_0._voicePlaybackInfo then
		arg_88_0._voicePlaybackInfo:PlaybackStop()
	end

	if arg_88_0._cloakBar then
		arg_88_0._cloakBar:Dispose()

		arg_88_0._cloakBar = nil
		arg_88_0._cloakBarTf = nil
	end

	if arg_88_0._aimBiarBar then
		arg_88_0._aimBiarBar:Dispose()

		arg_88_0._aimBiarBar = nil
	end

	if arg_88_0._shieldBar then
		arg_88_0._shieldBar:Dispose()

		arg_88_0._shieldBar = nil
	end

	if arg_88_0._buffClock then
		arg_88_0._buffClock:Dispose()

		arg_88_0._buffClock = nil
	end

	arg_88_0._voicePlaybackInfo = nil
	arg_88_0._popGO = nil
	arg_88_0._popTF = nil
	arg_88_0._cacheWeapon = nil

	for iter_88_0, iter_88_1 in pairs(arg_88_0._allFX) do
		var_0_5.GetInstance():DestroyOb(iter_88_0)
	end

	for iter_88_2, iter_88_3 in pairs(arg_88_0._orbitList) do
		var_0_5.GetInstance():DestroyOb(iter_88_2)
	end

	arg_88_0._orbitList = nil
	arg_88_0._orbitActionCacheList = nil
	arg_88_0._orbitSpeedUpdateList = nil
	arg_88_0._orbitActionUpdateList = nil

	pg.TimeMgr.GetInstance():RemoveBattleTimer(arg_88_0._voiceTimer)

	arg_88_0._voiceTimer = nil

	arg_88_0._effectOb:RemoveUnitEvent(arg_88_0._unitData)
	arg_88_0._effectOb:Dispose()

	arg_88_0._HPProgressBar = nil
	arg_88_0._HPProgress = nil

	arg_88_0._factory:GetHPBarPool():DestroyObj(arg_88_0._HPBar)

	arg_88_0._HPBar = nil
	arg_88_0._HPBarTf = nil
	arg_88_0._arrowBar = nil
	arg_88_0._arrowBarTf = nil

	if arg_88_0._animator then
		arg_88_0._animator:ClearOverrideMaterial()

		arg_88_0._animator = nil
	end

	arg_88_0._skeletonRenderer = nil
	arg_88_0._skeletonAnimation = nil
	arg_88_0._posMatrix = nil
	arg_88_0._shockFX = nil
	arg_88_0._waveFX = nil

	arg_88_0:RemoveUnitEvent()
	var_0_0.EventListener.DetachEventListener(arg_88_0)

	arg_88_0._bulletFactoryList = nil

	for iter_88_4, iter_88_5 in pairs(arg_88_0._tagFXList) do
		iter_88_5:Dispose()
	end

	arg_88_0._tagFXList = nil
	arg_88_0._weaponRegisterList = nil

	var_0_7.super.Dispose(arg_88_0)
end

function var_0_7.AddModel(arg_89_0, arg_89_1)
	arg_89_0:SetGO(arg_89_1)

	arg_89_0._hpBarOffset = Vector3(0, arg_89_0._unitData:GetBoxSize().y, 0)
	arg_89_0._animator = arg_89_0:GetTf():GetComponent(typeof(SpineAnim))
	arg_89_0._skeletonRenderer = arg_89_0:GetTf():GetComponent("SkeletonRenderer")
	arg_89_0._skeletonAnimation = arg_89_0:GetTf():GetComponent("SkeletonAnimation")

	if arg_89_0._animator then
		arg_89_0._animator:Start()
	end

	arg_89_0:SetBoneList()
	arg_89_0:UpdateMatrix()
	arg_89_0._unitData:ActiveCldBox()

	local var_89_0 = arg_89_0:GetInitScale()

	arg_89_0:setLocalScale(Vector3(var_89_0 * arg_89_0._unitData:GetDirection(), var_89_0, var_89_0))

	local var_89_1 = arg_89_0._unitData:GetOxyState()

	if var_89_1 and var_89_1:GetCurrentDiveState() == var_0_0.Battle.BattleConst.OXY_STATE.DIVE then
		arg_89_0:PlayAction(var_0_0.Battle.BattleConst.ActionName.DIVE)
	else
		arg_89_0:PlayAction(var_0_0.Battle.BattleConst.ActionName.MOVE)
	end

	arg_89_0._animator:SetActionCallBack(function(arg_90_0)
		if arg_90_0 == "finish" then
			arg_89_0:OnAnimatorEnd()
		elseif arg_90_0 == "action" then
			arg_89_0:OnAnimatorTrigger()
		else
			arg_89_0:changeOrbitListVisible(arg_90_0)
		end
	end)
	arg_89_0._unitData:RegisterEventListener(arg_89_0, var_0_1.CHANGE_ACTION, arg_89_0.OnActionChange)
end

function var_0_7.changeOrbitListVisible(arg_91_0, arg_91_1)
	local var_91_0

	if arg_91_1 == "skin_on" then
		var_91_0 = true
	elseif arg_91_1 == "skin_off" then
		var_91_0 = false
	else
		return
	end

	if arg_91_0._orbitList then
		for iter_91_0, iter_91_1 in pairs(arg_91_0._orbitList) do
			SetActive(iter_91_0, var_91_0)
		end
	end
end

function var_0_7.SwitchModel(arg_92_0, arg_92_1, arg_92_2)
	local var_92_0 = arg_92_0._go

	arg_92_0:SetGO(arg_92_1)

	arg_92_0._animator = arg_92_0:GetTf():GetComponent(typeof(SpineAnim))
	arg_92_0._skeletonRenderer = arg_92_0:GetTf():GetComponent("SkeletonRenderer")
	arg_92_0._skeletonAnimation = arg_92_0:GetTf():GetComponent("SkeletonAnimation")

	if arg_92_0._animator then
		arg_92_0._animator:Start()
	end

	arg_92_0:SetBoneList()

	arg_92_0._tf.position = arg_92_0._unitData:GetPosition()

	arg_92_0:UpdateMatrix()

	arg_92_0._hpBarOffset.y = arg_92_0._hpBarOffset.y + arg_92_0._coverSpineHPBarOffset

	arg_92_0:UpdateHPBarPosition()

	local var_92_1 = arg_92_0:GetInitScale()

	arg_92_0:setLocalScale(Vector3(var_92_1 * arg_92_0._unitData:GetDirection(), var_92_1, var_92_1))
	arg_92_0._animator:SetActionCallBack(function(arg_93_0)
		if arg_93_0 == "finish" then
			arg_92_0:OnAnimatorEnd()
		elseif arg_93_0 == "action" then
			arg_92_0:OnAnimatorTrigger()
		else
			arg_92_0:changeAttachLListVisible(arg_93_0)
		end
	end)
	arg_92_0:SwitchShader(arg_92_0._shaderType, arg_92_0._color)

	local var_92_2 = arg_92_0._blinkDict
	local var_92_3 = {}

	arg_92_0._blinkDict = {}
	arg_92_0._blinkList = {}

	for iter_92_0, iter_92_1 in pairs(var_92_2) do
		var_92_3[iter_92_0] = arg_92_0:pushBlinkData(iter_92_1)

		arg_92_0:setBlink(Color.New(iter_92_1.r, iter_92_1.g, iter_92_1.b, iter_92_1.a), iter_92_1.peroid, iter_92_1.duration, false)
	end

	arg_92_0:PlayAction(arg_92_0._actionIndex)

	if not arg_92_2 then
		for iter_92_2, iter_92_3 in pairs(arg_92_0._orbitList) do
			SpineAnim.AddFollower(iter_92_3.boundBone, arg_92_0._tf, iter_92_2.transform):GetComponent("Spine.Unity.BoneFollower").followBoneRotation = false
		end
	end

	arg_92_0._effectOb:SwitchOwner(arg_92_0, var_92_3)
	arg_92_0._FXAttachPoint.transform:SetParent(arg_92_0:GetTf(), false)
	var_0_5.GetInstance():DestroyOb(var_92_0)
end

function var_0_7.AddOrbit(arg_94_0, arg_94_1, arg_94_2, arg_94_3)
	local var_94_0 = arg_94_2.orbit_combat_bound[1]

	if arg_94_3 then
		var_94_0 = arg_94_3 .. "_" .. var_94_0
	end

	local var_94_1 = arg_94_2.orbit_combat_bound[2]
	local var_94_2 = arg_94_2.orbit_hidden_action

	arg_94_1.transform.localPosition = Vector3(var_94_1[1], var_94_1[2], var_94_1[3])

	local var_94_3 = SpineAnim.AddFollower(var_94_0, arg_94_0._tf, arg_94_1.transform):GetComponent("Spine.Unity.BoneFollower")

	if arg_94_2.orbit_rotate then
		var_94_3.followBoneRotation = true

		local var_94_4 = arg_94_1.transform.localEulerAngles

		arg_94_1.transform.localEulerAngles = Vector3(var_94_4.x, var_94_4.y, var_94_4.z - 90)
	else
		var_94_3.followBoneRotation = false
	end

	arg_94_0._orbitList[arg_94_1] = {
		hiddenAction = var_94_2,
		boundBone = var_94_0,
		offset = arg_94_0._orbitSpineOrderOffset
	}

	local var_94_5 = arg_94_2.orbit_combat_anima_change.default

	if var_94_5 then
		arg_94_0:changeOrbitAction(arg_94_1, var_94_5)

		for iter_94_0, iter_94_1 in ipairs(arg_94_2.orbit_combat_anima_change.change) do
			if iter_94_1.condition.type == 1 then
				table.insert(arg_94_0._orbitSpeedUpdateList, {
					orbit = arg_94_1,
					change = Clone(iter_94_1)
				})
			elseif iter_94_1.condition.type == 2 then
				table.insert(arg_94_0._orbitActionUpdateList, {
					orbit = arg_94_1,
					change = Clone(iter_94_1)
				})
			end
		end
	end

	arg_94_0._orbitSpineOrderOffset = arg_94_0._orbitSpineOrderOffset + var_0_7.getMaxZSort(arg_94_1)

	arg_94_0:sortOrbitZOrder()
end

function var_0_7.sortOrbitZOrder(arg_95_0)
	for iter_95_0, iter_95_1 in pairs(arg_95_0._orbitList) do
		local var_95_0 = var_0_7.getMaxZSort(iter_95_0)

		eachChild(iter_95_0, function(arg_96_0)
			if arg_96_0 and arg_96_0:GetComponent("MeshRenderer") then
				local var_96_0 = arg_96_0:GetComponent("MeshRenderer").sortingOrder

				if var_96_0 > 0 then
					arg_96_0:GetComponent("MeshRenderer").sortingOrder = arg_95_0._orbitSpineOrderOffset - iter_95_1.offset - var_95_0 + var_96_0
				end
			end
		end)
	end
end

function var_0_7.getMaxZSort(arg_97_0)
	local var_97_0 = 0

	eachChild(arg_97_0, function(arg_98_0)
		if arg_98_0 and arg_98_0:GetComponent("MeshRenderer") then
			local var_98_0 = arg_98_0:GetComponent("MeshRenderer").sortingOrder

			var_97_0 = math.max(var_97_0, var_98_0)
		end
	end)

	return var_97_0
end

function var_0_7.changeOrbitAction(arg_99_0, arg_99_1, arg_99_2)
	for iter_99_0, iter_99_1 in ipairs(arg_99_2) do
		local var_99_0 = arg_99_1.transform:Find(iter_99_1.node)

		if var_99_0 then
			SetActive(var_99_0, iter_99_1.active)

			if iter_99_1.active and arg_99_0._orbitActionCacheList[var_99_0] ~= iter_99_1.activate then
				local var_99_1 = iter_99_1.activate

				var_99_0:GetComponent(typeof(Animator)):SetBool("activate", var_99_1)

				arg_99_0._orbitActionCacheList[var_99_0] = iter_99_1.activate
			end
		end
	end
end

function var_0_7.UpdateOrbit(arg_100_0)
	if #arg_100_0._orbitSpeedUpdateList <= 0 then
		return
	end

	local var_100_0 = arg_100_0._unitData:GetSpeed():Magnitude()

	for iter_100_0, iter_100_1 in pairs(arg_100_0._orbitSpeedUpdateList) do
		local var_100_1 = iter_100_1.orbit
		local var_100_2 = iter_100_1.change
		local var_100_3 = var_100_2.condition.param
		local var_100_4 = true

		for iter_100_2, iter_100_3 in ipairs(var_100_3) do
			var_100_4 = var_0_6.simpleCompare(iter_100_3, var_100_0) and var_100_4
		end

		if var_100_4 then
			arg_100_0:changeOrbitAction(var_100_1, var_100_2)
		end
	end
end

function var_0_7.AddSmokeFXs(arg_101_0, arg_101_1)
	arg_101_0._smokeList = arg_101_1

	arg_101_0:updateSomkeFX()
end

function var_0_7.AddShadow(arg_102_0, arg_102_1)
	arg_102_0._shadow = arg_102_1
end

function var_0_7.AddHPBar(arg_103_0, arg_103_1)
	arg_103_0._HPBar = arg_103_1
	arg_103_0._HPBarTf = arg_103_1.transform
	arg_103_0._HPProgressBar = arg_103_0._HPBarTf:Find("blood")
	arg_103_0._HPProgress = arg_103_0._HPProgressBar:GetComponent(typeof(Image))

	arg_103_0._unitData:RegisterEventListener(arg_103_0, var_0_1.UPDATE_HP, arg_103_0.OnUpdateHP)

	arg_103_0._HPBarTf.position = arg_103_0._referenceVector + arg_103_0._hpBarOffset
end

function var_0_7.AddUIComponentContainer(arg_104_0, arg_104_1)
	arg_104_0:UpdateUIComponentPosition()
end

function var_0_7.AddPopNumPool(arg_105_0, arg_105_1)
	arg_105_0._popNumPool = arg_105_1
	arg_105_0._hpPopIndex_put = 1
	arg_105_0._hpPopIndex_get = 1
	arg_105_0._hpPopCount = 0
	arg_105_0._hpPopCatch = {}
	arg_105_0._popNumBundle = arg_105_0._popNumPool:GetBundle(arg_105_0._unitData:GetUnitType())
	arg_105_0._hpPopContainerTF = arg_105_0._popNumBundle:GetContainer().transform
end

function var_0_7.AddArrowBar(arg_106_0, arg_106_1)
	arg_106_0._arrowBar = arg_106_1
	arg_106_0._arrowBarTf = arg_106_1.transform

	arg_106_0:SetArrowPoint()
end

function var_0_7.AddCastClock(arg_107_0, arg_107_1)
	local var_107_0 = arg_107_1.transform

	SetActive(var_107_0, false)

	arg_107_0._castClock = var_0_0.Battle.BattleCastBar.New(var_107_0)

	arg_107_0:UpdateCastClockPosition()
end

function var_0_7.AddBuffClock(arg_108_0, arg_108_1)
	local var_108_0 = arg_108_1.transform

	SetActive(var_108_0, false)

	arg_108_0._buffClock = var_0_0.Battle.BattleBuffClock.New(var_108_0)
end

function var_0_7.AddBarrierClock(arg_109_0, arg_109_1)
	local var_109_0 = arg_109_1.transform

	SetActive(var_109_0, false)

	arg_109_0._barrierClock = var_0_0.Battle.BattleBarrierBar.New(var_109_0)

	arg_109_0:UpdateBarrierClockPosition()
end

function var_0_7.AddVigilantBar(arg_110_0, arg_110_1)
	arg_110_0._vigilantBar = var_0_0.Battle.BattleVigilantBar.New(arg_110_1.transform)

	arg_110_0._vigilantBar:ConfigVigilant(arg_110_0._unitData:GetAntiSubState())
	arg_110_0._vigilantBar:UpdateVigilantProgress()
	arg_110_0:updateVigilantMark()
end

function var_0_7.UpdateVigilantBarPosition(arg_111_0)
	arg_111_0._vigilantBar:UpdateVigilantBarPosition(arg_111_0._hpBarPos)
end

function var_0_7.AddCloakBar(arg_112_0, arg_112_1)
	arg_112_0._cloakBarTf = arg_112_1.transform
	arg_112_0._cloakBar = var_0_0.Battle.BattleCloakBar.New(arg_112_0._cloakBarTf)

	arg_112_0._cloakBar:ConfigCloak(arg_112_0._unitData:GetCloak())
	arg_112_0._cloakBar:UpdateCloakProgress()
end

function var_0_7.UpdateCloakBarPosition(arg_113_0, arg_113_1)
	if arg_113_0._inViewArea then
		arg_113_0._cloakBarTf.anchoredPosition = var_0_8
	else
		arg_113_0._cloakBar:UpdateCloarBarPosition(arg_113_0._arrowVector)
	end
end

function var_0_7.onInitCloak(arg_114_0, arg_114_1)
	arg_114_0._factory:MakeCloakBar(arg_114_0)
end

function var_0_7.onUpdateCloakConfig(arg_115_0, arg_115_1)
	arg_115_0._cloakBar:UpdateCloakConfig()
end

function var_0_7.onUpdateCloakLock(arg_116_0, arg_116_1)
	arg_116_0._cloakBar:UpdateCloakLock()
end

function var_0_7.IsDoubleChar(arg_117_0)
	if arg_117_0._skeletonRenderer then
		local var_117_0 = arg_117_0._skeletonRenderer.skeleton:FindBone("char1_face")
		local var_117_1 = arg_117_0._skeletonRenderer.skeleton:FindBone("char2_face")

		if var_117_0 and var_117_1 then
			return true
		end
	end

	return false
end

function var_0_7.AddAimBiasBar(arg_118_0, arg_118_1)
	arg_118_0._aimBiarBarTF = arg_118_1
	arg_118_0._aimBiarBar = var_0_0.Battle.BattleAimbiasBar.New(arg_118_1)

	arg_118_0._aimBiarBar:ConfigAimBias(arg_118_0._unitData:GetAimBias())
	arg_118_0._aimBiarBar:UpdateAimBiasProgress()
end

function var_0_7.UpdateAimBiasBar(arg_119_0)
	if arg_119_0._aimBiarBar then
		arg_119_0._aimBiarBar:UpdateAimBiasProgress()
	end
end

function var_0_7.AddShieldBar(arg_120_0, arg_120_1)
	arg_120_0._shieldBarTF = arg_120_1
	arg_120_0._shieldBar = var_0_0.Battle.BattleRecoilShieldBar.New(arg_120_0._shieldBarTF)

	arg_120_0:configShieldBuffBar()
	arg_120_0._shieldBar:UpdateRecoilShieldProgress()
end

function var_0_7.UpdateShieldBar(arg_121_0)
	if arg_121_0._shieldBar then
		arg_121_0._shieldBar:UpdateRecoilShieldProgress()
	end
end

function var_0_7.onRecoilShield(arg_122_0, arg_122_1)
	if not arg_122_0._shieldBar then
		arg_122_0._factory:MakeShieldBar(arg_122_0)
	else
		arg_122_0:configShieldBuffBar()
	end
end

function var_0_7.configShieldBuffBar(arg_123_0)
	local var_123_0 = arg_123_0._unitData:GetBuffList()
	local var_123_1

	for iter_123_0, iter_123_1 in pairs(var_123_0) do
		local var_123_2 = iter_123_1:GetEffectList()

		for iter_123_2, iter_123_3 in ipairs(var_123_2) do
			if iter_123_3.__name == var_0_0.Battle.BattleBuffRecoilShield.__name then
				var_123_1 = iter_123_3

				break
			end
		end
	end

	arg_123_0._shieldBar:ConfigShieldBuff(var_123_1)
end

function var_0_7.UpdateBuffClock(arg_124_0)
	if arg_124_0._buffClock and arg_124_0._buffClock:IsActive() then
		arg_124_0._buffClock:UpdateCastClockPosition(arg_124_0._referenceVector)
		arg_124_0._buffClock:UpdateCastClock()
	end
end

function var_0_7.onUpdateAimBiasLock(arg_125_0, arg_125_1)
	arg_125_0._aimBiarBar:UpdateLockStateView()
end

function var_0_7.onInitAimBias(arg_126_0, arg_126_1)
	if arg_126_0._unitData:GetAimBias():GetHost() == arg_126_0._unitData then
		arg_126_0._factory:MakeAimBiasBar(arg_126_0)
	end
end

function var_0_7.onHostAimBias(arg_127_0, arg_127_1)
	arg_127_0._factory:MakeAimBiasBar(arg_127_0)
end

function var_0_7.onRemoveAimBias(arg_128_0, arg_128_1)
	arg_128_0._aimBiarBar:SetActive(false)
	arg_128_0._aimBiarBar:Dispose()

	arg_128_0._aimBiarBar = nil
	arg_128_0._aimBiarBarTF = nil
end

function var_0_7.AddAimBiasFogFX(arg_129_0)
	local var_129_0 = arg_129_0._unitData:GetTemplate().fog_fx

	if var_129_0 and var_129_0 ~= "" then
		arg_129_0._fogFx = arg_129_0:AddFX(var_129_0)
	end
end

function var_0_7.OnUpdateHP(arg_130_0, arg_130_1)
	arg_130_0:_DealHPPop(arg_130_1.Data)
end

function var_0_7._DealHPPop(arg_131_0, arg_131_1)
	if arg_131_0._hpPopIndex_put == arg_131_0._hpPopIndex_get and arg_131_0._hpPopCount == 0 then
		arg_131_0:_PlayHPPop(arg_131_1)

		arg_131_0._hpPopCount = 1
	elseif arg_131_0._unitData:IsAlive() then
		arg_131_0._hpPopCatch[arg_131_0._hpPopIndex_put] = arg_131_1
		arg_131_0._hpPopIndex_put = arg_131_0._hpPopIndex_put + 1
	else
		arg_131_0:_PlayHPPop(arg_131_1)
	end
end

function var_0_7.UpdateHPPop(arg_132_0)
	if arg_132_0._hpPopIndex_put == arg_132_0._hpPopIndex_get then
		return
	else
		arg_132_0._hpPopCount = arg_132_0._hpPopCount + 1

		if arg_132_0:_CalcHPPopCount() <= arg_132_0._hpPopCount then
			arg_132_0:_PlayHPPop(arg_132_0._hpPopCatch[arg_132_0._hpPopIndex_get])

			arg_132_0._hpPopCatch[arg_132_0._hpPopIndex_get] = nil
			arg_132_0._hpPopIndex_get = arg_132_0._hpPopIndex_get + 1
			arg_132_0._hpPopCount = 0
		end
	end
end

function var_0_7._PlayHPPop(arg_133_0, arg_133_1)
	if arg_133_0._popNumBundle:IsScorePop() then
		return
	end

	local var_133_0 = arg_133_1.dHP
	local var_133_1 = arg_133_1.isCri
	local var_133_2 = arg_133_1.isMiss
	local var_133_3 = arg_133_1.isHeal
	local var_133_4 = arg_133_1.posOffset or Vector3.zero
	local var_133_5 = arg_133_1.font
	local var_133_6 = arg_133_0._popNumBundle:GetPop(var_133_3, var_133_1, var_133_2, var_133_0, var_133_5)

	var_133_6:SetReferenceCharacter(arg_133_0, var_133_4)
	var_133_6:Play()
end

function var_0_7._CalcHPPopCount(arg_134_0)
	if arg_134_0._hpPopIndex_put - arg_134_0._hpPopIndex_get > 5 then
		return 1
	else
		return 5
	end
end

function var_0_7.onUpdateScore(arg_135_0, arg_135_1)
	local var_135_0 = arg_135_1.Data.score
	local var_135_1 = arg_135_0._popNumBundle:GetScorePop(var_135_0)

	var_135_1:SetReferenceCharacter(arg_135_0, Vector3.zero)
	var_135_1:Play()
end

function var_0_7.UpdateHpBar(arg_136_0)
	local var_136_0 = arg_136_0._unitData:GetCurrentHP()

	if arg_136_0._HPProgress and arg_136_0._cacheHP ~= var_136_0 then
		local var_136_1 = arg_136_0._unitData:GetHPRate()

		arg_136_0._HPProgress.fillAmount = var_136_1
		arg_136_0._cacheHP = var_136_0
	end
end

function var_0_7.onChangeSize(arg_137_0, arg_137_1)
	arg_137_0:doChangeSize(arg_137_1)
end

function var_0_7.updateSomkeFX(arg_138_0)
	local var_138_0 = arg_138_0._unitData:GetHPRate()

	for iter_138_0, iter_138_1 in ipairs(arg_138_0._smokeList) do
		if var_138_0 < iter_138_1.rate then
			if iter_138_1.active == false then
				iter_138_1.active = true

				local var_138_1 = iter_138_1.smokes

				for iter_138_2, iter_138_3 in pairs(var_138_1) do
					if iter_138_2.unInitialize then
						local var_138_2 = arg_138_0:AddFX(iter_138_2.resID)

						var_138_2.transform.localPosition = iter_138_2.pos
						var_138_1[iter_138_2] = var_138_2

						SetActive(var_138_2, true)

						iter_138_2.unInitialize = false
					else
						SetActive(iter_138_3, true)
					end
				end
			end
		elseif iter_138_1.active == true then
			iter_138_1.active = false

			local var_138_3 = iter_138_1.smokes

			for iter_138_4, iter_138_5 in pairs(var_138_3) do
				if iter_138_4.unInitialize then
					-- block empty
				else
					SetActive(iter_138_5, false)
				end
			end
		end
	end
end

function var_0_7.doChangeSize(arg_139_0, arg_139_1)
	local var_139_0 = arg_139_0._unitData:GetAttrByName("modelScale")

	arg_139_0:setLocalScale(Vector3(var_139_0 * arg_139_0._unitData:GetDirection(), var_139_0, var_139_0))
end

function var_0_7.InitEffectView(arg_140_0)
	arg_140_0._effectOb = var_0_0.Battle.BattleEffectComponent.New(arg_140_0)
end

function var_0_7.UpdateAniEffect(arg_141_0, arg_141_1)
	arg_141_0._effectOb:Update(arg_141_1)
end

function var_0_7.UpdateTagEffect(arg_142_0, arg_142_1)
	local var_142_0 = arg_142_0._unitData:GetBoxSize().y * 0.5

	for iter_142_0, iter_142_1 in pairs(arg_142_0._tagFXList) do
		iter_142_1:Update(arg_142_1)
		iter_142_1:SetPosition(arg_142_0._referenceVector + Vector3(0, var_142_0, 0))
	end
end

function var_0_7.SetPopup(arg_143_0, arg_143_1, arg_143_2, arg_143_3)
	if arg_143_0._voiceTimer then
		if arg_143_0._voiceKey == arg_143_3 then
			arg_143_0._voiceKey = nil
		else
			return
		end
	end

	if arg_143_0._popGO then
		LeanTween.cancel(arg_143_0._popGO)

		local var_143_0 = arg_143_0._popGO.transform:GetComponent(typeof(Animation))

		if var_143_0 then
			var_143_0:Play("popup_out")
			arg_143_0._popGO:GetComponent("DftAniEvent"):SetEndEvent(function(arg_144_0)
				arg_143_0.ChatPopAnimation(arg_143_0._popGO, arg_143_2)
			end)
		else
			LeanTween.cancel(arg_143_0._popGO)
			LeanTween.scale(rtf(arg_143_0._popGO.gameObject), Vector3.New(0, 0, 1), 0.1):setEase(LeanTweenType.easeInBack):setOnComplete(System.Action(function()
				arg_143_0.ChatPop(arg_143_0._popGO, arg_143_2)
			end))
		end
	else
		arg_143_0._popGO = arg_143_0._factory:MakePopup()
		arg_143_0._popTF = arg_143_0._popGO.transform

		if arg_143_0._popGO.transform:GetComponent(typeof(Animation)) then
			arg_143_0.ChatPopAnimation(arg_143_0._popGO, arg_143_2)
		else
			arg_143_0._popTF.localScale = Vector3(0, 0, 0)

			arg_143_0.ChatPop(arg_143_0._popGO, arg_143_2)
		end
	end

	var_0_7.setChatText(arg_143_0._popGO, arg_143_1)
	SetActive(arg_143_0._popGO, true)
end

function var_0_7.ChatPopAnimation(arg_146_0, arg_146_1)
	local var_146_0 = arg_146_0.transform:GetComponent(typeof(Animation))

	var_146_0:Play("popup_in")
	LeanTween.delayedCall(arg_146_0.gameObject, arg_146_1, System.Action(function()
		var_146_0:Play("popup_out")
		arg_146_0:GetComponent("DftAniEvent"):SetEndEvent(function(arg_148_0)
			SetActive(arg_146_0, false)
		end)
	end))
end

function var_0_7.ChatPop(arg_149_0, arg_149_1)
	arg_149_1 = arg_149_1 or 2.5

	LeanTween.scale(rtf(arg_149_0.gameObject), Vector3.New(1, 1, 1), 0.3):setEase(LeanTweenType.easeOutBack):setOnComplete(System.Action(function()
		LeanTween.scale(rtf(arg_149_0.gameObject), Vector3.New(0, 0, 1), 0.3):setEase(LeanTweenType.easeInBack):setDelay(arg_149_1):setOnComplete(System.Action(function()
			SetActive(arg_149_0, false)
		end))
	end))
end

function var_0_7.setChatText(arg_152_0, arg_152_1)
	local var_152_0 = findTF(arg_152_0, "Text"):GetComponent(typeof(Text))

	var_152_0.text = arg_152_1

	if #var_152_0.text > CHAT_POP_STR_LEN then
		var_152_0.alignment = TextAnchor.MiddleLeft
	else
		var_152_0.alignment = TextAnchor.MiddleCenter
	end
end

function var_0_7.Voice(arg_153_0, arg_153_1, arg_153_2)
	if arg_153_0._voiceTimer then
		return
	end

	pg.CriMgr.GetInstance():PlayMultipleSound_V3(arg_153_1, function(arg_154_0)
		if arg_154_0 then
			arg_153_0._voiceKey = arg_153_2
			arg_153_0._voicePlaybackInfo = arg_154_0
			arg_153_0._voiceTimer = pg.TimeMgr.GetInstance():AddBattleTimer("", 0, arg_153_0._voicePlaybackInfo:GetLength() * 0.001, function()
				pg.TimeMgr.GetInstance():RemoveBattleTimer(arg_153_0._voiceTimer)

				arg_153_0._voiceTimer = nil
				arg_153_0._voiceKey = nil
				arg_153_0._voicePlaybackInfo = nil
			end)
		end
	end)
end

function var_0_7.setLocalScale(arg_156_0, arg_156_1, arg_156_2)
	arg_156_0._tf.localScale = arg_156_1

	if not arg_156_2 then
		arg_156_0._modelScale = arg_156_1
	end
end

function var_0_7.SonarAcitve(arg_157_0, arg_157_1)
	return
end

function var_0_7.SwitchShader(arg_158_0, arg_158_1, arg_158_2, arg_158_3)
	LeanTween.cancel(arg_158_0._go)

	arg_158_2 = arg_158_2 or Color.New(0, 0, 0, 0)

	if arg_158_1 then
		local var_158_0 = var_0_5.GetInstance():GetShader(arg_158_1)

		arg_158_0._animator:ShiftShader(var_158_0, arg_158_2)

		if arg_158_3 then
			arg_158_0:spineSemiTransparentFade(0, arg_158_3.invisible, 0)
		end
	end

	arg_158_0._shaderType = arg_158_1
	arg_158_0._color = arg_158_2
end

function var_0_7.PauseActionAnimation(arg_159_0, arg_159_1)
	local var_159_0 = arg_159_1 and 0 or 1

	arg_159_0._animator:GetAnimationState().TimeScale = var_159_0
end

function var_0_7.GetFactory(arg_160_0)
	return arg_160_0._factory
end

function var_0_7.SetFactory(arg_161_0, arg_161_1)
	arg_161_0._factory = arg_161_1
end

function var_0_7.onSwitchSpine(arg_162_0, arg_162_1)
	local var_162_0 = arg_162_1.Data
	local var_162_1 = var_162_0.skin

	arg_162_0._coverSpineHPBarOffset = var_162_0.HPBarOffset or 0

	arg_162_0:SwitchSpine(var_162_1)
end

function var_0_7.SwitchSpine(arg_163_0, arg_163_1)
	arg_163_0:cancelBlinkTween()
	arg_163_0:setBlinkColor(Color.New(0, 0, 0, 0))

	arg_163_0._instantBlink = false
	arg_163_0._blinkList = {}

	arg_163_0._factory:SwitchCharacterSpine(arg_163_0, arg_163_1)
end

function var_0_7.onSwitchShader(arg_164_0, arg_164_1)
	local var_164_0 = arg_164_1.Data
	local var_164_1 = var_164_0.shader
	local var_164_2 = var_164_0.color
	local var_164_3 = var_164_0.args

	arg_164_0:SwitchShader(var_164_1, var_164_2, var_164_3)
end
