local var_0_0 = class("GetSpineRequestPackage", import(".RequestPackage"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0.path = "Spine"
	arg_1_0.name = arg_1_1
	arg_1_0.onLoaded = arg_1_2
end

function var_0_0.OnStart(arg_2_0, arg_2_1)
	local var_2_0 = arg_2_0.name

	arg_2_0.spineChar = SpineAnimChar.New()

	arg_2_0.spineChar:SetPaint(var_2_0)
	arg_2_0.spineChar:Load(true, arg_2_1)
end

function var_0_0.OnLoaded(arg_3_0)
	return
end

function var_0_0.OnReturn(arg_4_0)
	arg_4_0.target:Dispose()
end

return var_0_0
