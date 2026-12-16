local var_0_0 = class("SpineAnimChar")
local var_0_1 = "normal"

var_0_0.state_init = 1
var_0_0.state_loading = 2
var_0_0.state_complete = 3
var_0_0.state_dispose = 4

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1)
	if arg_2_1 then
		arg_2_0.config = pg.ship_skin_template[arg_2_1]
		arg_2_0.prefab = arg_2_0.config.prefab
	end

	arg_2_0.state = var_0_0.state_init
	arg_2_0.normalAction = var_0_1
end

function var_0_0.GetCharModel(arg_3_0)
	return arg_3_0._model
end

function var_0_0.SetName(arg_4_0, arg_4_1)
	if arg_4_0:isComplete() then
		arg_4_0._model.name = arg_4_1
	end
end

function var_0_0.SetSiblingIndex(arg_5_0, arg_5_1)
	if arg_5_0:isComplete() then
		arg_5_0._model.transform:SetSiblingIndex(arg_5_1)
	end
end

function var_0_0.SetPaint(arg_6_0, arg_6_1)
	arg_6_0.prefab = arg_6_1
end

function var_0_0.Load(arg_7_0, arg_7_1, arg_7_2)
	if arg_7_0.state == var_0_0.state_init then
		arg_7_0.state = var_0_0.state_loading

		if arg_7_0.requestChar then
			arg_7_0:GetLoader():CancelRequest(arg_7_0.requestChar)

			arg_7_0.requestChar = nil
		end

		arg_7_0.requestChar = arg_7_0:GetLoader():GetSpineChar(arg_7_0.prefab, arg_7_1, function(arg_8_0)
			arg_7_0:start(arg_8_0)
			existCall(arg_7_2, arg_7_0)
		end)
	end
end

function var_0_0.SetPivot(arg_9_0, arg_9_1)
	if arg_9_0:isComplete() then
		tf(arg_9_0._model).pivot = arg_9_1
	end
end

function var_0_0.SetSizeDelta(arg_10_0, arg_10_1)
	if arg_10_0:isComplete() then
		tf(arg_10_0._model).sizeDelta = arg_10_1
	end
end

function var_0_0.SetParent(arg_11_0, arg_11_1, arg_11_2)
	if not arg_11_0:isComplete() then
		arg_11_0.loadedParent = arg_11_1

		return
	end

	SetParent(arg_11_0._model, arg_11_1, arg_11_2 and true or false)
end

function var_0_0.SetNormalAction(arg_12_0, arg_12_1)
	arg_12_0.normalAction = arg_12_1
end

function var_0_0.SetAction(arg_13_0, arg_13_1, arg_13_2)
	arg_13_2 = arg_13_2 or 0
	arg_13_0.actionName = arg_13_1

	local var_13_0, var_13_1 = arg_13_0:getDirectActonName(arg_13_1)

	if not arg_13_0.modelScale then
		arg_13_0.modelScale = tf(arg_13_0._model).localScale
	end

	local var_13_2

	if var_13_1 then
		local var_13_3 = math.abs(arg_13_0.modelScale.x)

		tf(arg_13_0._model).localScale = Vector3(var_13_3, arg_13_0.modelScale.y, arg_13_0.modelScale.z)
	else
		local var_13_4 = math.sign(arg_13_0.modelScale.x)

		tf(arg_13_0._model).localScale = arg_13_0.modelScale
	end

	arg_13_0._animUI:SetAction(var_13_0, arg_13_2)
end

function var_0_0.SetActionOnce(arg_14_0, arg_14_1, arg_14_2, arg_14_3, arg_14_4)
	arg_14_0:SetActionCallBack(nil)
	arg_14_0:SetActionCallBack(function(arg_15_0)
		if arg_15_0 == "action" then
			if arg_14_3 then
				arg_14_3()
			end
		elseif arg_15_0 == "finish" and arg_14_4 then
			arg_14_4()
		end
	end)
	arg_14_0:SetAction(arg_14_1, arg_14_2)
end

function var_0_0.SetActionCallBack(arg_16_0, arg_16_1)
	arg_16_0._animUI:SetActionCallBack(arg_16_1)
end

function var_0_0.GetLocalScale(arg_17_0)
	if arg_17_0:isComplete() then
		return tf(arg_17_0._model).localScale
	end
end

function var_0_0.SetLocalScale(arg_18_0, arg_18_1)
	if arg_18_0:isComplete() then
		arg_18_0.direct = math.sign(arg_18_1.x)
		tf(arg_18_0._model).localScale = arg_18_1
		arg_18_0.modelScale = arg_18_1

		arg_18_0:updateCharDirect()
	end
end

function var_0_0.SetLocalPosition(arg_19_0, arg_19_1)
	if arg_19_0:isComplete() then
		tf(arg_19_0._model).localPosition = arg_19_1
	end
end

function var_0_0.SetAnchoredPosition(arg_20_0, arg_20_1)
	if arg_20_0:isComplete() then
		tf(arg_20_0._model).anchoredPosition = arg_20_1
	end
end

function var_0_0.GetAnchoredPosition(arg_21_0)
	if arg_21_0:isComplete() then
		return tf(arg_21_0._model).anchoredPosition
	end
end

function var_0_0.SetLayer(arg_22_0, arg_22_1)
	if arg_22_0:isComplete() then
		pg.ViewUtils.SetLayer(tf(arg_22_0._model), arg_22_1)
	end
end

function var_0_0.SetAnchoredPosition3D(arg_23_0, arg_23_1)
	if arg_23_0:isComplete() then
		tf(arg_23_0._model).anchoredPosition3D = arg_23_1
	end
end

function var_0_0.GetPauseStatue(arg_24_0)
	if arg_24_0._animUI then
		return arg_24_0._animUI.Pause
	end

	return nil
end

function var_0_0.GetSkeletonGraphic(arg_25_0)
	return arg_25_0._skeletonGraphic
end

function var_0_0.GetAnimationState(arg_26_0)
	if arg_26_0._animUI then
		return arg_26_0._animUI:GetAnimationState()
	end

	return nil
end

function var_0_0.GetModel(arg_27_0)
	return arg_27_0._model
end

function var_0_0.Resume(arg_28_0)
	if arg_28_0._animUI then
		return arg_28_0._animUI:Resume()
	end
end

function var_0_0.Pause(arg_29_0)
	if arg_29_0._animUI then
		return arg_29_0._animUI:Pause()
	end
end

function var_0_0.Dispose(arg_30_0)
	if arg_30_0.state == var_0_0.state_complete then
		arg_30_0:SetActionCallBack(nil)
	end

	if arg_30_0._model then
		arg_30_0:SetLocalScale(Vector3.one)
	end

	if arg_30_0.requestChar then
		arg_30_0:GetLoader():CancelRequest(arg_30_0.requestChar)

		arg_30_0.requestChar = nil
	end

	arg_30_0._animUI = nil
	arg_30_0.prefab = nil
	arg_30_0._model = nil
	arg_30_0.state = var_0_0.state_dispose
	arg_30_0.parent = nil
end

function var_0_0.start(arg_31_0, arg_31_1)
	arg_31_0.state = var_0_0.state_complete
	arg_31_0._model = arg_31_1
	arg_31_0._animUI = arg_31_1:GetComponent(typeof(SpineAnimUI))
	arg_31_0._skeletonGraphic = arg_31_1:GetComponent("SkeletonGraphic")
	arg_31_0._skeletonAnimation = arg_31_1:GetComponent("SkeletonAnimation")

	if arg_31_0.loadedParent then
		arg_31_0:setParent(arg_31_1, arg_31_0.parent)

		arg_31_0.loadedParent = nil
	end

	if arg_31_0.loadedScale then
		arg_31_0:setScale(arg_31_0.loadedScale)

		arg_31_0.loadedScale = nil
	end

	if arg_31_0.loadedPosition then
		arg_31_0:setPosition(arg_31_0.loadedPosition)

		arg_31_0.loadedPosition = nil
	end
end

function var_0_0.updateCharDirect(arg_32_0)
	if arg_32_0.normalAction == arg_32_0.actionName then
		arg_32_0:SetAction(arg_32_0.actionName, 0, -1)
	end
end

function var_0_0.GetActionName(arg_33_0)
	return arg_33_0.actionName
end

function var_0_0.getDirectActonName(arg_34_0, arg_34_1)
	if not arg_34_0.direct then
		arg_34_0.direct = math.sign(tf(arg_34_0._model).localScale.x)
	end

	local var_34_0 = arg_34_0.direct == 1 and "_R" or "_L"
	local var_34_1 = arg_34_1 .. var_34_0

	if arg_34_0._skeletonGraphic.SkeletonData:FindAnimation(var_34_1) then
		return var_34_1, true
	end

	return arg_34_1, false
end

function var_0_0.isComplete(arg_35_0)
	return arg_35_0.state == var_0_0.state_complete
end

function var_0_0.isDispose(arg_36_0)
	return arg_36_0.state == var_0_0.state_dispose
end

return var_0_0
