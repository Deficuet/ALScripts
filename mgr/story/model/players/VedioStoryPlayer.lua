local var_0_0 = class("VedioStoryPlayer", import(".StoryPlayer"))

function var_0_0.OnReset(arg_1_0, arg_1_1, arg_1_2, arg_1_3)
	arg_1_3()
end

local function var_0_1(arg_2_0)
	return PathMgr.getAssetBundle("originsource/cpk/" .. arg_2_0 .. ".cpk")
end

function var_0_0.RegisetEvent(arg_3_0, arg_3_1, arg_3_2)
	local var_3_0 = arg_3_1:GetVedioPath()

	arg_3_0:CheckAndPlay(arg_3_1, var_3_0, arg_3_2)
end

function var_0_0.CheckAndPlay(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	if not IsUnityEditor and not PathMgr.FileExists(var_0_1(arg_4_2)) then
		arg_4_3()

		return
	end

	arg_4_0:PlayVedio(arg_4_1, arg_4_2, arg_4_3)
end

function var_0_0.PlayVedio(arg_5_0, arg_5_1, arg_5_2, arg_5_3)
	LoadAnyAsync("Story/" .. arg_5_2, "", nil, function(arg_6_0)
		if arg_5_0.stop then
			return
		end

		setParent(arg_6_0, arg_5_0.frontTr)

		local var_6_0 = arg_6_0.transform:Find("cpk"):GetComponent(typeof(CriManaCpkUI))
		local var_6_1 = arg_6_0.transform:Find("skip_button")

		onButton(arg_5_0, var_6_1, function()
			arg_5_0:ClearVedio()
			arg_5_3()
		end, SFX_PANEL)
		var_6_0:SetPlayEndHandler(System.Action(function()
			triggerButton(var_6_1)
		end))
		setActive(var_6_1, arg_5_1:GetSkipFlag())

		arg_5_0._vedioGo = arg_6_0
	end)
end

function var_0_0.ClearVedio(arg_9_0)
	if arg_9_0._vedioGo then
		Object.Destroy(arg_9_0._vedioGo)

		arg_9_0._vedioGo = nil
	end
end

function var_0_0.OnClear(arg_10_0)
	arg_10_0:ClearVedio()
end

function var_0_0.OnEnd(arg_11_0)
	arg_11_0:ClearVedio()
end

return var_0_0
