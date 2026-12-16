local var_0_0 = class("Live2DPainting")

var_0_0.STATE_LOADING = 0
var_0_0.STATE_INITED = 1
var_0_0.STATE_DISPOSE = 2

local var_0_1 = {
	"button",
	"vocal",
	"interaction",
	"bgm",
	"bgmsingle",
	"bgmvolume"
}
local var_0_2 = {
	button = {
		sheet_name = "se-SkinButton"
	},
	vocal = {
		sheet_name = "",
		cv_voice = true
	},
	interaction = {
		sheet_name = "se-SkinInteractive"
	},
	bgm = {
		loop = true,
		sheet_name = "se-skin",
		bgm = true
	},
	bgmsingle = {
		loop = false,
		sheet_name = "se-skin",
		bgm = true
	},
	bgmvolume = {
		change_volume = true,
		sheet_name = ""
	}
}

var_0_0.COMMON_XIAQI_RESULT = "xiaqi_result"

local var_0_3
local var_0_4 = 5
local var_0_5 = 3
local var_0_6 = 0.3

var_0_0.DRAG_TIME_ACTION = 1
var_0_0.DRAG_CLICK_ACTION = 2
var_0_0.DRAG_DOWN_ACTION = 3
var_0_0.DRAG_RELATION_XY = 4
var_0_0.DRAG_RELATION_IDLE = 5
var_0_0.DRAG_CLICK_MANY = 6
var_0_0.DRAG_LISTENER_EVENT = 7
var_0_0.DRAG_DOWN_TOUCH = 8
var_0_0.DRAG_CLICK_PARAMETER = 9
var_0_0.DRAG_ANIMATION_PLAY = 10
var_0_0.DRAG_CLICK_RANGE = 11
var_0_0.DRAG_EXTEND_ACTION_RULE = 12
var_0_0.DRAG_WITH_PARAMETER_MOVE = 13
var_0_0.DRAG_MOVE_DOWN_UP = 14
var_0_0.DRAG_GAME_XIAQI = 15
var_0_0.DRAG_GAME_XIAQI_RESULT = 16
var_0_0.ON_ACTION_PLAY = 1
var_0_0.ON_ACTION_DRAG_CLICK = 2
var_0_0.ON_ACTION_CHANGE_IDLE = 3
var_0_0.ON_ACTION_PARAMETER = 4
var_0_0.ON_ACTION_DOWN = 5
var_0_0.ON_ACTION_XY_TRIGGER = 6
var_0_0.ON_ACTION_DRAG_TRIGGER = 7
var_0_0.NOTICE_ACTION_LIST = {
	var_0_0.ON_ACTION_PLAY,
	var_0_0.ON_ACTION_DRAG_CLICK,
	var_0_0.ON_ACTION_CHANGE_IDLE,
	var_0_0.ON_ACTION_PARAMETER,
	var_0_0.ON_ACTION_DOWN,
	var_0_0.ON_ACTION_XY_TRIGGER,
	var_0_0.ON_ACTION_DRAG_TRIGGER
}

local var_0_7 = {
	[var_0_0.ON_ACTION_PLAY] = "动作播放 1",
	[var_0_0.ON_ACTION_DRAG_CLICK] = "动作点击 2",
	[var_0_0.ON_ACTION_CHANGE_IDLE] = "改变idle 3",
	[var_0_0.ON_ACTION_PARAMETER] = "参数变化 4",
	[var_0_0.ON_ACTION_DOWN] = "按下触发 5",
	[var_0_0.ON_ACTION_XY_TRIGGER] = "xy联动触发 6",
	[var_0_0.ON_ACTION_DRAG_TRIGGER] = "拖拽到达目标值触发 7"
}

var_0_0.EVENT_ACTION_APPLY = "event action apply"
var_0_0.EVENT_ACTION_ABLE = "event action able"
var_0_0.EVENT_ADD_PARAMETER_COM = "event add parameter com "
var_0_0.EVENT_REMOVE_PARAMETER_COM = "event remove parameter com "
var_0_0.EVENT_CHANGE_IDLE_INDEX = "event change idle index"
var_0_0.EVENT_GET_PARAMETER = "event get parameter num"
var_0_0.EVENT_GET_WORLD_POSITION = "event get world position"
var_0_0.EVENT_GET_DRAG_PARAMETER = "event get drag parameter"
var_0_0.EVENT_GAME_XIAQI = "event game xiaqi"
var_0_0.relation_type_drag_x = 101
var_0_0.relation_type_drag_y = 102
var_0_0.relation_type_action_index = 103
var_0_0.relation_type_idle = 104

local var_0_8 = {
	CubismParameterBlendMode.Override,
	CubismParameterBlendMode.Additive,
	CubismParameterBlendMode.Multiply
}

function var_0_0.GenerateData(arg_1_0)
	local var_1_0 = {
		SetData = function(arg_2_0, arg_2_1)
			arg_2_0.ship = arg_2_1.ship
			arg_2_0.parent = arg_2_1.parent

			local var_2_0 = arg_2_1.offset
			local var_2_1 = arg_2_0:GetShipSkinConfig().live2d_offset
			local var_2_2

			if var_2_0 and #var_2_0 >= 4 then
				var_2_2 = Vector3(var_2_0[4], var_2_0[4], var_2_0[4])
			elseif var_2_1 and #var_2_1 >= 4 then
				var_2_2 = Vector3(var_2_1[4], var_2_1[4], var_2_1[4])
			else
				var_2_2 = Vector3(52, 52, 52)
			end

			local var_2_3

			if var_2_0 and #var_2_0 >= 3 then
				if var_2_0[1] and var_2_0[2] and var_2_0[3] then
					var_2_3 = {
						var_2_0[1],
						var_2_0[2],
						var_2_0[3]
					}
				else
					var_2_3 = arg_2_0:GetShipSkinConfig().live2d_offset
				end
			else
				var_2_3 = arg_2_0:GetShipSkinConfig().live2d_offset
			end

			local var_2_4

			if arg_2_1.position then
				var_2_4 = arg_2_1.position
			else
				var_2_4 = Vector3(0, 0, 0)
			end

			arg_2_0.scale = var_2_2
			arg_2_0.gyro = arg_2_0:GetShipSkinConfig().gyro or 0
			arg_2_0.shipL2dId = arg_2_0:GetShipSkinConfig().ship_l2d_id
			arg_2_0.skinId = arg_2_0:GetShipSkinConfig().id
			arg_2_0.shopPreView = arg_2_1.shopPreView or false
			arg_2_0.spineUseLive2d = false

			if arg_2_0.skinId then
				arg_2_0.spineUseLive2d = pg.ship_skin_template[arg_2_0.skinId].spine_use_live2d == 1
			end

			arg_2_0.position = var_2_4 + BuildVector3(var_2_3)
			arg_2_0.l2dDragRate = arg_2_0:GetShipSkinConfig().l2d_drag_rate
			arg_2_0.loadPrefs = arg_2_1.loadPrefs
		end,
		GetShipName = function(arg_3_0)
			return arg_3_0.ship:getPainting()
		end,
		GetShipSkinConfig = function(arg_4_0)
			return arg_4_0.ship:GetSkinConfig()
		end,
		isEmpty = function(arg_5_0)
			return arg_5_0.ship == nil
		end,
		Clear = function(arg_6_0)
			arg_6_0.ship = nil
			arg_6_0.parent = nil
			arg_6_0.scale = nil
			arg_6_0.position = nil
		end
	}

	var_1_0:SetData(arg_1_0)

	return var_1_0
end

local function var_0_9(arg_7_0)
	local var_7_0 = arg_7_0.live2dData:GetShipSkinConfig()
	local var_7_1 = var_7_0.lip_sync_gain
	local var_7_2 = var_7_0.lip_smoothing

	if var_7_1 and var_7_1 ~= 0 then
		arg_7_0._go:GetComponent("CubismCriSrcMouthInput").Gain = var_7_1
	end

	if var_7_2 and var_7_2 ~= 0 then
		arg_7_0._go:GetComponent("CubismCriSrcMouthInput").Smoothing = var_7_2
	end
end

local function var_0_10(arg_8_0)
	local var_8_0 = arg_8_0._mouthCtrl

	if not var_8_0 or IsNil(var_8_0) or not var_8_0.enabled then
		return
	end

	if not arg_8_0._mouthDestinations then
		local var_8_1 = arg_8_0._mouthDestinationsProp:Get(var_8_0, null)

		if not var_8_1 then
			return
		end

		arg_8_0._mouthDestinations = var_8_1:ToTable()
	end

	local var_8_2 = arg_8_0._mouthOpeningLateField:Get(var_8_0)

	if not var_8_2 or var_8_2 <= 0 then
		var_8_2 = arg_8_0._mouthOpeningField:Get(var_8_0) or 0
	end

	if var_8_2 > 0 then
		arg_8_0._mouthOverriding = true
	elseif arg_8_0._mouthOverriding then
		arg_8_0._mouthOverriding = false
	else
		return
	end

	for iter_8_0, iter_8_1 in ipairs(arg_8_0._mouthDestinations) do
		iter_8_1.Value = var_8_2
	end
end

local function var_0_11(arg_9_0)
	local var_9_0 = arg_9_0._go:GetComponent("CubismMouthController")

	if not var_9_0 then
		return
	end

	local var_9_1 = System.Reflection.BindingFlags
	local var_9_2 = bit.bor(var_9_1.Instance, var_9_1.Public, var_9_1.NonPublic)
	local var_9_3 = var_9_0:GetType()
	local var_9_4 = tolua.getfield(var_9_3, "BlendMode", var_9_2)
	local var_9_5 = var_9_4:Get(var_9_0)

	var_9_4:Destroy()

	if tostring(var_9_5) ~= tostring(CubismParameterBlendMode.Override) then
		return
	end

	arg_9_0._mouthCtrl = var_9_0
	arg_9_0._mouthOpeningField = tolua.getfield(var_9_3, "MouthOpening", var_9_2)
	arg_9_0._mouthOpeningLateField = tolua.getfield(var_9_3, "MouthOpeningLate", var_9_2)
	arg_9_0._mouthDestinationsProp = tolua.getproperty(var_9_3, "Destinations", var_9_2)
	arg_9_0._mouthDestinations = nil
	arg_9_0._mouthOverriding = false
	arg_9_0._mouthLateHandle = LateUpdateBeat:CreateListener(var_0_10, arg_9_0)

	LateUpdateBeat:AddListener(arg_9_0._mouthLateHandle)
end

local function var_0_12(arg_10_0)
	if arg_10_0._mouthLateHandle then
		LateUpdateBeat:RemoveListener(arg_10_0._mouthLateHandle)

		arg_10_0._mouthLateHandle = nil
	end

	if arg_10_0._mouthOpeningField then
		arg_10_0._mouthOpeningField:Destroy()

		arg_10_0._mouthOpeningField = nil
	end

	if arg_10_0._mouthOpeningLateField then
		arg_10_0._mouthOpeningLateField:Destroy()

		arg_10_0._mouthOpeningLateField = nil
	end

	if arg_10_0._mouthDestinationsProp then
		arg_10_0._mouthDestinationsProp:Destroy()

		arg_10_0._mouthDestinationsProp = nil
	end

	arg_10_0._mouthCtrl = nil
	arg_10_0._mouthDestinations = nil
end

local function var_0_13(arg_11_0)
	local var_11_0 = arg_11_0.live2dData:GetShipSkinConfig().l2d_para_range

	if var_11_0 ~= nil and type(var_11_0) == "table" then
		for iter_11_0, iter_11_1 in pairs(var_11_0) do
			arg_11_0.liveCom:SetParaRange(iter_11_0, iter_11_1)
		end
	end
end

local function var_0_14(arg_12_0)
	return not arg_12_0._readlyToStop
end

local function var_0_15(arg_13_0, arg_13_1)
	if not arg_13_1 or arg_13_1 == "" then
		return false
	end

	if arg_13_1 == "idle" then
		return true
	end

	if (arg_13_1 == "change_in" or arg_13_1 == "change_out") and arg_13_0.idleIndex ~= 0 then
		return false
	end

	if arg_13_0.drags then
		for iter_13_0, iter_13_1 in ipairs(arg_13_0.drags) do
			if iter_13_1:getExtendAction() then
				local var_13_0, var_13_1 = iter_13_1:checkActionInExtendFlag(arg_13_1)

				if var_13_0 then
					return false
				elseif var_13_1 then
					return true
				end
			end
		end
	end

	if arg_13_0.enablePlayActions and #arg_13_0.enablePlayActions > 0 and not table.contains(arg_13_0.enablePlayActions, arg_13_1) then
		print(tostring(arg_13_1) .. "不在白名单中,不播放该动作")

		return false
	end

	if arg_13_0.ignorePlayActions and #arg_13_0.ignorePlayActions > 0 and table.contains(arg_13_0.ignorePlayActions, arg_13_1) then
		print(tostring(arg_13_1) .. "在黑名单中，不播放该动作")

		return false
	end

	if not var_0_14(arg_13_0) then
		return false
	end

	return true
end

local function var_0_16(arg_14_0, arg_14_1, arg_14_2)
	if not var_0_15(arg_14_0, arg_14_1) then
		return false
	end

	if arg_14_0.updateAtom then
		arg_14_0:AtomSouceFresh()
	end

	if arg_14_0.animationClipNames then
		local var_14_0 = arg_14_0:checkActionExist(arg_14_1)

		if (not var_14_0 or var_14_0 == false) and string.find(arg_14_1, "main_") then
			arg_14_1 = "main_3"
		end
	end

	if not arg_14_0.isPlaying or arg_14_2 then
		local var_14_1 = var_0_3.action2Id[arg_14_1]

		if var_14_1 then
			arg_14_0.playActionName = arg_14_1

			if HXSet.isHx() and arg_14_0:checkActionExist(arg_14_1 .. "_hx") then
				var_14_1 = var_14_1 + 1000
			elseif HXSet.isHx() and arg_14_0._shopPreView and arg_14_0:checkActionExist(arg_14_1 .. "_shophx") then
				var_14_1 = var_14_1 + 2000
			end

			arg_14_0.liveCom:SetAction(var_14_1)

			if arg_14_1 == "idle" then
				arg_14_0:live2dActionChange(false)
			else
				if arg_14_0._animator.speed ~= 1 then
					arg_14_0:resumeSpeed()
				end

				arg_14_0:live2dActionChange(true)
			end

			return true
		else
			print(tostring(arg_14_1) .. " action is not exist")
		end
	end

	return false
end

local function var_0_17(arg_15_0, arg_15_1)
	arg_15_0.liveCom:SetCenterPart("Drawables/TouchHead", Vector3.zero)

	arg_15_0.liveCom.DampingTime = 0.3
end

local function var_0_18(arg_16_0, arg_16_1, arg_16_2)
	if table.contains(Live2DPainting.NOTICE_ACTION_LIST, arg_16_1) then
		arg_16_0:onListenerHandle(arg_16_1, arg_16_2)
	end
end

local function var_0_19(arg_17_0, arg_17_1, arg_17_2)
	if arg_17_1 == Live2DPainting.EVENT_ACTION_APPLY then
		local var_17_0 = arg_17_2.id
		local var_17_1 = arg_17_2.action
		local var_17_2 = arg_17_2.callback
		local var_17_3 = arg_17_2.finishCall
		local var_17_4 = arg_17_2.activeData
		local var_17_5 = arg_17_2.focus
		local var_17_6 = arg_17_2.react
		local var_17_7 = var_17_4.idle_focus
		local var_17_8 = var_0_14(arg_17_0)
		local var_17_9
		local var_17_10 = false

		if not var_17_1 or var_17_1 == "" then
			var_17_10 = true
		end

		if var_17_8 then
			if var_17_6 ~= nil then
				arg_17_0:setReactPos(tobool(var_17_6))
			end

			if var_17_7 and var_17_7 == 1 and (not var_17_1 or var_17_1 == "") then
				var_17_1 = "idle"

				arg_17_0:changeIdleIndex(var_17_4.idle and var_17_4.idle or 0)
			end

			var_17_9 = var_0_16(arg_17_0, var_17_1, var_17_5 or false)

			if var_17_9 then
				print("id = " .. var_17_0 .. " 触发成功")
				arg_17_0:onListenerHandle(Live2DPainting.ON_ACTION_PLAY, {
					action = var_17_1
				})
				arg_17_0:applyActiveData(arg_17_2)
			elseif var_17_10 then
				print("id = " .. var_17_0 .. " 空触发成功")
				arg_17_0:applyActiveData(arg_17_2)
			end

			if var_17_7 and var_17_7 == 1 then
				arg_17_0:live2dActionChange(false)
			elseif var_17_1 == "idle" then
				arg_17_0:live2dActionChange(false)
			end
		end

		if var_17_2 then
			var_17_2(var_17_9)
		end
	elseif arg_17_1 == Live2DPainting.EVENT_ACTION_ABLE then
		if arg_17_0.ableFlag ~= arg_17_2.ableFlag then
			arg_17_0.ableFlag = arg_17_2.ableFlag

			if arg_17_2.ableFlag then
				arg_17_0.tempEnable = arg_17_0.enablePlayActions

				arg_17_0:setEnableActions({
					"none action apply"
				})
			else
				arg_17_0:setEnableActions(arg_17_0.tempEnable or {})
			end
		end

		if arg_17_2.callback then
			arg_17_2.callback()
		end
	elseif arg_17_1 == Live2DPainting.EVENT_ADD_PARAMETER_COM then
		arg_17_0.liveCom:AddParameterValue(arg_17_2.com, arg_17_2.start, var_0_8[arg_17_2.mode])
	elseif arg_17_1 == Live2DPainting.EVENT_REMOVE_PARAMETER_COM then
		arg_17_0.liveCom:removeParameterValue(arg_17_2.com)
	elseif arg_17_1 == Live2DPainting.EVENT_CHANGE_IDLE_INDEX then
		arg_17_0:applyActiveData(arg_17_2)
	elseif arg_17_1 == Live2DPainting.EVENT_GET_PARAMETER then
		local var_17_11 = 0
		local var_17_12 = arg_17_0.liveCom:GetCubismParameter(arg_17_2.name)

		if var_17_12 then
			var_17_11 = var_17_12.Value
		end

		if arg_17_2.callback then
			arg_17_2.callback(var_17_11)
		end
	elseif arg_17_1 == Live2DPainting.EVENT_GET_WORLD_POSITION then
		local var_17_13 = arg_17_0._tf:TransformPoint(Vector3(arg_17_2.pos[1], arg_17_2.pos[2], arg_17_2.pos[3]))

		if arg_17_2.callback then
			arg_17_2.callback(var_17_13)
		end
	elseif arg_17_1 == Live2DPainting.EVENT_GET_DRAG_PARAMETER then
		local var_17_14 = 0

		for iter_17_0, iter_17_1 in ipairs(arg_17_0.drags) do
			if iter_17_1.parameterName == arg_17_2.name then
				var_17_14 = iter_17_1.parameterValue
			end
		end

		if arg_17_2.callback then
			arg_17_2.callback(var_17_14)
		end
	elseif arg_17_1 == Live2DPainting.EVENT_GAME_XIAQI then
		if arg_17_0.xiaqiLimitTime and Time.realtimeSinceStartup - arg_17_0.xiaqiLimitTime <= 1 then
			return
		end

		arg_17_0.xiaqiLimitTime = Time.realtimeSinceStartup

		if Live2DExtend.CheckXiaQiFirst(arg_17_0) and arg_17_2.parameter_value == 0 and arg_17_2.callback then
			arg_17_2.callback({
				target = 1
			})
		end

		local var_17_15, var_17_16 = Live2DExtend.CheckXiaQiFinish(arg_17_0)

		if var_17_15 then
			onDelayTick(function()
				arg_17_0:setDragCommonData(var_0_0.COMMON_XIAQI_RESULT, var_17_16)
			end, 0.5)

			return
		end

		if Live2DExtend.CheckXiaQiLast(arg_17_0) then
			local var_17_17 = Live2DExtend.GetXiaQiLastDrag(arg_17_0)

			if var_17_17 then
				var_17_17:setTargetValueDelay(-1, 0.2)
			end
		end

		local var_17_18, var_17_19 = Live2DExtend.CheckXiaQiFinish(arg_17_0)

		if var_17_18 then
			onDelayTick(function()
				arg_17_0:setDragCommonData(var_0_0.COMMON_XIAQI_RESULT, var_17_19)
			end, 0.5)

			return
		end
	end
end

function var_0_0.setDragCommonData(arg_20_0, arg_20_1, arg_20_2)
	arg_20_0.dragCommonData[arg_20_1] = arg_20_2
end

local function var_0_20(arg_21_0, arg_21_1)
	if not arg_21_0._l2dCharEnable then
		return
	end

	if arg_21_0._readlyToStop and not arg_21_1 then
		return
	end

	arg_21_0._listenerParametersValue = {}

	if arg_21_0._listenerStepIndex and arg_21_0._listenerStepIndex == 0 then
		arg_21_0._listenerStepIndex = 3

		for iter_21_0, iter_21_1 in ipairs(arg_21_0._listenerParameters) do
			arg_21_0._listenerParametersValue[iter_21_1.name] = iter_21_1.Value
		end
	else
		arg_21_0._listenerStepIndex = arg_21_0._listenerStepIndex - 1
	end

	local var_21_0 = false
	local var_21_1 = arg_21_0.liveCom.reactPos
	local var_21_2 = arg_21_0._animator:GetCurrentAnimatorStateInfo(0)
	local var_21_3 = {
		reactPos = var_21_1,
		normalTime = var_21_2.normalizedTime,
		stateInfo = var_21_2
	}

	for iter_21_2 = 1, #arg_21_0.drags do
		arg_21_0.drags[iter_21_2]:stepParameter(var_21_3)

		local var_21_4 = arg_21_0.drags[iter_21_2]:getParameToTargetFlag()
		local var_21_5 = arg_21_0.drags[iter_21_2]:getActive()

		if (var_21_4 or var_21_5) and arg_21_0.drags[iter_21_2]:getIgnoreReact() then
			var_21_0 = true
		elseif arg_21_0.drags[iter_21_2]:getReactCondition() then
			var_21_0 = true
		end

		local var_21_6 = arg_21_0.drags[iter_21_2]:getParameter()
		local var_21_7 = arg_21_0.drags[iter_21_2]:getParameterUpdateFlag()

		if var_21_6 and var_21_7 then
			local var_21_8 = arg_21_0.drags[iter_21_2]:getParameterCom()

			if var_21_8 then
				arg_21_0.liveCom:ChangeParameterData(var_21_8, var_21_6)
			end
		end

		local var_21_9 = arg_21_0.drags[iter_21_2]:getRelationParameterList()

		for iter_21_3, iter_21_4 in ipairs(var_21_9) do
			if iter_21_4.enable then
				arg_21_0.liveCom:ChangeParameterData(iter_21_4.com, iter_21_4.value)
			end
		end

		if arg_21_0.drags[iter_21_2].parameterName == "ParamBGM_loop" then
			local var_21_10 = arg_21_0.drags[iter_21_2]:getParameterTarget()

			pg.CriMgr.GetInstance():ChangePaintingBgmVolume(var_21_10)
		end
	end

	if var_21_0 == arg_21_0.ignoreReact or not var_21_0 and (arg_21_0.mouseInputDown or arg_21_0.isPlaying) then
		-- block empty
	else
		arg_21_0:setReactPos(var_21_0)
	end
end

local function var_0_21(arg_22_0)
	local var_22_0 = {}
	local var_22_1 = arg_22_0.cubismModelCom.Parameters:ToTable()

	for iter_22_0, iter_22_1 in ipairs(var_22_1) do
		local var_22_2 = iter_22_1.name

		if var_22_0[var_22_2] == nil then
			var_22_0[var_22_2] = iter_22_1
		end
	end

	return var_22_0
end

local function var_0_22(arg_23_0, arg_23_1, arg_23_2, arg_23_3, arg_23_4)
	local var_23_0 = arg_23_1[arg_23_2]

	if var_23_0 then
		arg_23_0.liveCom:AddParameterValue(var_23_0, arg_23_3, arg_23_4)
	end
end

local function var_0_23(arg_24_0)
	arg_24_0.drags = {}
	arg_24_0.dragParts = {}
	arg_24_0.dragCommonData = {}

	for iter_24_0 = 1, #var_0_3.assistantTouchParts do
		table.insert(arg_24_0.dragParts, var_0_3.assistantTouchParts[iter_24_0])
	end

	arg_24_0._l2dCharEnable = true
	arg_24_0._shopPreView = arg_24_0.live2dData.shopPreView
	arg_24_0._listenerParameters = {}
	arg_24_0._listenerStepIndex = 0

	local var_24_0 = var_0_21(arg_24_0)
	local var_24_1 = "live2D初始化id列表："

	for iter_24_1, iter_24_2 in ipairs(arg_24_0.live2dData.shipL2dId) do
		local var_24_2 = pg.ship_l2d[iter_24_2]

		if var_24_2 and arg_24_0:getDragEnable(var_24_2) then
			var_24_1 = var_24_1 .. var_24_2.id .. ","

			local var_24_3 = Live2dDrag.New(var_24_2, arg_24_0.live2dData, arg_24_0.dragCommonData)
			local var_24_4 = var_24_0[var_24_2.parameter]

			var_24_3:setParameterCom(var_24_4)
			var_24_3:setEventCallback(function(arg_25_0, arg_25_1)
				var_0_19(arg_24_0, arg_25_0, arg_25_1)
				var_0_18(arg_24_0, arg_25_0, arg_25_1)
			end)
			var_0_22(arg_24_0, var_24_0, var_24_3.parameterName, var_24_3.startValue, var_0_8[var_24_3.mode])

			if var_24_2.relation_parameter and var_24_2.relation_parameter.list then
				local var_24_5 = var_24_2.relation_parameter.list

				for iter_24_3, iter_24_4 in ipairs(var_24_5) do
					local var_24_6 = var_24_0[iter_24_4.name]

					if var_24_6 then
						var_24_3:addRelationComData(var_24_6, iter_24_4)

						local var_24_7 = iter_24_4.mode or var_24_2.mode

						arg_24_0.liveCom:AddParameterValue(var_24_6, iter_24_4.start or var_24_3.startValue or 0, var_0_8[var_24_7])
					end
				end
			end

			table.insert(arg_24_0.drags, var_24_3)

			if not table.contains(arg_24_0._listenerParameters, var_24_4) then
				table.insert(arg_24_0._listenerParameters, var_24_4)
			end

			if var_24_3.drawAbleName and var_24_3.drawAbleName ~= "" and not table.contains(arg_24_0.dragParts, var_24_3.drawAbleName) then
				table.insert(arg_24_0.dragParts, var_24_3.drawAbleName)
			end
		end
	end

	arg_24_0.liveCom:SetDragParts(arg_24_0.dragParts)

	arg_24_0.eventTrigger = GetOrAddComponent(arg_24_0.liveCom.transform.parent, typeof(EventTriggerListener))

	arg_24_0.eventTrigger:AddPointDownFunc(function(arg_26_0, arg_26_1)
		if arg_24_0.useEventTriggerFlag then
			arg_24_0:onPointDown(arg_26_1)
		end
	end)
	arg_24_0.eventTrigger:AddPointUpFunc(function(arg_27_0, arg_27_1)
		if arg_24_0.useEventTriggerFlag then
			arg_24_0:onPointUp(arg_27_1)
		end
	end)
	arg_24_0.eventTrigger:AddDragFunc(function(arg_28_0, arg_28_1)
		if arg_24_0.useEventTriggerFlag then
			arg_24_0:onPointDrag(arg_28_1)
		end
	end)
	arg_24_0.liveCom:SetMouseInputActions(System.Action(function()
		if not arg_24_0.useEventTriggerFlag then
			arg_24_0:onPointDown()
		end
	end), System.Action(function()
		if not arg_24_0.useEventTriggerFlag then
			arg_24_0:onPointUp()
		end
	end))

	arg_24_0.paraRanges = arg_24_0.liveCom.paraRanges
	arg_24_0.destinations = arg_24_0.liveCom.Destinations:ToTable()
end

function var_0_0.checkActionExist(arg_31_0, arg_31_1)
	return (table.indexof(arg_31_0.animationClipNames, arg_31_1))
end

function var_0_0.checkActionProfile(arg_32_0, arg_32_1)
	local var_32_0 = table.indexof(arg_32_0.animationClipNames, arg_32_1)

	if (not var_32_0 or var_32_0 == false) and string.find(arg_32_1, "main_") then
		return true
	end

	return var_32_0
end

function var_0_0.onListenerHandle(arg_33_0, arg_33_1, arg_33_2)
	if not arg_33_0.drags or #arg_33_0.drags == 0 then
		return
	end

	for iter_33_0 = 1, #arg_33_0.drags do
		arg_33_0.drags[iter_33_0]:onListenerEvent(arg_33_1, arg_33_2)
	end
end

function var_0_0.onPointDown(arg_34_0, arg_34_1)
	if not arg_34_0._l2dCharEnable then
		return
	end

	arg_34_0.mouseInputDown = true

	if #arg_34_0.drags > 0 and arg_34_0.liveCom:GetDragPart() > 0 then
		local var_34_0 = arg_34_0.liveCom:GetDragPart()
		local var_34_1 = arg_34_0.dragParts[var_34_0]

		if var_34_0 > 0 and var_34_1 then
			for iter_34_0, iter_34_1 in ipairs(arg_34_0.drags) do
				if iter_34_1.drawAbleName == var_34_1 then
					iter_34_1:startDrag(arg_34_1)
				end
			end
		end
	end
end

function var_0_0.onPointUp(arg_35_0, arg_35_1)
	if not arg_35_0._l2dCharEnable then
		return
	end

	arg_35_0.mouseInputDown = false

	if arg_35_0.drags and #arg_35_0.drags > 0 then
		local var_35_0 = arg_35_0.liveCom:GetDragPart()

		if var_35_0 > 0 then
			local var_35_1 = arg_35_0.dragParts[var_35_0]
		end

		for iter_35_0 = 1, #arg_35_0.drags do
			arg_35_0.drags[iter_35_0]:stopDrag(arg_35_1)
		end
	end
end

function var_0_0.onPointDrag(arg_36_0, arg_36_1)
	if not arg_36_0._l2dCharEnable then
		return
	end

	if arg_36_0.drags and #arg_36_0.drags > 0 then
		for iter_36_0 = 1, #arg_36_0.drags do
			arg_36_0.drags[iter_36_0]:onDrag(arg_36_1)
		end
	end
end

function var_0_0.changeTriggerFlag(arg_37_0, arg_37_1)
	arg_37_0.useEventTriggerFlag = arg_37_1
end

local function var_0_24(arg_38_0, arg_38_1)
	arg_38_0._go = arg_38_1
	arg_38_0._tf = tf(arg_38_1)

	HotfixHelper.SetLayerRecursively(arg_38_0._go, LayerMask.NameToLayer("UI"))
	arg_38_0._tf:SetParent(arg_38_0.live2dData.parent, true)

	arg_38_0._tf.localScale = arg_38_0.live2dData.scale
	arg_38_0._tf.localPosition = arg_38_0.live2dData.position
	arg_38_0.liveCom = arg_38_1:GetComponent(typeof(Live2dChar))
	arg_38_0._animator = arg_38_1:GetComponent(typeof(Animator))
	arg_38_0.cubismModelCom = arg_38_1:GetComponent(typeof(CubismModel))
	arg_38_0.loadSheets = {}
	arg_38_0.playingSheetInfo = {}
	arg_38_0.animationClipNames = {}

	if arg_38_0._animator and arg_38_0._animator.runtimeAnimatorController then
		local var_38_0 = arg_38_0._animator.runtimeAnimatorController.animationClips:ToTable()

		for iter_38_0, iter_38_1 in ipairs(var_38_0) do
			table.insert(arg_38_0.animationClipNames, iter_38_1.name)
		end
	end

	arg_38_0.liveCom:SetReactMotions(var_0_3.idleActions)

	function arg_38_0.liveCom.FinishAction(arg_39_0)
		arg_38_0:live2dActionChange(false)

		if arg_38_0.finishActionCB then
			arg_38_0.finishActionCB()

			arg_38_0.finishActionCB = nil
		end

		arg_38_0:changeActionIdle()

		if arg_38_0.foldAble then
			pg.m02:sendNotification(NewMainMediator.HIDE_PANEL, {
				flag = false,
				content = {}
			})
		end
	end

	function arg_38_0.liveCom.EventAction(arg_40_0)
		if arg_38_0.animEventCB then
			arg_38_0.animEventCB(arg_40_0)

			arg_38_0.animEventCB = nil
		end
	end

	arg_38_0.dftCom = GetOrAddComponent(arg_38_0._tf, typeof(DftAniEvent))

	arg_38_0.dftCom:SetCommonEvent(function(arg_41_0)
		local var_41_0 = string.split(arg_41_0.stringParameter, "_")

		if table.contains(var_0_1, var_41_0[1]) then
			local var_41_1 = var_0_2[var_41_0[1]]
			local var_41_2 = arg_38_0.live2dData.ship:getSkinId()
			local var_41_3
			local var_41_4
			local var_41_5 = false
			local var_41_6 = 100
			local var_41_7 = not tobool(var_41_1.cv_voice)
			local var_41_8 = var_41_1.change_volume and var_41_1.change_volume or false

			if var_41_1.cv_voice then
				var_41_3 = pg.CriMgr.GetCVBankName(ShipWordHelper.RawGetCVKey(var_41_2))

				local var_41_9 = pg.ship_skin_template[var_41_2].group_index

				var_41_4 = "vocal_" .. var_41_0[2] .. "_" .. var_41_9
			elseif var_41_1.bgm then
				var_41_3 = var_41_1.sheet_name
				var_41_4 = "skin-" .. pg.ship_skin_template[var_41_2].ship_group .. "_" .. var_41_0[2]
				var_41_6 = var_41_0[3] and tonumber(var_41_0[3]) / 100 or 1
			else
				var_41_3 = var_41_1.sheet_name
				var_41_5 = var_41_1.loop
				var_41_4 = var_41_2 .. "_" .. var_41_0[2]
			end

			if var_41_3 and var_41_3 ~= "" and var_41_4 and var_41_4 ~= "" then
				if var_41_1.bgm then
					local var_41_10 = arg_38_0.liveCom:GetCubismParameter("ParamBGM_loop")
					local var_41_11 = var_41_10 and var_41_10.Value or 1

					pg.CriMgr.GetInstance():PlayPaintingBgm(var_41_3, var_41_4, var_41_5, var_41_6, var_41_11)
				else
					arg_38_0:playL2dVoice(var_41_3, var_41_4, var_41_7)
				end
			end

			if var_41_8 then
				local var_41_12 = tonumber(var_41_0[2]) / 100

				if var_41_12 and var_41_12 >= 0 then
					local var_41_13 = var_41_12 * pg.CriMgr.GetInstance():getBGMVolume()

					pg.CriMgr.GetInstance():changeBGMVolume(var_41_13)

					arg_38_0.changeBgmVolume = true
				end
			end
		end
	end)
	arg_38_0.liveCom:SetTouchParts(var_0_3.assistantTouchParts)

	if not arg_38_0._physics then
		arg_38_0._physics = GetComponent(arg_38_0._tf, "CubismPhysicsController")
	end

	if arg_38_0._physics then
		arg_38_0._physics.enabled = false
		arg_38_0._physics.enabled = true
	end

	if arg_38_0.live2dData.l2dDragRate and #arg_38_0.live2dData.l2dDragRate > 0 then
		arg_38_0.liveCom.DragRateX = arg_38_0.live2dData.l2dDragRate[1] * var_0_4
		arg_38_0.liveCom.DragRateY = arg_38_0.live2dData.l2dDragRate[2] * var_0_5
		arg_38_0.liveCom.DampingTime = arg_38_0.live2dData.l2dDragRate[3] * var_0_6
	end

	var_0_9(arg_38_0)
	var_0_11(arg_38_0)
	var_0_13(arg_38_0)
	var_0_17(arg_38_0)
	arg_38_0:setEnableActions({})
	arg_38_0:setIgnoreActions({})
	arg_38_0:changeIdleIndex(0)

	if arg_38_0.live2dData.shipL2dId and #arg_38_0.live2dData.shipL2dId > 0 then
		var_0_23(arg_38_0)
		arg_38_0:loadLive2dData()

		arg_38_0.timer = Timer.New(function()
			var_0_20(arg_38_0)
		end, 0.03333333333333333, -1)

		arg_38_0.timer:Start()
		var_0_20(arg_38_0)
	end

	arg_38_0.state = var_0_0.STATE_INITED

	if arg_38_0.live2dData and arg_38_0.live2dData.ship and arg_38_0.live2dData.ship.propose then
		arg_38_0:changeParamaterValue("Paramring", 1)
	else
		arg_38_0:changeParamaterValue("Paramring", 0)
	end

	if arg_38_0._shopPreView and HXSet.isHx() then
		arg_38_0:changeParamaterValue("shop_hx", 1)
	else
		arg_38_0:changeParamaterValue("shop_hx", 0)
	end

	if HXSet.isHx() then
		arg_38_0:changeParamaterValue("l2d_hx", 1)
	else
		arg_38_0:changeParamaterValue("l2d_hx", 0)
	end

	if arg_38_0.delayChangeParamater and #arg_38_0.delayChangeParamater > 0 then
		for iter_38_2 = 1, #arg_38_0.delayChangeParamater do
			local var_38_1 = arg_38_0.delayChangeParamater[iter_38_2]

			arg_38_0:changeParamaterValue(var_38_1[1], var_38_1[2])
		end

		arg_38_0.delayChangeParamater = nil
	end

	arg_38_0:offsetL2dPositonDelay(0.5, 5)
	var_0_16(arg_38_0, "idle", true)
	Live2DPainting.SetL2dSortingLayer(arg_38_1, LayerWeightConst.L2D_DEFAULT_LAYER)
end

function var_0_0.UpdateL2dBgmVolume(arg_43_0)
	local var_43_0 = arg_43_0.liveCom:GetCubismParameter("ParamBGM_loop")
	local var_43_1 = var_43_0 and var_43_0.Value or 1

	pg.CriMgr.GetInstance():ChangePaintingBgmVolume(var_43_1)
end

function var_0_0.Ctor(arg_44_0, arg_44_1, arg_44_2)
	arg_44_0.state = var_0_0.STATE_LOADING
	arg_44_0.live2dData = arg_44_1
	var_0_3 = pg.AssistantInfo

	assert(not arg_44_0.live2dData:isEmpty())

	arg_44_0.modelName = arg_44_0.live2dData:GetShipName()
	Input.gyro.enabled = arg_44_0.live2dData.gyro == 1 and PlayerPrefs.GetInt(GYRO_ENABLE, 1) == 1
	arg_44_0.useEventTriggerFlag = true

	local function var_44_0(arg_45_0)
		if arg_45_0 and arg_44_0.state == var_0_0.STATE_LOADING then
			if arg_44_0._isDispose then
				return
			end

			var_0_24(arg_44_0, arg_45_0)

			if arg_44_2 then
				arg_44_2(arg_44_0)

				arg_44_2 = nil
			end
		end
	end

	arg_44_0.live2dRequestId = pg.Live2DMgr.GetInstance():GetLive2DModelAsync(arg_44_0.modelName, var_44_0)
end

function var_0_0.SetVisible(arg_46_0, arg_46_1)
	if not arg_46_0:IsLoaded() then
		return
	end

	if arg_46_1 then
		arg_46_0._readlyToStop = false

		if arg_46_0._physics then
			arg_46_0._physics.enabled = false
			arg_46_0._physics.enabled = true
		end

		arg_46_0:setReactPos(false)
		var_0_20(arg_46_0, true)

		if Live2dConst.GetLive2dDirty(arg_46_0.live2dData.ship:getSkinId(), arg_46_0.live2dData.ship.id, true) then
			arg_46_0:resetL2dData()
		end

		if arg_46_0._tf and isActive(arg_46_0._tf) then
			setActive(arg_46_0._tf, false)
		end

		onNextTick(function()
			setActive(arg_46_0._tf, true)
			arg_46_0:loadLive2dData()
			arg_46_0:offsetL2dPositonDelay(0.5, 5, function()
				return
			end)
			var_0_16(arg_46_0, "idle", true)
		end)
	else
		arg_46_0:setReactPos(true)
		arg_46_0:saveLive2dData()
		arg_46_0:changeIdleIndex(0)
		var_0_16(arg_46_0, "idle", true)

		arg_46_0._readlyToStop = true
	end
end

function var_0_0.loadLive2dData(arg_49_0)
	if not arg_49_0.live2dData.loadPrefs then
		return
	end

	if not SettingsConst.GetConfigSettingsActivate(SettingsConst.SaveL2dState) and not arg_49_0.live2dData.spineUseLive2d then
		if arg_49_0.drags then
			for iter_49_0 = 1, #arg_49_0.drags do
				arg_49_0.drags[iter_49_0]:clearData()
				arg_49_0.drags[iter_49_0]:loadL2dFinal()
			end
		end

		arg_49_0:changeIdleIndex(0)

		arg_49_0.saveActionAbleId = nil
	else
		local var_49_0, var_49_1 = Live2dConst.GetL2dSaveData(arg_49_0.live2dData:GetShipSkinConfig().id, arg_49_0.live2dData.ship.id)
		local var_49_2 = Live2dConst.GetDragActionIndex(var_49_1, arg_49_0.live2dData:GetShipSkinConfig().id, arg_49_0.live2dData.ship.id) or 1

		if var_49_0 then
			arg_49_0:changeIdleIndex(var_49_0)
		end

		arg_49_0.saveActionAbleId = var_49_1

		if var_49_1 and var_49_1 > 0 then
			if pg.ship_l2d[var_49_1] then
				local var_49_3 = pg.ship_l2d[var_49_1].action_trigger_active

				if var_49_0 and var_49_3.idle_enable and #var_49_3.idle_enable > 0 then
					for iter_49_1, iter_49_2 in ipairs(var_49_3.idle_enable) do
						if iter_49_2[1] == var_49_0 then
							arg_49_0:setEnableActions(iter_49_2[2])
						end
					end
				elseif var_49_2 and var_49_2 >= 1 and var_49_3.active_list then
					arg_49_0:setEnableActions(var_49_3.active_list[var_49_2].enable and var_49_3.active_list[var_49_2].enable or {})
				else
					arg_49_0:setEnableActions(var_49_3.enable and var_49_3.enable or {})
				end

				if var_49_0 and var_49_3.idle_ignore and #var_49_3.idle_ignore > 0 then
					for iter_49_3, iter_49_4 in ipairs(var_49_3.idle_ignore) do
						if iter_49_4[1] == var_49_0 then
							arg_49_0:setIgnoreActions(iter_49_4[2])
						end
					end
				elseif var_49_2 and var_49_2 >= 1 and var_49_3.active_list then
					arg_49_0:setIgnoreActions(var_49_3.active_list[var_49_2].ignore and var_49_3.active_list[var_49_2].ignore or {})
				else
					arg_49_0:setIgnoreActions(var_49_3.ignore and var_49_3.ignore or {})
				end
			end
		else
			arg_49_0:setEnableActions({})
			arg_49_0:setIgnoreActions({})
		end

		if arg_49_0.drags then
			for iter_49_5 = 1, #arg_49_0.drags do
				arg_49_0.drags[iter_49_5]:loadData()
				arg_49_0.drags[iter_49_5]:loadL2dFinal()
			end
		end
	end
end

function var_0_0.saveLive2dData(arg_50_0)
	if arg_50_0.STATE_INITED ~= arg_50_0.state then
		return
	end

	if not arg_50_0.live2dData.loadPrefs then
		return
	end

	if not SettingsConst.GetConfigSettingsActivate(SettingsConst.SaveL2dState) and not arg_50_0.live2dData.spineUseLive2d then
		return
	end

	local var_50_0 = arg_50_0.live2dData.skinId

	if arg_50_0.idleIndex then
		Live2dConst.SaveL2dIdle(var_50_0, arg_50_0.live2dData.ship.id, arg_50_0.idleIndex)
	end

	if arg_50_0.saveActionAbleId then
		if arg_50_0.idleIndex == 0 then
			Live2dConst.SaveL2dAction(var_50_0, arg_50_0.live2dData.ship.id, 0)
		else
			Live2dConst.SaveL2dAction(var_50_0, arg_50_0.live2dData.ship.id, arg_50_0.saveActionAbleId)
		end
	end

	if arg_50_0.drags then
		for iter_50_0 = 1, #arg_50_0.drags do
			arg_50_0.drags[iter_50_0]:saveData()
		end
	end

	if arg_50_0.liveCom then
		local var_50_1 = arg_50_0.liveCom:GetCubismParameter("ParamBGM_loop")

		if var_50_1 then
			Live2dConst.SaveL2dBgmVolume(var_50_0, var_50_1.Value)
		end
	end
end

function var_0_0.changeActionIdle(arg_51_0)
	local var_51_0 = var_0_3.idleActions[math.ceil(math.random(#var_0_3.idleActions))]

	var_0_16(arg_51_0, "idle", true)
end

function var_0_0.enablePlayAction(arg_52_0, arg_52_1)
	return var_0_15(arg_52_0, arg_52_1)
end

function var_0_0.IgonreReactPos(arg_53_0, arg_53_1)
	arg_53_0.lockReact = arg_53_1

	arg_53_0:setReactPos(arg_53_1)
end

function var_0_0.setReactPos(arg_54_0, arg_54_1)
	if arg_54_0.liveCom then
		if arg_54_0.lockReact then
			if arg_54_0.ignoreReact == arg_54_0.lockReact then
				return
			end

			arg_54_1 = arg_54_0.lockReact
		end

		arg_54_0.ignoreReact = arg_54_1

		arg_54_0.liveCom:IgonreReactPos(arg_54_1)

		if arg_54_1 then
			arg_54_0.liveCom.inDrag = false
		end

		arg_54_0.liveCom.reactPos = Vector3(0, 0, 0)

		arg_54_0:updateDragsSateData()
	end
end

function var_0_0.l2dCharEnable(arg_55_0, arg_55_1)
	arg_55_0._l2dCharEnable = arg_55_1
end

function var_0_0.getDragEnable(arg_56_0, arg_56_1)
	if arg_56_0._shopPreView and arg_56_1.shop_action == 0 then
		return false
	end

	return true
end

function var_0_0.updateShip(arg_57_0, arg_57_1)
	if arg_57_1 and arg_57_0.live2dData and arg_57_0.live2dData.ship then
		arg_57_0.live2dData.ship = arg_57_1

		if arg_57_0.live2dData and arg_57_0.live2dData.ship and arg_57_0.live2dData.ship.propose then
			arg_57_0:changeParamaterValue("Paramring", 1)
		else
			arg_57_0:changeParamaterValue("Paramring", 0)
		end
	end
end

function var_0_0.SetLive2dPlayingCallback(arg_58_0, arg_58_1)
	arg_58_0.live2dPlayingCallback = arg_58_1
end

function var_0_0.getDragByTriggerType(arg_59_0, arg_59_1)
	for iter_59_0 = 1, #arg_59_0.drags do
		local var_59_0 = arg_59_0.drags[iter_59_0]

		if var_59_0:getActionTriggerType() == arg_59_1 then
			return var_59_0
		end
	end

	return nil
end

function var_0_0.IsLoaded(arg_60_0)
	return arg_60_0.state == var_0_0.STATE_INITED
end

function var_0_0.IsDispose(arg_61_0)
	return arg_61_0.state == var_0_0.STATE_DISPOSE
end

function var_0_0.GetTouchPart(arg_62_0)
	return arg_62_0.liveCom:GetTouchPart()
end

function var_0_0.TriggerAction(arg_63_0, arg_63_1, arg_63_2, arg_63_3, arg_63_4)
	arg_63_0:CheckStopDrag()

	local var_63_0 = var_0_16(arg_63_0, arg_63_1, arg_63_3)

	if var_63_0 then
		arg_63_0.finishActionCB = arg_63_2
		arg_63_0.animEventCB = arg_63_4
	end

	return var_63_0
end

function var_0_0.ResetL2dData(arg_64_0)
	arg_64_0:live2dActionChange(false)
	arg_64_0:setEnableActions({})
	arg_64_0:setIgnoreActions({})

	arg_64_0.ableFlag = nil
end

function var_0_0.IsPlaying(arg_65_0)
	return arg_65_0.isPlaying
end

function var_0_0.SetLive2dPlayingCallback(arg_66_0, arg_66_1)
	arg_66_0.live2dPlayingCallback = arg_66_1
end

function var_0_0.setPurchaseOffset(arg_67_0, arg_67_1)
	local var_67_0 = arg_67_0.live2dData.ship:GetSkinConfig().purchase_offset

	if not var_67_0 or #var_67_0 < 3 then
		return
	end

	if arg_67_1 then
		if var_67_0 and #var_67_0 >= 3 then
			arg_67_0._tf.localPosition = Vector3(var_67_0[1], var_67_0[2], var_67_0[3])
		end

		if var_67_0 and #var_67_0 >= 4 then
			arg_67_0._tf.localScale = Vector3(var_67_0[4], var_67_0[4], var_67_0[4])
		end
	else
		arg_67_0._tf.localScale = arg_67_0.live2dData.scale
		arg_67_0._tf.localPosition = arg_67_0.live2dData.position
	end
end

local var_0_25 = 0.2
local var_0_26 = 2
local var_0_27 = 1.2

function var_0_0.offsetL2dPositonDelay(arg_68_0, arg_68_1, arg_68_2, arg_68_3)
	arg_68_0:stopL2dOffsetTimer()

	arg_68_0._tf.localPosition = Vector3(60000, 0, 0)
	arg_68_0._animator.speed = arg_68_2

	local var_68_0 = 0
	local var_68_1 = 0
	local var_68_2 = Time.realtimeSinceStartup
	local var_68_3 = var_68_2

	arg_68_0.l2dOffsetTimer = FrameTimer.New(function()
		local var_69_0 = Time.realtimeSinceStartup
		local var_69_1 = var_69_0 - var_68_3

		var_68_3 = var_69_0
		var_68_0 = var_68_0 + Time.deltaTime

		if var_69_1 < var_0_25 then
			var_68_1 = var_68_1 + 1
		else
			var_68_1 = 0
		end

		local var_69_2 = var_68_0 >= arg_68_1 and var_68_1 >= var_0_26
		local var_69_3 = var_69_0 - var_68_2 >= arg_68_1 + var_0_27

		if not arg_68_0._tf or var_69_2 or var_69_3 then
			arg_68_0:stopL2dOffsetTimer()

			if arg_68_0._tf then
				arg_68_0:resetPosition()

				arg_68_0._animator.speed = 1
			end

			if arg_68_3 then
				arg_68_3()
			end
		end
	end, 1, -1)

	arg_68_0.l2dOffsetTimer:Start()
end

function var_0_0.stopL2dOffsetTimer(arg_70_0)
	if arg_70_0.l2dOffsetTimer then
		arg_70_0.l2dOffsetTimer:Stop()

		arg_70_0.l2dOffsetTimer = nil
	end
end

function var_0_0.resumeSpeed(arg_71_0)
	if arg_71_0._animator then
		arg_71_0._animator.speed = 1
	end
end

function var_0_0.resetL2dData(arg_72_0)
	if not arg_72_0._tf then
		return
	end

	if arg_72_0.l2dOffsetTimer then
		return
	end

	arg_72_0:offsetL2dPositonDelay(0.5, 5)
	Live2dConst.ClearLive2dSave(arg_72_0.live2dData.ship:getSkinId(), arg_72_0.live2dData.ship.id)

	if arg_72_0.changeBgmVolume then
		pg.CriMgr.GetInstance():changeBGMVolume(pg.CriMgr.GetInstance():getBGMVolume())

		arg_72_0.changeBgmVolume = nil
	end

	arg_72_0:ResetL2dData()
	arg_72_0:changeIdleIndex(0)
	arg_72_0:loadLive2dData()
	var_0_16(arg_72_0, "idle", true)
end

function var_0_0.applyActiveData(arg_73_0, arg_73_1)
	if not arg_73_1 then
		return
	end

	local var_73_0 = arg_73_1.activeData
	local var_73_1 = var_73_0.enable
	local var_73_2 = var_73_0.idle_enable
	local var_73_3 = var_73_0.idle_ignore
	local var_73_4 = var_73_0.ignore
	local var_73_5 = var_73_0.idle and var_73_0.idle or arg_73_1.idle
	local var_73_6 = var_73_0.repeatFlag
	local var_73_7

	if var_73_0.fold ~= nil then
		var_73_7 = var_73_0.fold == 1 and true or false
	end

	if var_73_1 and #var_73_1 >= 0 then
		arg_73_0:setEnableActions(var_73_1)
	elseif var_73_2 and #var_73_2 > 0 then
		for iter_73_0, iter_73_1 in ipairs(var_73_2) do
			if iter_73_1[1] == var_73_5 then
				arg_73_0:setEnableActions(iter_73_1[2])
			end
		end
	end

	if var_73_4 and #var_73_4 >= 0 then
		arg_73_0:setIgnoreActions(var_73_4)
	elseif var_73_3 and #var_73_3 > 0 then
		for iter_73_2, iter_73_3 in ipairs(var_73_3) do
			if iter_73_3[1] == var_73_5 then
				arg_73_0:setIgnoreActions(iter_73_3[2])
			end
		end
	end

	if var_73_5 and var_73_5 ~= arg_73_0.idleIndex then
		arg_73_0.saveActionAbleId = arg_73_1.id
	end

	if var_73_5 then
		local var_73_8

		if type(var_73_5) == "number" and var_73_5 >= 0 then
			var_73_8 = var_73_5
		elseif type(var_73_5) == "table" then
			local var_73_9 = {}

			for iter_73_4, iter_73_5 in ipairs(var_73_5) do
				if iter_73_5 == arg_73_0.idleIndex then
					if var_73_6 then
						table.insert(var_73_9, iter_73_5)
					end
				else
					table.insert(var_73_9, iter_73_5)
				end
			end

			var_73_8 = var_73_9[math.random(1, #var_73_9)]
		end

		if var_73_8 then
			arg_73_0:changeIdleIndex(var_73_8)
		end

		arg_73_0:saveLive2dData()
	end

	if var_73_7 ~= nil then
		arg_73_0.foldAble = true

		pg.m02:sendNotification(NewMainMediator.HIDE_PANEL, {
			flag = var_73_7,
			content = {}
		})
	end
end

function var_0_0.setIgnoreActions(arg_74_0, arg_74_1)
	arg_74_0.ignorePlayActions = arg_74_1 and arg_74_1 or {}
end

function var_0_0.setEnableActions(arg_75_0, arg_75_1)
	arg_75_0.enablePlayActions = arg_75_1 and arg_75_1 or {}
end

function var_0_0.changeIdleIndex(arg_76_0, arg_76_1, arg_76_2)
	local var_76_0 = false

	if arg_76_0.idleIndex ~= arg_76_1 then
		local var_76_1 = arg_76_0._animator:GetInteger("idle")

		if var_76_1 and var_76_1 >= 0 then
			arg_76_0._animator:SetInteger("idle", arg_76_1)

			var_76_0 = true
		end
	end

	print("live2d 待机动作设置为 = " .. arg_76_1)

	arg_76_0.idleIndex = arg_76_1

	arg_76_0:onListenerHandle(Live2DPainting.ON_ACTION_CHANGE_IDLE, {
		idle = arg_76_0.idleIndex,
		idle_change = var_76_0
	})
	arg_76_0:updateDragsSateData()

	if arg_76_2 then
		var_0_16(arg_76_0, "idle", true)
	end
end

function var_0_0.live2dActionChange(arg_77_0, arg_77_1)
	arg_77_0.isPlaying = arg_77_1

	arg_77_0:updateDragsSateData()

	if arg_77_0.live2dPlayingCallback then
		arg_77_0.live2dPlayingCallback(arg_77_1)
	end
end

function var_0_0.setPosition(arg_78_0, arg_78_1)
	arg_78_0._tf.localPosition = arg_78_1
end

function var_0_0.resetPosition(arg_79_0)
	arg_79_0._tf.localPosition = arg_79_0.live2dData.position
end

function var_0_0.updateDragsSateData(arg_80_0)
	local var_80_0 = {
		idleIndex = arg_80_0.idleIndex,
		isPlaying = arg_80_0.isPlaying,
		ignoreReact = arg_80_0.ignoreReact,
		actionName = arg_80_0.playActionName
	}

	if arg_80_0.drags then
		for iter_80_0 = 1, #arg_80_0.drags do
			arg_80_0.drags[iter_80_0]:updateStateData(var_80_0)
		end
	end
end

function var_0_0.GetLive2DStateData(arg_81_0)
	return {
		idleIndex = arg_81_0.idleIndex,
		isPlaying = arg_81_0.isPlaying,
		ignoreReact = arg_81_0.ignoreReact,
		actionName = arg_81_0.playActionName
	}
end

function var_0_0.CheckStopDrag(arg_82_0)
	local var_82_0 = arg_82_0.live2dData:GetShipSkinConfig()

	if var_82_0.l2d_ignore_drag and var_82_0.l2d_ignore_drag == 1 then
		arg_82_0.liveCom.ResponseClick = false
		arg_82_0.liveCom.inDrag = false
	end
end

function var_0_0.changeParamaterValue(arg_83_0, arg_83_1, arg_83_2)
	if arg_83_0:IsLoaded() then
		if not arg_83_1 or string.len(arg_83_1) == 0 then
			return
		end

		local var_83_0 = arg_83_0.liveCom:GetCubismParameter(arg_83_1)

		if not var_83_0 then
			return
		end

		arg_83_0.liveCom:AddParameterValue(var_83_0, arg_83_2, var_0_8[1])
	else
		if not arg_83_0.delayChangeParamater then
			arg_83_0.delayChangeParamater = {}
		end

		table.insert(arg_83_0.delayChangeParamater, {
			arg_83_1,
			arg_83_2
		})
	end
end

function var_0_0.changeDragParameter(arg_84_0, arg_84_1, arg_84_2)
	if arg_84_0:IsLoaded() and arg_84_0.drags then
		for iter_84_0 = 1, #arg_84_0.drags do
			if arg_84_0.drags[iter_84_0].parameterName and arg_84_0.drags[iter_84_0].parameterName == arg_84_1 then
				arg_84_0.drags[iter_84_0]:setTargetValue(arg_84_2)
			end
		end
	end
end

function var_0_0.GetDragBounds(arg_85_0)
	if not arg_85_0.dragRenders or #arg_85_0.dragRenders == 0 then
		arg_85_0.dragRenders = {}
		arg_85_0.dragableNames = {}

		if arg_85_0.drags then
			for iter_85_0 = 1, #arg_85_0.drags do
				local var_85_0 = arg_85_0.drags[iter_85_0].drawAbleName

				if var_85_0 and var_85_0 ~= "" and not table.contains(arg_85_0.dragableNames, var_85_0) then
					local var_85_1 = arg_85_0.liveCom:GetDrawablePart(var_85_0)

					if var_85_1 then
						arg_85_0.drags[iter_85_0]:IsTouchAble()

						local var_85_2 = GetComponent(var_85_1, typeof(MeshRenderer))

						table.insert(arg_85_0.dragRenders, var_85_2)
						table.insert(arg_85_0.dragableNames, var_85_0)
					end
				end
			end
		end
	end

	return arg_85_0.dragRenders
end

function var_0_0.GetLive2dTransform(arg_86_0)
	return arg_86_0._tf
end

function var_0_0.setSortingLayer(arg_87_0, arg_87_1)
	if arg_87_0.state == var_0_0.STATE_DISPOSE then
		return
	end

	arg_87_1 = arg_87_1 or LayerWeightConst.L2D_DEFAULT_LAYER

	arg_87_0:updateL2dSortMode()

	arg_87_0._go:GetComponent(typeof(CubismRenderController)).SortingOrder = LayerWeightConst.L2D_DEFAULT_LAYER
end

function var_0_0.updateL2dSortMode(arg_88_0)
	arg_88_0._go:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontOrder
end

function var_0_0.setSortingModeFrontZ(arg_89_0)
	arg_89_0._go:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontZ
end

function var_0_0.Dispose(arg_90_0)
	if arg_90_0.state == var_0_0.STATE_DISPOSE then
		return
	end

	print("live2D Dispose name = " .. arg_90_0.live2dData:GetShipName())

	arg_90_0._isDispose = true

	if table.contains(ChangeSkinLink.L2D_SAVE_TEMPLATE_DISPOSE, arg_90_0.live2dData.skinId) then
		local var_90_0 = arg_90_0:getParameterDic()

		if arg_90_0.live2dData.ship and arg_90_0.live2dData.ship.id and arg_90_0.live2dData.ship.id > 0 then
			ChangeSkinLink.L2D_PARAMETER_DIC[arg_90_0.live2dData.ship.id] = var_90_0
		end
	end

	if arg_90_0.state == var_0_0.STATE_INITED then
		arg_90_0.liveCom.FinishAction = nil
		arg_90_0.liveCom.EventAction = nil

		arg_90_0.liveCom:SetMouseInputActions(nil, nil)
	end

	if arg_90_0.dftCom then
		arg_90_0.dftCom:SetCommonEvent(nil)
	end

	pg.CriMgr.GetInstance():DisposePaintingBgm()
	arg_90_0:unloadCueSheet()
	arg_90_0:stopL2dOffsetTimer()
	var_0_12(arg_90_0)

	if arg_90_0.changeBgmVolume then
		pg.CriMgr.GetInstance():changeBGMVolume(pg.CriMgr.GetInstance():getBGMVolume())
	end

	arg_90_0:saveLive2dData()

	arg_90_0._readlyToStop = false

	if arg_90_0._go and arg_90_0.state == var_0_0.STATE_INITED then
		arg_90_0:clearMaskTexture(arg_90_0._go)

		arg_90_0.modelName = nil
		arg_90_0._go = nil
	end

	if arg_90_0.live2dRequestId then
		pg.Live2DMgr.GetInstance():StopLoadingLive2d(arg_90_0.live2dRequestId)

		arg_90_0.live2dRequestId = nil
	end

	if arg_90_0.drags then
		for iter_90_0 = 1, #arg_90_0.drags do
			arg_90_0.drags[iter_90_0]:dispose()
		end

		arg_90_0.drags = {}
	end

	if arg_90_0.live2dData and arg_90_0.live2dData.gyro == 1 then
		Input.gyro.enabled = false
	end

	if arg_90_0.live2dData then
		arg_90_0.live2dData:Clear()

		arg_90_0.live2dData = nil
	end

	if arg_90_0.timer then
		arg_90_0.timer:Stop()

		arg_90_0.timer = nil
	end

	arg_90_0.live2dPlayingCallback = nil
	arg_90_0.state = var_0_0.STATE_DISPOSE
end

function var_0_0.clearMaskTexture(arg_91_0, arg_91_1)
	if not arg_91_1 then
		return
	end

	local var_91_0 = GetComponent(arg_91_1, "CubismMaskController")

	if var_91_0 then
		local var_91_1 = var_91_0.MaskTexture

		if var_91_1 then
			local var_91_2 = var_91_1.RenderTextures

			for iter_91_0 = 0, var_91_2.Length - 1 do
				var_91_2[iter_91_0]:Release()
			end
		end
	end
end

function var_0_0.settempOffsetPosTime(arg_92_0, arg_92_1)
	arg_92_0.tempOffsetPosTime = arg_92_1
end

function var_0_0.getParameterDic(arg_93_0)
	local var_93_0 = {}

	if arg_93_0.drags and #arg_93_0.drags > 0 then
		for iter_93_0, iter_93_1 in ipairs(arg_93_0.drags) do
			local var_93_1 = iter_93_1:getParameterName()
			local var_93_2 = iter_93_1:getParameter()

			if var_93_1 and #var_93_1 > 0 and var_93_2 then
				var_93_0[var_93_1] = var_93_2
			end
		end
	end

	return var_93_0
end

function var_0_0.unloadCueSheet(arg_94_0)
	if not arg_94_0.loadSheets then
		return
	end

	for iter_94_0, iter_94_1 in ipairs(arg_94_0.loadSheets) do
		pg.CriMgr.GetInstance():UnloadCueSheet(iter_94_1)
	end

	arg_94_0.loadSheets = {}
end

function var_0_0.playL2dVoice(arg_95_0, arg_95_1, arg_95_2, arg_95_3)
	if not table.contains(arg_95_0.loadSheets, arg_95_1) then
		table.insert(arg_95_0.loadSheets, arg_95_1)
	end

	pg.CriMgr.GetInstance():playCueSheetVoice(arg_95_1, arg_95_2, arg_95_3, function(arg_96_0)
		if arg_96_0 then
			print("播放的语音长度为 = " .. arg_96_0:GetLength())
			table.insert(arg_95_0.playingSheetInfo, arg_96_0)
		end
	end)
end

function var_0_0.UpdateAtomSource(arg_97_0)
	arg_97_0.updateAtom = true
end

function var_0_0.AtomSouceFresh(arg_98_0)
	local var_98_0 = pg.CriMgr.GetInstance():getAtomSource(pg.CriMgr.C_VOICE)
	local var_98_1 = arg_98_0._go:GetComponent("CubismCriSrcMouthInput").Analyzer

	var_98_0:AttachToAnalyzer(var_98_1)

	if arg_98_0.updateAtom then
		arg_98_0.updateAtom = false
	end
end

function var_0_0.SetL2dSortingLayer(arg_99_0, arg_99_1)
	var_0_0.UpdateL2dSortMode(arg_99_0)

	arg_99_0:GetComponent(typeof(CubismRenderController)).SortingOrder = arg_99_1
end

function var_0_0.UpdateL2dSortMode(arg_100_0)
	arg_100_0:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontOrder
end

function var_0_0.SetSortingModeFrontZ(arg_101_0)
	arg_101_0:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontZ
end

return var_0_0
