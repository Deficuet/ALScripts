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
	local var_8_0 = arg_8_0.live2dData:GetShipSkinConfig().l2d_para_range

	if var_8_0 ~= nil and type(var_8_0) == "table" then
		for iter_8_0, iter_8_1 in pairs(var_8_0) do
			arg_8_0.liveCom:SetParaRange(iter_8_0, iter_8_1)
		end
	end
end

local function var_0_11(arg_9_0)
	return not arg_9_0._readlyToStop
end

local function var_0_12(arg_10_0, arg_10_1)
	if not arg_10_1 or arg_10_1 == "" then
		return false
	end

	if arg_10_1 == "idle" then
		return true
	end

	if (arg_10_1 == "change_in" or arg_10_1 == "change_out") and arg_10_0.idleIndex ~= 0 then
		return false
	end

	if arg_10_0.drags then
		for iter_10_0, iter_10_1 in ipairs(arg_10_0.drags) do
			if iter_10_1:getExtendAction() then
				local var_10_0, var_10_1 = iter_10_1:checkActionInExtendFlag(arg_10_1)

				if var_10_0 then
					return false
				elseif var_10_1 then
					return true
				end
			end
		end
	end

	if arg_10_0.enablePlayActions and #arg_10_0.enablePlayActions > 0 and not table.contains(arg_10_0.enablePlayActions, arg_10_1) then
		print(tostring(arg_10_1) .. "不在白名单中,不播放该动作")

		return false
	end

	if arg_10_0.ignorePlayActions and #arg_10_0.ignorePlayActions > 0 and table.contains(arg_10_0.ignorePlayActions, arg_10_1) then
		print(tostring(arg_10_1) .. "在黑名单中，不播放该动作")

		return false
	end

	if not var_0_11(arg_10_0) then
		return false
	end

	return true
end

local function var_0_13(arg_11_0, arg_11_1, arg_11_2)
	if not var_0_12(arg_11_0, arg_11_1) then
		return false
	end

	if arg_11_0.updateAtom then
		arg_11_0:AtomSouceFresh()
	end

	if arg_11_0.animationClipNames then
		local var_11_0 = arg_11_0:checkActionExist(arg_11_1)

		if (not var_11_0 or var_11_0 == false) and string.find(arg_11_1, "main_") then
			arg_11_1 = "main_3"
		end
	end

	if not arg_11_0.isPlaying or arg_11_2 then
		local var_11_1 = var_0_3.action2Id[arg_11_1]

		if var_11_1 then
			arg_11_0.playActionName = arg_11_1

			if HXSet.isHx() and arg_11_0:checkActionExist(arg_11_1 .. "_hx") then
				var_11_1 = var_11_1 + 1000
			elseif HXSet.isHx() and arg_11_0._shopPreView and arg_11_0:checkActionExist(arg_11_1 .. "_shophx") then
				var_11_1 = var_11_1 + 2000
			end

			arg_11_0.liveCom:SetAction(var_11_1)

			if arg_11_1 == "idle" then
				arg_11_0:live2dActionChange(false)
			else
				if arg_11_0._animator.speed ~= 1 then
					arg_11_0:resumeSpeed()
				end

				arg_11_0:live2dActionChange(true)
			end

			return true
		else
			print(tostring(arg_11_1) .. " action is not exist")
		end
	end

	return false
end

local function var_0_14(arg_12_0, arg_12_1)
	arg_12_0.liveCom:SetCenterPart("Drawables/TouchHead", Vector3.zero)

	arg_12_0.liveCom.DampingTime = 0.3
end

local function var_0_15(arg_13_0, arg_13_1, arg_13_2)
	if table.contains(Live2DPainting.NOTICE_ACTION_LIST, arg_13_1) then
		arg_13_0:onListenerHandle(arg_13_1, arg_13_2)
	end
end

local function var_0_16(arg_14_0, arg_14_1, arg_14_2)
	if arg_14_1 == Live2DPainting.EVENT_ACTION_APPLY then
		local var_14_0 = arg_14_2.id
		local var_14_1 = arg_14_2.action
		local var_14_2 = arg_14_2.callback
		local var_14_3 = arg_14_2.finishCall
		local var_14_4 = arg_14_2.activeData
		local var_14_5 = arg_14_2.focus
		local var_14_6 = arg_14_2.react
		local var_14_7 = var_14_4.idle_focus
		local var_14_8 = var_0_11(arg_14_0)
		local var_14_9
		local var_14_10 = false

		if not var_14_1 or var_14_1 == "" then
			var_14_10 = true
		end

		if var_14_8 then
			if var_14_6 ~= nil then
				arg_14_0:setReactPos(tobool(var_14_6))
			end

			if var_14_7 and var_14_7 == 1 and (not var_14_1 or var_14_1 == "") then
				var_14_1 = "idle"

				arg_14_0:changeIdleIndex(var_14_4.idle and var_14_4.idle or 0)
			end

			var_14_9 = var_0_13(arg_14_0, var_14_1, var_14_5 or false)

			if var_14_9 then
				print("id = " .. var_14_0 .. " 触发成功")
				arg_14_0:onListenerHandle(Live2DPainting.ON_ACTION_PLAY, {
					action = var_14_1
				})
				arg_14_0:applyActiveData(arg_14_2)
			elseif var_14_10 then
				print("id = " .. var_14_0 .. " 空触发成功")
				arg_14_0:applyActiveData(arg_14_2)
			end

			if var_14_7 and var_14_7 == 1 then
				arg_14_0:live2dActionChange(false)
			elseif var_14_1 == "idle" then
				arg_14_0:live2dActionChange(false)
			end
		end

		if var_14_2 then
			var_14_2(var_14_9)
		end
	elseif arg_14_1 == Live2DPainting.EVENT_ACTION_ABLE then
		if arg_14_0.ableFlag ~= arg_14_2.ableFlag then
			arg_14_0.ableFlag = arg_14_2.ableFlag

			if arg_14_2.ableFlag then
				arg_14_0.tempEnable = arg_14_0.enablePlayActions

				arg_14_0:setEnableActions({
					"none action apply"
				})
			else
				arg_14_0:setEnableActions(arg_14_0.tempEnable or {})
			end
		end

		if arg_14_2.callback then
			arg_14_2.callback()
		end
	elseif arg_14_1 == Live2DPainting.EVENT_ADD_PARAMETER_COM then
		arg_14_0.liveCom:AddParameterValue(arg_14_2.com, arg_14_2.start, var_0_8[arg_14_2.mode])
	elseif arg_14_1 == Live2DPainting.EVENT_REMOVE_PARAMETER_COM then
		arg_14_0.liveCom:removeParameterValue(arg_14_2.com)
	elseif arg_14_1 == Live2DPainting.EVENT_CHANGE_IDLE_INDEX then
		arg_14_0:applyActiveData(arg_14_2)
	elseif arg_14_1 == Live2DPainting.EVENT_GET_PARAMETER then
		local var_14_11 = 0
		local var_14_12 = arg_14_0.liveCom:GetCubismParameter(arg_14_2.name)

		if var_14_12 then
			var_14_11 = var_14_12.Value
		end

		if arg_14_2.callback then
			arg_14_2.callback(var_14_11)
		end
	elseif arg_14_1 == Live2DPainting.EVENT_GET_WORLD_POSITION then
		local var_14_13 = arg_14_0._tf:TransformPoint(Vector3(arg_14_2.pos[1], arg_14_2.pos[2], arg_14_2.pos[3]))

		if arg_14_2.callback then
			arg_14_2.callback(var_14_13)
		end
	elseif arg_14_1 == Live2DPainting.EVENT_GET_DRAG_PARAMETER then
		local var_14_14 = 0

		for iter_14_0, iter_14_1 in ipairs(arg_14_0.drags) do
			if iter_14_1.parameterName == arg_14_2.name then
				var_14_14 = iter_14_1.parameterValue
			end
		end

		if arg_14_2.callback then
			arg_14_2.callback(var_14_14)
		end
	elseif arg_14_1 == Live2DPainting.EVENT_GAME_XIAQI then
		if arg_14_0.xiaqiLimitTime and Time.realtimeSinceStartup - arg_14_0.xiaqiLimitTime <= 1 then
			return
		end

		arg_14_0.xiaqiLimitTime = Time.realtimeSinceStartup

		if Live2DExtend.CheckXiaQiFirst(arg_14_0) and arg_14_2.parameter_value == 0 and arg_14_2.callback then
			arg_14_2.callback({
				target = 1
			})
		end

		local var_14_15, var_14_16 = Live2DExtend.CheckXiaQiFinish(arg_14_0)

		if var_14_15 then
			onDelayTick(function()
				arg_14_0:setDragCommonData(var_0_0.COMMON_XIAQI_RESULT, var_14_16)
			end, 0.5)

			return
		end

		if Live2DExtend.CheckXiaQiLast(arg_14_0) then
			local var_14_17 = Live2DExtend.GetXiaQiLastDrag(arg_14_0)

			if var_14_17 then
				var_14_17:setTargetValueDelay(-1, 0.2)
			end
		end

		local var_14_18, var_14_19 = Live2DExtend.CheckXiaQiFinish(arg_14_0)

		if var_14_18 then
			onDelayTick(function()
				arg_14_0:setDragCommonData(var_0_0.COMMON_XIAQI_RESULT, var_14_19)
			end, 0.5)

			return
		end
	end
end

function var_0_0.setDragCommonData(arg_17_0, arg_17_1, arg_17_2)
	arg_17_0.dragCommonData[arg_17_1] = arg_17_2
end

local function var_0_17(arg_18_0, arg_18_1)
	if not arg_18_0._l2dCharEnable then
		return
	end

	if arg_18_0._readlyToStop and not arg_18_1 then
		return
	end

	arg_18_0._listenerParametersValue = {}

	if arg_18_0._listenerStepIndex and arg_18_0._listenerStepIndex == 0 then
		arg_18_0._listenerStepIndex = 3

		for iter_18_0, iter_18_1 in ipairs(arg_18_0._listenerParameters) do
			arg_18_0._listenerParametersValue[iter_18_1.name] = iter_18_1.Value
		end
	else
		arg_18_0._listenerStepIndex = arg_18_0._listenerStepIndex - 1
	end

	local var_18_0 = false
	local var_18_1 = arg_18_0.liveCom.reactPos
	local var_18_2 = arg_18_0._animator:GetCurrentAnimatorStateInfo(0)
	local var_18_3 = {
		reactPos = var_18_1,
		normalTime = var_18_2.normalizedTime,
		stateInfo = var_18_2
	}

	for iter_18_2 = 1, #arg_18_0.drags do
		arg_18_0.drags[iter_18_2]:stepParameter(var_18_3)

		local var_18_4 = arg_18_0.drags[iter_18_2]:getParameToTargetFlag()
		local var_18_5 = arg_18_0.drags[iter_18_2]:getActive()

		if (var_18_4 or var_18_5) and arg_18_0.drags[iter_18_2]:getIgnoreReact() then
			var_18_0 = true
		elseif arg_18_0.drags[iter_18_2]:getReactCondition() then
			var_18_0 = true
		end

		local var_18_6 = arg_18_0.drags[iter_18_2]:getParameter()
		local var_18_7 = arg_18_0.drags[iter_18_2]:getParameterUpdateFlag()

		if var_18_6 and var_18_7 then
			local var_18_8 = arg_18_0.drags[iter_18_2]:getParameterCom()

			if var_18_8 then
				arg_18_0.liveCom:ChangeParameterData(var_18_8, var_18_6)
			end
		end

		local var_18_9 = arg_18_0.drags[iter_18_2]:getRelationParameterList()

		for iter_18_3, iter_18_4 in ipairs(var_18_9) do
			if iter_18_4.enable then
				arg_18_0.liveCom:ChangeParameterData(iter_18_4.com, iter_18_4.value)
			end
		end

		if arg_18_0.drags[iter_18_2].parameterName == "ParamBGM_loop" then
			local var_18_10 = arg_18_0.drags[iter_18_2]:getParameterTarget()

			pg.CriMgr.GetInstance():ChangePaintingBgmVolume(var_18_10)
		end
	end

	if var_18_0 == arg_18_0.ignoreReact or not var_18_0 and (arg_18_0.mouseInputDown or arg_18_0.isPlaying) then
		-- block empty
	else
		arg_18_0:setReactPos(var_18_0)
	end
end

local function var_0_18(arg_19_0)
	local var_19_0 = {}
	local var_19_1 = arg_19_0.cubismModelCom.Parameters:ToTable()

	for iter_19_0, iter_19_1 in ipairs(var_19_1) do
		local var_19_2 = iter_19_1.name

		if var_19_0[var_19_2] == nil then
			var_19_0[var_19_2] = iter_19_1
		end
	end

	return var_19_0
end

local function var_0_19(arg_20_0, arg_20_1, arg_20_2, arg_20_3, arg_20_4)
	local var_20_0 = arg_20_1[arg_20_2]

	if var_20_0 then
		arg_20_0.liveCom:AddParameterValue(var_20_0, arg_20_3, arg_20_4)
	end
end

local function var_0_20(arg_21_0)
	arg_21_0.drags = {}
	arg_21_0.dragParts = {}
	arg_21_0.dragCommonData = {}

	for iter_21_0 = 1, #var_0_3.assistantTouchParts do
		table.insert(arg_21_0.dragParts, var_0_3.assistantTouchParts[iter_21_0])
	end

	arg_21_0._l2dCharEnable = true
	arg_21_0._shopPreView = arg_21_0.live2dData.shopPreView
	arg_21_0._listenerParameters = {}
	arg_21_0._listenerStepIndex = 0

	local var_21_0 = var_0_18(arg_21_0)
	local var_21_1 = "live2D初始化id列表："

	for iter_21_1, iter_21_2 in ipairs(arg_21_0.live2dData.shipL2dId) do
		local var_21_2 = pg.ship_l2d[iter_21_2]

		if var_21_2 and arg_21_0:getDragEnable(var_21_2) then
			var_21_1 = var_21_1 .. var_21_2.id .. ","

			local var_21_3 = Live2dDrag.New(var_21_2, arg_21_0.live2dData, arg_21_0.dragCommonData)
			local var_21_4 = var_21_0[var_21_2.parameter]

			var_21_3:setParameterCom(var_21_4)
			var_21_3:setEventCallback(function(arg_22_0, arg_22_1)
				var_0_16(arg_21_0, arg_22_0, arg_22_1)
				var_0_15(arg_21_0, arg_22_0, arg_22_1)
			end)
			var_0_19(arg_21_0, var_21_0, var_21_3.parameterName, var_21_3.startValue, var_0_8[var_21_3.mode])

			if var_21_2.relation_parameter and var_21_2.relation_parameter.list then
				local var_21_5 = var_21_2.relation_parameter.list

				for iter_21_3, iter_21_4 in ipairs(var_21_5) do
					local var_21_6 = var_21_0[iter_21_4.name]

					if var_21_6 then
						var_21_3:addRelationComData(var_21_6, iter_21_4)

						local var_21_7 = iter_21_4.mode or var_21_2.mode

						arg_21_0.liveCom:AddParameterValue(var_21_6, iter_21_4.start or var_21_3.startValue or 0, var_0_8[var_21_7])
					end
				end
			end

			table.insert(arg_21_0.drags, var_21_3)

			if not table.contains(arg_21_0._listenerParameters, var_21_4) then
				table.insert(arg_21_0._listenerParameters, var_21_4)
			end

			if var_21_3.drawAbleName and var_21_3.drawAbleName ~= "" and not table.contains(arg_21_0.dragParts, var_21_3.drawAbleName) then
				table.insert(arg_21_0.dragParts, var_21_3.drawAbleName)
			end
		end
	end

	arg_21_0.liveCom:SetDragParts(arg_21_0.dragParts)

	arg_21_0.eventTrigger = GetOrAddComponent(arg_21_0.liveCom.transform.parent, typeof(EventTriggerListener))

	arg_21_0.eventTrigger:AddPointDownFunc(function(arg_23_0, arg_23_1)
		if arg_21_0.useEventTriggerFlag then
			arg_21_0:onPointDown(arg_23_1)
		end
	end)
	arg_21_0.eventTrigger:AddPointUpFunc(function(arg_24_0, arg_24_1)
		if arg_21_0.useEventTriggerFlag then
			arg_21_0:onPointUp(arg_24_1)
		end
	end)
	arg_21_0.eventTrigger:AddDragFunc(function(arg_25_0, arg_25_1)
		if arg_21_0.useEventTriggerFlag then
			arg_21_0:onPointDrag(arg_25_1)
		end
	end)
	arg_21_0.liveCom:SetMouseInputActions(System.Action(function()
		if not arg_21_0.useEventTriggerFlag then
			arg_21_0:onPointDown()
		end
	end), System.Action(function()
		if not arg_21_0.useEventTriggerFlag then
			arg_21_0:onPointUp()
		end
	end))

	arg_21_0.paraRanges = arg_21_0.liveCom.paraRanges
	arg_21_0.destinations = arg_21_0.liveCom.Destinations:ToTable()
end

function var_0_0.checkActionExist(arg_28_0, arg_28_1)
	return (table.indexof(arg_28_0.animationClipNames, arg_28_1))
end

function var_0_0.checkActionProfile(arg_29_0, arg_29_1)
	local var_29_0 = table.indexof(arg_29_0.animationClipNames, arg_29_1)

	if (not var_29_0 or var_29_0 == false) and string.find(arg_29_1, "main_") then
		return true
	end

	return var_29_0
end

function var_0_0.onListenerHandle(arg_30_0, arg_30_1, arg_30_2)
	if not arg_30_0.drags or #arg_30_0.drags == 0 then
		return
	end

	for iter_30_0 = 1, #arg_30_0.drags do
		arg_30_0.drags[iter_30_0]:onListenerEvent(arg_30_1, arg_30_2)
	end
end

function var_0_0.onPointDown(arg_31_0, arg_31_1)
	if not arg_31_0._l2dCharEnable then
		return
	end

	arg_31_0.mouseInputDown = true

	if #arg_31_0.drags > 0 and arg_31_0.liveCom:GetDragPart() > 0 then
		local var_31_0 = arg_31_0.liveCom:GetDragPart()
		local var_31_1 = arg_31_0.dragParts[var_31_0]

		if var_31_0 > 0 and var_31_1 then
			for iter_31_0, iter_31_1 in ipairs(arg_31_0.drags) do
				if iter_31_1.drawAbleName == var_31_1 then
					iter_31_1:startDrag(arg_31_1)
				end
			end
		end
	end
end

function var_0_0.onPointUp(arg_32_0, arg_32_1)
	if not arg_32_0._l2dCharEnable then
		return
	end

	arg_32_0.mouseInputDown = false

	if arg_32_0.drags and #arg_32_0.drags > 0 then
		local var_32_0 = arg_32_0.liveCom:GetDragPart()

		if var_32_0 > 0 then
			local var_32_1 = arg_32_0.dragParts[var_32_0]
		end

		for iter_32_0 = 1, #arg_32_0.drags do
			arg_32_0.drags[iter_32_0]:stopDrag(arg_32_1)
		end
	end
end

function var_0_0.onPointDrag(arg_33_0, arg_33_1)
	if not arg_33_0._l2dCharEnable then
		return
	end

	if arg_33_0.drags and #arg_33_0.drags > 0 then
		for iter_33_0 = 1, #arg_33_0.drags do
			arg_33_0.drags[iter_33_0]:onDrag(arg_33_1)
		end
	end
end

function var_0_0.changeTriggerFlag(arg_34_0, arg_34_1)
	arg_34_0.useEventTriggerFlag = arg_34_1
end

local function var_0_21(arg_35_0, arg_35_1)
	arg_35_0._go = arg_35_1
	arg_35_0._tf = tf(arg_35_1)

	HotfixHelper.SetLayerRecursively(arg_35_0._go, LayerMask.NameToLayer("UI"))
	arg_35_0._tf:SetParent(arg_35_0.live2dData.parent, true)

	arg_35_0._tf.localScale = arg_35_0.live2dData.scale
	arg_35_0._tf.localPosition = arg_35_0.live2dData.position
	arg_35_0.liveCom = arg_35_1:GetComponent(typeof(Live2dChar))
	arg_35_0._animator = arg_35_1:GetComponent(typeof(Animator))
	arg_35_0.cubismModelCom = arg_35_1:GetComponent(typeof(CubismModel))
	arg_35_0.loadSheets = {}
	arg_35_0.playingSheetInfo = {}
	arg_35_0.animationClipNames = {}

	if arg_35_0._animator and arg_35_0._animator.runtimeAnimatorController then
		local var_35_0 = arg_35_0._animator.runtimeAnimatorController.animationClips:ToTable()

		for iter_35_0, iter_35_1 in ipairs(var_35_0) do
			table.insert(arg_35_0.animationClipNames, iter_35_1.name)
		end
	end

	arg_35_0.liveCom:SetReactMotions(var_0_3.idleActions)

	function arg_35_0.liveCom.FinishAction(arg_36_0)
		arg_35_0:live2dActionChange(false)

		if arg_35_0.finishActionCB then
			arg_35_0.finishActionCB()

			arg_35_0.finishActionCB = nil
		end

		arg_35_0:changeActionIdle()

		if arg_35_0.foldAble then
			pg.m02:sendNotification(NewMainMediator.HIDE_PANEL, {
				flag = false,
				content = {}
			})
		end
	end

	function arg_35_0.liveCom.EventAction(arg_37_0)
		if arg_35_0.animEventCB then
			arg_35_0.animEventCB(arg_37_0)

			arg_35_0.animEventCB = nil
		end
	end

	arg_35_0.dftCom = GetOrAddComponent(arg_35_0._tf, typeof(DftAniEvent))

	arg_35_0.dftCom:SetCommonEvent(function(arg_38_0)
		local var_38_0 = string.split(arg_38_0.stringParameter, "_")

		if table.contains(var_0_1, var_38_0[1]) then
			local var_38_1 = var_0_2[var_38_0[1]]
			local var_38_2 = arg_35_0.live2dData.ship:getSkinId()
			local var_38_3
			local var_38_4
			local var_38_5 = false
			local var_38_6 = 100
			local var_38_7 = not tobool(var_38_1.cv_voice)
			local var_38_8 = var_38_1.change_volume and var_38_1.change_volume or false

			if var_38_1.cv_voice then
				var_38_3 = pg.CriMgr.GetCVBankName(ShipWordHelper.RawGetCVKey(var_38_2))

				local var_38_9 = pg.ship_skin_template[var_38_2].group_index

				var_38_4 = "vocal_" .. var_38_0[2] .. "_" .. var_38_9
			elseif var_38_1.bgm then
				var_38_3 = var_38_1.sheet_name
				var_38_4 = "skin-" .. pg.ship_skin_template[var_38_2].ship_group .. "_" .. var_38_0[2]
				var_38_6 = var_38_0[3] and tonumber(var_38_0[3]) / 100 or 1
			else
				var_38_3 = var_38_1.sheet_name
				var_38_5 = var_38_1.loop
				var_38_4 = var_38_2 .. "_" .. var_38_0[2]
			end

			if var_38_3 and var_38_3 ~= "" and var_38_4 and var_38_4 ~= "" then
				if var_38_1.bgm then
					local var_38_10 = arg_35_0.liveCom:GetCubismParameter("ParamBGM_loop")
					local var_38_11 = var_38_10 and var_38_10.Value or 1

					pg.CriMgr.GetInstance():PlayPaintingBgm(var_38_3, var_38_4, var_38_5, var_38_6, var_38_11)
				else
					arg_35_0:playL2dVoice(var_38_3, var_38_4, var_38_7)
				end
			end

			if var_38_8 then
				local var_38_12 = tonumber(var_38_0[2]) / 100

				if var_38_12 and var_38_12 >= 0 then
					local var_38_13 = var_38_12 * pg.CriMgr.GetInstance():getBGMVolume()

					pg.CriMgr.GetInstance():changeBGMVolume(var_38_13)

					arg_35_0.changeBgmVolume = true
				end
			end
		end
	end)
	arg_35_0.liveCom:SetTouchParts(var_0_3.assistantTouchParts)

	if not arg_35_0._physics then
		arg_35_0._physics = GetComponent(arg_35_0._tf, "CubismPhysicsController")
	end

	if arg_35_0._physics then
		arg_35_0._physics.enabled = false
		arg_35_0._physics.enabled = true
	end

	if arg_35_0.live2dData.l2dDragRate and #arg_35_0.live2dData.l2dDragRate > 0 then
		arg_35_0.liveCom.DragRateX = arg_35_0.live2dData.l2dDragRate[1] * var_0_4
		arg_35_0.liveCom.DragRateY = arg_35_0.live2dData.l2dDragRate[2] * var_0_5
		arg_35_0.liveCom.DampingTime = arg_35_0.live2dData.l2dDragRate[3] * var_0_6
	end

	var_0_9(arg_35_0)
	var_0_10(arg_35_0)
	var_0_14(arg_35_0)
	arg_35_0:setEnableActions({})
	arg_35_0:setIgnoreActions({})
	arg_35_0:changeIdleIndex(0)

	if arg_35_0.live2dData.shipL2dId and #arg_35_0.live2dData.shipL2dId > 0 then
		var_0_20(arg_35_0)
		arg_35_0:loadLive2dData()

		arg_35_0.timer = Timer.New(function()
			var_0_17(arg_35_0)
		end, 0.03333333333333333, -1)

		arg_35_0.timer:Start()
		var_0_17(arg_35_0)
	end

	arg_35_0.state = var_0_0.STATE_INITED

	if arg_35_0.live2dData and arg_35_0.live2dData.ship and arg_35_0.live2dData.ship.propose then
		arg_35_0:changeParamaterValue("Paramring", 1)
	else
		arg_35_0:changeParamaterValue("Paramring", 0)
	end

	if arg_35_0._shopPreView and HXSet.isHx() then
		arg_35_0:changeParamaterValue("shop_hx", 1)
	else
		arg_35_0:changeParamaterValue("shop_hx", 0)
	end

	if HXSet.isHx() then
		arg_35_0:changeParamaterValue("l2d_hx", 1)
	else
		arg_35_0:changeParamaterValue("l2d_hx", 0)
	end

	if arg_35_0.delayChangeParamater and #arg_35_0.delayChangeParamater > 0 then
		for iter_35_2 = 1, #arg_35_0.delayChangeParamater do
			local var_35_1 = arg_35_0.delayChangeParamater[iter_35_2]

			arg_35_0:changeParamaterValue(var_35_1[1], var_35_1[2])
		end

		arg_35_0.delayChangeParamater = nil
	end

	arg_35_0:offsetL2dPositonDelay(0.5, 5)
	var_0_13(arg_35_0, "idle", true)
	Live2DPainting.SetL2dSortingLayer(arg_35_1, LayerWeightConst.L2D_DEFAULT_LAYER)
end

function var_0_0.UpdateL2dBgmVolume(arg_40_0)
	local var_40_0 = arg_40_0.liveCom:GetCubismParameter("ParamBGM_loop")
	local var_40_1 = var_40_0 and var_40_0.Value or 1

	pg.CriMgr.GetInstance():ChangePaintingBgmVolume(var_40_1)
end

function var_0_0.Ctor(arg_41_0, arg_41_1, arg_41_2)
	arg_41_0.state = var_0_0.STATE_LOADING
	arg_41_0.live2dData = arg_41_1
	var_0_3 = pg.AssistantInfo

	assert(not arg_41_0.live2dData:isEmpty())

	arg_41_0.modelName = arg_41_0.live2dData:GetShipName()
	Input.gyro.enabled = arg_41_0.live2dData.gyro == 1 and PlayerPrefs.GetInt(GYRO_ENABLE, 1) == 1
	arg_41_0.useEventTriggerFlag = true

	local function var_41_0(arg_42_0)
		if arg_42_0 and arg_41_0.state == var_0_0.STATE_LOADING then
			if arg_41_0._isDispose then
				return
			end

			var_0_21(arg_41_0, arg_42_0)

			if arg_41_2 then
				arg_41_2(arg_41_0)

				arg_41_2 = nil
			end
		end
	end

	arg_41_0.live2dRequestId = pg.Live2DMgr.GetInstance():GetLive2DModelAsync(arg_41_0.modelName, var_41_0)
end

function var_0_0.SetVisible(arg_43_0, arg_43_1)
	if not arg_43_0:IsLoaded() then
		return
	end

	if arg_43_1 then
		arg_43_0._readlyToStop = false

		if arg_43_0._physics then
			arg_43_0._physics.enabled = false
			arg_43_0._physics.enabled = true
		end

		arg_43_0:setReactPos(false)
		var_0_17(arg_43_0, true)

		if Live2dConst.GetLive2dDirty(arg_43_0.live2dData.ship:getSkinId(), arg_43_0.live2dData.ship.id, true) then
			arg_43_0:resetL2dData()
		end

		if arg_43_0._tf and isActive(arg_43_0._tf) then
			setActive(arg_43_0._tf, false)
		end

		onNextTick(function()
			setActive(arg_43_0._tf, true)
			arg_43_0:loadLive2dData()
			arg_43_0:offsetL2dPositonDelay(0.5, 5, function()
				return
			end)
			var_0_13(arg_43_0, "idle", true)
		end)
	else
		arg_43_0:setReactPos(true)
		arg_43_0:saveLive2dData()
		arg_43_0:changeIdleIndex(0)
		var_0_13(arg_43_0, "idle", true)

		arg_43_0._readlyToStop = true
	end
end

function var_0_0.loadLive2dData(arg_46_0)
	if not arg_46_0.live2dData.loadPrefs then
		return
	end

	if not SettingsConst.GetConfigSettingsActivate(SettingsConst.SaveL2dState) and not arg_46_0.live2dData.spineUseLive2d then
		if arg_46_0.drags then
			for iter_46_0 = 1, #arg_46_0.drags do
				arg_46_0.drags[iter_46_0]:clearData()
				arg_46_0.drags[iter_46_0]:loadL2dFinal()
			end
		end

		arg_46_0:changeIdleIndex(0)

		arg_46_0.saveActionAbleId = nil
	else
		local var_46_0, var_46_1 = Live2dConst.GetL2dSaveData(arg_46_0.live2dData:GetShipSkinConfig().id, arg_46_0.live2dData.ship.id)
		local var_46_2 = Live2dConst.GetDragActionIndex(var_46_1, arg_46_0.live2dData:GetShipSkinConfig().id, arg_46_0.live2dData.ship.id) or 1

		if var_46_0 then
			arg_46_0:changeIdleIndex(var_46_0)
		end

		arg_46_0.saveActionAbleId = var_46_1

		if var_46_1 and var_46_1 > 0 then
			if pg.ship_l2d[var_46_1] then
				local var_46_3 = pg.ship_l2d[var_46_1].action_trigger_active

				if var_46_0 and var_46_3.idle_enable and #var_46_3.idle_enable > 0 then
					for iter_46_1, iter_46_2 in ipairs(var_46_3.idle_enable) do
						if iter_46_2[1] == var_46_0 then
							arg_46_0:setEnableActions(iter_46_2[2])
						end
					end
				elseif var_46_2 and var_46_2 >= 1 and var_46_3.active_list then
					arg_46_0:setEnableActions(var_46_3.active_list[var_46_2].enable and var_46_3.active_list[var_46_2].enable or {})
				else
					arg_46_0:setEnableActions(var_46_3.enable and var_46_3.enable or {})
				end

				if var_46_0 and var_46_3.idle_ignore and #var_46_3.idle_ignore > 0 then
					for iter_46_3, iter_46_4 in ipairs(var_46_3.idle_ignore) do
						if iter_46_4[1] == var_46_0 then
							arg_46_0:setIgnoreActions(iter_46_4[2])
						end
					end
				elseif var_46_2 and var_46_2 >= 1 and var_46_3.active_list then
					arg_46_0:setIgnoreActions(var_46_3.active_list[var_46_2].ignore and var_46_3.active_list[var_46_2].ignore or {})
				else
					arg_46_0:setIgnoreActions(var_46_3.ignore and var_46_3.ignore or {})
				end
			end
		else
			arg_46_0:setEnableActions({})
			arg_46_0:setIgnoreActions({})
		end

		if arg_46_0.drags then
			for iter_46_5 = 1, #arg_46_0.drags do
				arg_46_0.drags[iter_46_5]:loadData()
				arg_46_0.drags[iter_46_5]:loadL2dFinal()
			end
		end
	end
end

function var_0_0.saveLive2dData(arg_47_0)
	if arg_47_0.STATE_INITED ~= arg_47_0.state then
		return
	end

	if not arg_47_0.live2dData.loadPrefs then
		return
	end

	if not SettingsConst.GetConfigSettingsActivate(SettingsConst.SaveL2dState) and not arg_47_0.live2dData.spineUseLive2d then
		return
	end

	local var_47_0 = arg_47_0.live2dData.skinId

	if arg_47_0.idleIndex then
		Live2dConst.SaveL2dIdle(var_47_0, arg_47_0.live2dData.ship.id, arg_47_0.idleIndex)
	end

	if arg_47_0.saveActionAbleId then
		if arg_47_0.idleIndex == 0 then
			Live2dConst.SaveL2dAction(var_47_0, arg_47_0.live2dData.ship.id, 0)
		else
			Live2dConst.SaveL2dAction(var_47_0, arg_47_0.live2dData.ship.id, arg_47_0.saveActionAbleId)
		end
	end

	if arg_47_0.drags then
		for iter_47_0 = 1, #arg_47_0.drags do
			arg_47_0.drags[iter_47_0]:saveData()
		end
	end

	if arg_47_0.liveCom then
		local var_47_1 = arg_47_0.liveCom:GetCubismParameter("ParamBGM_loop")

		if var_47_1 then
			Live2dConst.SaveL2dBgmVolume(var_47_0, var_47_1.Value)
		end
	end
end

function var_0_0.changeActionIdle(arg_48_0)
	local var_48_0 = var_0_3.idleActions[math.ceil(math.random(#var_0_3.idleActions))]

	var_0_13(arg_48_0, "idle", true)
end

function var_0_0.enablePlayAction(arg_49_0, arg_49_1)
	return var_0_12(arg_49_0, arg_49_1)
end

function var_0_0.IgonreReactPos(arg_50_0, arg_50_1)
	arg_50_0.lockReact = arg_50_1

	arg_50_0:setReactPos(arg_50_1)
end

function var_0_0.setReactPos(arg_51_0, arg_51_1)
	if arg_51_0.liveCom then
		if arg_51_0.lockReact then
			if arg_51_0.ignoreReact == arg_51_0.lockReact then
				return
			end

			arg_51_1 = arg_51_0.lockReact
		end

		arg_51_0.ignoreReact = arg_51_1

		arg_51_0.liveCom:IgonreReactPos(arg_51_1)

		if arg_51_1 then
			arg_51_0.liveCom.inDrag = false
		end

		arg_51_0.liveCom.reactPos = Vector3(0, 0, 0)

		arg_51_0:updateDragsSateData()
	end
end

function var_0_0.l2dCharEnable(arg_52_0, arg_52_1)
	arg_52_0._l2dCharEnable = arg_52_1
end

function var_0_0.getDragEnable(arg_53_0, arg_53_1)
	if arg_53_0._shopPreView and arg_53_1.shop_action == 0 then
		return false
	end

	return true
end

function var_0_0.updateShip(arg_54_0, arg_54_1)
	if arg_54_1 and arg_54_0.live2dData and arg_54_0.live2dData.ship then
		arg_54_0.live2dData.ship = arg_54_1

		if arg_54_0.live2dData and arg_54_0.live2dData.ship and arg_54_0.live2dData.ship.propose then
			arg_54_0:changeParamaterValue("Paramring", 1)
		else
			arg_54_0:changeParamaterValue("Paramring", 0)
		end
	end
end

function var_0_0.SetLive2dPlayingCallback(arg_55_0, arg_55_1)
	arg_55_0.live2dPlayingCallback = arg_55_1
end

function var_0_0.getDragByTriggerType(arg_56_0, arg_56_1)
	for iter_56_0 = 1, #arg_56_0.drags do
		local var_56_0 = arg_56_0.drags[iter_56_0]

		if var_56_0:getActionTriggerType() == arg_56_1 then
			return var_56_0
		end
	end

	return nil
end

function var_0_0.IsLoaded(arg_57_0)
	return arg_57_0.state == var_0_0.STATE_INITED
end

function var_0_0.IsDispose(arg_58_0)
	return arg_58_0.state == var_0_0.STATE_DISPOSE
end

function var_0_0.GetTouchPart(arg_59_0)
	return arg_59_0.liveCom:GetTouchPart()
end

function var_0_0.TriggerAction(arg_60_0, arg_60_1, arg_60_2, arg_60_3, arg_60_4)
	arg_60_0:CheckStopDrag()

	local var_60_0 = var_0_13(arg_60_0, arg_60_1, arg_60_3)

	if var_60_0 then
		arg_60_0.finishActionCB = arg_60_2
		arg_60_0.animEventCB = arg_60_4
	end

	return var_60_0
end

function var_0_0.ResetL2dData(arg_61_0)
	arg_61_0:live2dActionChange(false)
	arg_61_0:setEnableActions({})
	arg_61_0:setIgnoreActions({})

	arg_61_0.ableFlag = nil
end

function var_0_0.IsPlaying(arg_62_0)
	return arg_62_0.isPlaying
end

function var_0_0.SetLive2dPlayingCallback(arg_63_0, arg_63_1)
	arg_63_0.live2dPlayingCallback = arg_63_1
end

function var_0_0.setPurchaseOffset(arg_64_0, arg_64_1)
	local var_64_0 = arg_64_0.live2dData.ship:GetSkinConfig().purchase_offset

	if not var_64_0 or #var_64_0 < 3 then
		return
	end

	if arg_64_1 then
		if var_64_0 and #var_64_0 >= 3 then
			arg_64_0._tf.localPosition = Vector3(var_64_0[1], var_64_0[2], var_64_0[3])
		end

		if var_64_0 and #var_64_0 >= 4 then
			arg_64_0._tf.localScale = Vector3(var_64_0[4], var_64_0[4], var_64_0[4])
		end
	else
		arg_64_0._tf.localScale = arg_64_0.live2dData.scale
		arg_64_0._tf.localPosition = arg_64_0.live2dData.position
	end
end

local var_0_22 = 0.2
local var_0_23 = 2
local var_0_24 = 1.2

function var_0_0.offsetL2dPositonDelay(arg_65_0, arg_65_1, arg_65_2, arg_65_3)
	arg_65_0:stopL2dOffsetTimer()

	arg_65_0._tf.localPosition = Vector3(60000, 0, 0)
	arg_65_0._animator.speed = arg_65_2

	local var_65_0 = 0
	local var_65_1 = 0
	local var_65_2 = Time.realtimeSinceStartup
	local var_65_3 = var_65_2

	arg_65_0.l2dOffsetTimer = FrameTimer.New(function()
		local var_66_0 = Time.realtimeSinceStartup
		local var_66_1 = var_66_0 - var_65_3

		var_65_3 = var_66_0
		var_65_0 = var_65_0 + Time.deltaTime

		if var_66_1 < var_0_22 then
			var_65_1 = var_65_1 + 1
		else
			var_65_1 = 0
		end

		local var_66_2 = var_65_0 >= arg_65_1 and var_65_1 >= var_0_23
		local var_66_3 = var_66_0 - var_65_2 >= arg_65_1 + var_0_24

		if not arg_65_0._tf or var_66_2 or var_66_3 then
			arg_65_0:stopL2dOffsetTimer()

			if arg_65_0._tf then
				arg_65_0:resetPosition()

				arg_65_0._animator.speed = 1
			end

			if arg_65_3 then
				arg_65_3()
			end
		end
	end, 1, -1)

	arg_65_0.l2dOffsetTimer:Start()
end

function var_0_0.stopL2dOffsetTimer(arg_67_0)
	if arg_67_0.l2dOffsetTimer then
		arg_67_0.l2dOffsetTimer:Stop()

		arg_67_0.l2dOffsetTimer = nil
	end
end

function var_0_0.resumeSpeed(arg_68_0)
	if arg_68_0._animator then
		arg_68_0._animator.speed = 1
	end
end

function var_0_0.resetL2dData(arg_69_0)
	if not arg_69_0._tf then
		return
	end

	if arg_69_0.l2dOffsetTimer then
		return
	end

	arg_69_0:offsetL2dPositonDelay(0.5, 5)
	Live2dConst.ClearLive2dSave(arg_69_0.live2dData.ship:getSkinId(), arg_69_0.live2dData.ship.id)

	if arg_69_0.changeBgmVolume then
		pg.CriMgr.GetInstance():changeBGMVolume(pg.CriMgr.GetInstance():getBGMVolume())

		arg_69_0.changeBgmVolume = nil
	end

	arg_69_0:ResetL2dData()
	arg_69_0:changeIdleIndex(0)
	arg_69_0:loadLive2dData()
	var_0_13(arg_69_0, "idle", true)
end

function var_0_0.applyActiveData(arg_70_0, arg_70_1)
	if not arg_70_1 then
		return
	end

	local var_70_0 = arg_70_1.activeData
	local var_70_1 = var_70_0.enable
	local var_70_2 = var_70_0.idle_enable
	local var_70_3 = var_70_0.idle_ignore
	local var_70_4 = var_70_0.ignore
	local var_70_5 = var_70_0.idle and var_70_0.idle or arg_70_1.idle
	local var_70_6 = var_70_0.repeatFlag
	local var_70_7

	if var_70_0.fold ~= nil then
		var_70_7 = var_70_0.fold == 1 and true or false
	end

	if var_70_1 and #var_70_1 >= 0 then
		arg_70_0:setEnableActions(var_70_1)
	elseif var_70_2 and #var_70_2 > 0 then
		for iter_70_0, iter_70_1 in ipairs(var_70_2) do
			if iter_70_1[1] == var_70_5 then
				arg_70_0:setEnableActions(iter_70_1[2])
			end
		end
	end

	if var_70_4 and #var_70_4 >= 0 then
		arg_70_0:setIgnoreActions(var_70_4)
	elseif var_70_3 and #var_70_3 > 0 then
		for iter_70_2, iter_70_3 in ipairs(var_70_3) do
			if iter_70_3[1] == var_70_5 then
				arg_70_0:setIgnoreActions(iter_70_3[2])
			end
		end
	end

	if var_70_5 and var_70_5 ~= arg_70_0.idleIndex then
		arg_70_0.saveActionAbleId = arg_70_1.id
	end

	if var_70_5 then
		local var_70_8

		if type(var_70_5) == "number" and var_70_5 >= 0 then
			var_70_8 = var_70_5
		elseif type(var_70_5) == "table" then
			local var_70_9 = {}

			for iter_70_4, iter_70_5 in ipairs(var_70_5) do
				if iter_70_5 == arg_70_0.idleIndex then
					if var_70_6 then
						table.insert(var_70_9, iter_70_5)
					end
				else
					table.insert(var_70_9, iter_70_5)
				end
			end

			var_70_8 = var_70_9[math.random(1, #var_70_9)]
		end

		if var_70_8 then
			arg_70_0:changeIdleIndex(var_70_8)
		end

		arg_70_0:saveLive2dData()
	end

	if var_70_7 ~= nil then
		arg_70_0.foldAble = true

		pg.m02:sendNotification(NewMainMediator.HIDE_PANEL, {
			flag = var_70_7,
			content = {}
		})
	end
end

function var_0_0.setIgnoreActions(arg_71_0, arg_71_1)
	arg_71_0.ignorePlayActions = arg_71_1 and arg_71_1 or {}
end

function var_0_0.setEnableActions(arg_72_0, arg_72_1)
	arg_72_0.enablePlayActions = arg_72_1 and arg_72_1 or {}
end

function var_0_0.changeIdleIndex(arg_73_0, arg_73_1, arg_73_2)
	local var_73_0 = false

	if arg_73_0.idleIndex ~= arg_73_1 then
		local var_73_1 = arg_73_0._animator:GetInteger("idle")

		if var_73_1 and var_73_1 >= 0 then
			arg_73_0._animator:SetInteger("idle", arg_73_1)

			var_73_0 = true
		end
	end

	print("live2d 待机动作设置为 = " .. arg_73_1)

	arg_73_0.idleIndex = arg_73_1

	arg_73_0:onListenerHandle(Live2DPainting.ON_ACTION_CHANGE_IDLE, {
		idle = arg_73_0.idleIndex,
		idle_change = var_73_0
	})
	arg_73_0:updateDragsSateData()

	if arg_73_2 then
		var_0_13(arg_73_0, "idle", true)
	end
end

function var_0_0.live2dActionChange(arg_74_0, arg_74_1)
	arg_74_0.isPlaying = arg_74_1

	arg_74_0:updateDragsSateData()

	if arg_74_0.live2dPlayingCallback then
		arg_74_0.live2dPlayingCallback(arg_74_1)
	end
end

function var_0_0.setPosition(arg_75_0, arg_75_1)
	arg_75_0._tf.localPosition = arg_75_1
end

function var_0_0.resetPosition(arg_76_0)
	arg_76_0._tf.localPosition = arg_76_0.live2dData.position
end

function var_0_0.updateDragsSateData(arg_77_0)
	local var_77_0 = {
		idleIndex = arg_77_0.idleIndex,
		isPlaying = arg_77_0.isPlaying,
		ignoreReact = arg_77_0.ignoreReact,
		actionName = arg_77_0.playActionName
	}

	if arg_77_0.drags then
		for iter_77_0 = 1, #arg_77_0.drags do
			arg_77_0.drags[iter_77_0]:updateStateData(var_77_0)
		end
	end
end

function var_0_0.GetLive2DStateData(arg_78_0)
	return {
		idleIndex = arg_78_0.idleIndex,
		isPlaying = arg_78_0.isPlaying,
		ignoreReact = arg_78_0.ignoreReact,
		actionName = arg_78_0.playActionName
	}
end

function var_0_0.CheckStopDrag(arg_79_0)
	local var_79_0 = arg_79_0.live2dData:GetShipSkinConfig()

	if var_79_0.l2d_ignore_drag and var_79_0.l2d_ignore_drag == 1 then
		arg_79_0.liveCom.ResponseClick = false
		arg_79_0.liveCom.inDrag = false
	end
end

function var_0_0.changeParamaterValue(arg_80_0, arg_80_1, arg_80_2)
	if arg_80_0:IsLoaded() then
		if not arg_80_1 or string.len(arg_80_1) == 0 then
			return
		end

		local var_80_0 = arg_80_0.liveCom:GetCubismParameter(arg_80_1)

		if not var_80_0 then
			return
		end

		arg_80_0.liveCom:AddParameterValue(var_80_0, arg_80_2, var_0_8[1])
	else
		if not arg_80_0.delayChangeParamater then
			arg_80_0.delayChangeParamater = {}
		end

		table.insert(arg_80_0.delayChangeParamater, {
			arg_80_1,
			arg_80_2
		})
	end
end

function var_0_0.changeDragParameter(arg_81_0, arg_81_1, arg_81_2)
	if arg_81_0:IsLoaded() and arg_81_0.drags then
		for iter_81_0 = 1, #arg_81_0.drags do
			if arg_81_0.drags[iter_81_0].parameterName and arg_81_0.drags[iter_81_0].parameterName == arg_81_1 then
				arg_81_0.drags[iter_81_0]:setTargetValue(arg_81_2)
			end
		end
	end
end

function var_0_0.GetDragBounds(arg_82_0)
	if not arg_82_0.dragRenders or #arg_82_0.dragRenders == 0 then
		arg_82_0.dragRenders = {}
		arg_82_0.dragableNames = {}

		if arg_82_0.drags then
			for iter_82_0 = 1, #arg_82_0.drags do
				local var_82_0 = arg_82_0.drags[iter_82_0].drawAbleName

				if var_82_0 and var_82_0 ~= "" and not table.contains(arg_82_0.dragableNames, var_82_0) then
					local var_82_1 = arg_82_0.liveCom:GetDrawablePart(var_82_0)

					if var_82_1 then
						arg_82_0.drags[iter_82_0]:IsTouchAble()

						local var_82_2 = GetComponent(var_82_1, typeof(MeshRenderer))

						table.insert(arg_82_0.dragRenders, var_82_2)
						table.insert(arg_82_0.dragableNames, var_82_0)
					end
				end
			end
		end
	end

	return arg_82_0.dragRenders
end

function var_0_0.GetLive2dTransform(arg_83_0)
	return arg_83_0._tf
end

function var_0_0.setSortingLayer(arg_84_0, arg_84_1)
	if arg_84_0.state == var_0_0.STATE_DISPOSE then
		return
	end

	arg_84_1 = arg_84_1 or LayerWeightConst.L2D_DEFAULT_LAYER

	arg_84_0:updateL2dSortMode()

	arg_84_0._go:GetComponent(typeof(CubismRenderController)).SortingOrder = LayerWeightConst.L2D_DEFAULT_LAYER
end

function var_0_0.updateL2dSortMode(arg_85_0)
	arg_85_0._go:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontOrder
end

function var_0_0.setSortingModeFrontZ(arg_86_0)
	arg_86_0._go:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontZ
end

function var_0_0.Dispose(arg_87_0)
	if arg_87_0.state == var_0_0.STATE_DISPOSE then
		return
	end

	print("live2D Dispose name = " .. arg_87_0.live2dData:GetShipName())

	arg_87_0._isDispose = true

	if table.contains(ChangeSkinLink.L2D_SAVE_TEMPLATE_DISPOSE, arg_87_0.live2dData.skinId) then
		local var_87_0 = arg_87_0:getParameterDic()

		if arg_87_0.live2dData.ship and arg_87_0.live2dData.ship.id and arg_87_0.live2dData.ship.id > 0 then
			ChangeSkinLink.L2D_PARAMETER_DIC[arg_87_0.live2dData.ship.id] = var_87_0
		end
	end

	if arg_87_0.state == var_0_0.STATE_INITED then
		arg_87_0.liveCom.FinishAction = nil
		arg_87_0.liveCom.EventAction = nil

		arg_87_0.liveCom:SetMouseInputActions(nil, nil)
	end

	if arg_87_0.dftCom then
		arg_87_0.dftCom:SetCommonEvent(nil)
	end

	pg.CriMgr.GetInstance():DisposePaintingBgm()
	arg_87_0:unloadCueSheet()
	arg_87_0:stopL2dOffsetTimer()

	if arg_87_0.changeBgmVolume then
		pg.CriMgr.GetInstance():changeBGMVolume(pg.CriMgr.GetInstance():getBGMVolume())
	end

	arg_87_0:saveLive2dData()

	arg_87_0._readlyToStop = false

	if arg_87_0._go and arg_87_0.state == var_0_0.STATE_INITED then
		arg_87_0:clearMaskTexture(arg_87_0._go)

		arg_87_0.modelName = nil
		arg_87_0._go = nil
	end

	if arg_87_0.live2dRequestId then
		pg.Live2DMgr.GetInstance():StopLoadingLive2d(arg_87_0.live2dRequestId)

		arg_87_0.live2dRequestId = nil
	end

	if arg_87_0.drags then
		for iter_87_0 = 1, #arg_87_0.drags do
			arg_87_0.drags[iter_87_0]:dispose()
		end

		arg_87_0.drags = {}
	end

	if arg_87_0.live2dData and arg_87_0.live2dData.gyro == 1 then
		Input.gyro.enabled = false
	end

	if arg_87_0.live2dData then
		arg_87_0.live2dData:Clear()

		arg_87_0.live2dData = nil
	end

	if arg_87_0.timer then
		arg_87_0.timer:Stop()

		arg_87_0.timer = nil
	end

	arg_87_0.live2dPlayingCallback = nil
	arg_87_0.state = var_0_0.STATE_DISPOSE
end

function var_0_0.clearMaskTexture(arg_88_0, arg_88_1)
	if not arg_88_1 then
		return
	end

	local var_88_0 = GetComponent(arg_88_1, "CubismMaskController")

	if var_88_0 then
		local var_88_1 = var_88_0.MaskTexture

		if var_88_1 then
			local var_88_2 = var_88_1.RenderTextures

			for iter_88_0 = 0, var_88_2.Length - 1 do
				var_88_2[iter_88_0]:Release()
			end
		end
	end
end

function var_0_0.settempOffsetPosTime(arg_89_0, arg_89_1)
	arg_89_0.tempOffsetPosTime = arg_89_1
end

function var_0_0.getParameterDic(arg_90_0)
	local var_90_0 = {}

	if arg_90_0.drags and #arg_90_0.drags > 0 then
		for iter_90_0, iter_90_1 in ipairs(arg_90_0.drags) do
			local var_90_1 = iter_90_1:getParameterName()
			local var_90_2 = iter_90_1:getParameter()

			if var_90_1 and #var_90_1 > 0 and var_90_2 then
				var_90_0[var_90_1] = var_90_2
			end
		end
	end

	return var_90_0
end

function var_0_0.unloadCueSheet(arg_91_0)
	if not arg_91_0.loadSheets then
		return
	end

	for iter_91_0, iter_91_1 in ipairs(arg_91_0.loadSheets) do
		pg.CriMgr.GetInstance():UnloadCueSheet(iter_91_1)
	end

	arg_91_0.loadSheets = {}
end

function var_0_0.playL2dVoice(arg_92_0, arg_92_1, arg_92_2, arg_92_3)
	if not table.contains(arg_92_0.loadSheets, arg_92_1) then
		table.insert(arg_92_0.loadSheets, arg_92_1)
	end

	pg.CriMgr.GetInstance():playCueSheetVoice(arg_92_1, arg_92_2, arg_92_3, function(arg_93_0)
		if arg_93_0 then
			print("播放的语音长度为 = " .. arg_93_0:GetLength())
			table.insert(arg_92_0.playingSheetInfo, arg_93_0)
		end
	end)
end

function var_0_0.UpdateAtomSource(arg_94_0)
	arg_94_0.updateAtom = true
end

function var_0_0.AtomSouceFresh(arg_95_0)
	local var_95_0 = pg.CriMgr.GetInstance():getAtomSource(pg.CriMgr.C_VOICE)
	local var_95_1 = arg_95_0._go:GetComponent("CubismCriSrcMouthInput").Analyzer

	var_95_0:AttachToAnalyzer(var_95_1)

	if arg_95_0.updateAtom then
		arg_95_0.updateAtom = false
	end
end

function var_0_0.SetL2dSortingLayer(arg_96_0, arg_96_1)
	var_0_0.UpdateL2dSortMode(arg_96_0)

	arg_96_0:GetComponent(typeof(CubismRenderController)).SortingOrder = arg_96_1
end

function var_0_0.UpdateL2dSortMode(arg_97_0)
	arg_97_0:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontOrder
end

function var_0_0.SetSortingModeFrontZ(arg_98_0)
	arg_98_0:GetComponent(typeof(CubismRenderController)).SortingMode = CubismSortingMode.BackToFrontZ
end

return var_0_0
