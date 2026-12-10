local var_0_0 = class("UIStrikeAnim", import(".UIAnim"))

var_0_0.Fields = {
	playing = "boolean",
	aniEvent = "userdata",
	transform = "userdata",
	char = "table",
	prefab = "string",
	onEnd = "function",
	onTrigger = "function",
	onStart = "function",
	skelegraph = "userdata",
	requestPainting = "table",
	painting = "userdata",
	requestLoad = "table",
	shipVO = "table"
}
var_0_0.EventLoaded = "UIStrikeAnim.EventLoaded"

function var_0_0.Setup(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0.prefab = arg_1_1
	arg_1_0.shipVO = arg_1_2
end

function var_0_0.LoadBack(arg_2_0)
	if arg_2_0.transform and arg_2_0.painting and arg_2_0.char then
		arg_2_0:Init()
		arg_2_0:DispatchEvent(var_0_0.EventLoaded)
	end
end

function var_0_0.Load(arg_3_0)
	var_0_0.super.Load(arg_3_0)
	arg_3_0:ReloadShip(arg_3_0.shipVO)
end

function var_0_0.ReloadShip(arg_4_0, arg_4_1)
	arg_4_0.shipVO = arg_4_1
	arg_4_0.aniEvent = nil
	arg_4_0.painting = nil
	arg_4_0.char = nil

	assert(not arg_4_0.requestPainting)

	arg_4_0.requestPainting = arg_4_0:GetLoader():GetPainting(arg_4_1:getPainting(), true, function(arg_5_0)
		arg_4_0.painting = arg_5_0

		ShipExpressionHelper.SetExpression(arg_4_0.painting, arg_4_1:getPainting())
		arg_4_0:LoadBack()
	end)
	arg_4_0.char = SpineAnimChar.New()

	arg_4_0.char:SetPaint(arg_4_1:getPrefab())
	arg_4_0.char:Load(true, function(arg_6_0)
		arg_4_0.char = arg_6_0

		arg_4_0.char:SetLocalScale(Vector3.one)
		arg_4_0:LoadBack()
	end)
end

function var_0_0.UnloadShipVO(arg_7_0)
	local var_7_0 = arg_7_0.shipVO

	if arg_7_0.requestPainting then
		arg_7_0:GetLoader():CancelRequest(arg_7_0.requestPainting)

		arg_7_0.requestPainting = nil
	end

	arg_7_0.char:Dispose()

	arg_7_0.shipVO = nil
	arg_7_0.painting = nil
	arg_7_0.char = nil
end

function var_0_0.Play(arg_8_0, arg_8_1)
	arg_8_0.playing = true

	function arg_8_0.onStart(arg_9_0)
		arg_8_0.char:SetAction("attack", 0)

		arg_8_0.skelegraph.freeze = true
	end

	function arg_8_0.onTrigger(arg_10_0)
		arg_8_0.skelegraph.freeze = false

		arg_8_0.char:SetActionCallBack(function(arg_11_0)
			if arg_11_0 == "action" then
				-- block empty
			elseif arg_11_0 == "finish" then
				arg_8_0.skelegraph.freeze = true
			end
		end)
	end

	arg_8_0.onEnd = arg_8_1

	arg_8_0:Update()
end

function var_0_0.Stop(arg_12_0)
	arg_12_0.playing = false

	arg_12_0:Update()

	if arg_12_0.skelegraph then
		arg_12_0.skelegraph.freeze = false
	end

	arg_12_0:UnloadShipVO()
end

function var_0_0.Init(arg_13_0)
	setActive(arg_13_0.transform, false)

	local var_13_0 = arg_13_0.transform:Find("torpedo")
	local var_13_1 = arg_13_0.transform:Find("mask/painting")
	local var_13_2 = arg_13_0.transform:Find("ship")

	setParent(arg_13_0.painting, var_13_1:Find("fitter"), false)
	arg_13_0.char:SetParent(var_13_2)
	setActive(var_13_2, false)
	setActive(var_13_0, false)

	arg_13_0.skelegraph = arg_13_0.char:GetSkeletonGraphic()
	arg_13_0.aniEvent = arg_13_0.transform:GetComponent("DftAniEvent")

	arg_13_0:Update()
end

return var_0_0
