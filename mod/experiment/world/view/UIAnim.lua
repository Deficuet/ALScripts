local var_0_0 = class("UIAnim", import("...BaseEntity"))

var_0_0.Fields = {
	transform = "userdata",
	aniEvent = "userdata",
	onEnd = "function",
	playing = "boolean",
	prefab = "string",
	requestLoad = "table",
	onTrigger = "function",
	onStart = "function"
}
var_0_0.EventLoaded = "UIAnim.EventLoaded"

function var_0_0.Setup(arg_1_0, arg_1_1)
	arg_1_0.prefab = arg_1_1
end

function var_0_0.Dispose(arg_2_0)
	arg_2_0:Unload()
	arg_2_0:Clear()
end

function var_0_0.Load(arg_3_0)
	if arg_3_0.requestLoad then
		arg_3_0:GetLoader():CancelRequest(arg_3_0.requestLoad)

		arg_3_0.requestLoad = nil
	end

	arg_3_0.requestLoad = arg_3_0:GetLoader():GetPrefab("ui/" .. arg_3_0.prefab, "", true, function(arg_4_0)
		arg_3_0.transform = arg_4_0.transform

		arg_3_0:Init()
		arg_3_0:DispatchEvent(var_0_0.EventLoaded)
	end)
end

function var_0_0.Unload(arg_5_0)
	if arg_5_0.requestLoad then
		arg_5_0:GetLoader():CancelRequest(arg_5_0.requestLoad)

		arg_5_0.requestLoad = nil
	end

	arg_5_0.prefab = nil
	arg_5_0.transform = nil
end

function var_0_0.Play(arg_6_0, arg_6_1)
	arg_6_0.playing = true
	arg_6_0.onStart = nil
	arg_6_0.onTrigger = nil
	arg_6_0.onEnd = arg_6_1

	arg_6_0:Update()
end

function var_0_0.Stop(arg_7_0)
	arg_7_0.playing = false

	arg_7_0:Update()
end

function var_0_0.Init(arg_8_0)
	setActive(arg_8_0.transform, false)

	arg_8_0.aniEvent = arg_8_0.transform:GetComponent("DftAniEvent")

	arg_8_0:Update()
end

function var_0_0.Update(arg_9_0)
	if arg_9_0.aniEvent then
		setActive(arg_9_0.transform, arg_9_0.playing)

		if arg_9_0.playing then
			arg_9_0.aniEvent:SetStartEvent(function()
				if arg_9_0.onStart then
					arg_9_0.onStart()
				end
			end)
			arg_9_0.aniEvent:SetTriggerEvent(function()
				if arg_9_0.onTrigger then
					arg_9_0.onTrigger()
				end
			end)
			arg_9_0.aniEvent:SetEndEvent(function(arg_12_0)
				arg_9_0:Stop()

				if arg_9_0.onEnd then
					arg_9_0.onEnd()
				end
			end)
		end
	end
end

return var_0_0
