local var_0_0 = class("CarRacingGamePopup")

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0._tf = arg_1_1
	arg_1_0._event = arg_1_2
	arg_1_0._buttons = {}

	arg_1_0:Show(false)
end

function var_0_0.Show(arg_2_0, arg_2_1)
	if arg_2_1 then
		pg.UIMgr.GetInstance():BlurPanel(arg_2_0._tf)
	elseif arg_2_0:IsShowing() then
		pg.UIMgr.GetInstance():UnOverlayPanel(arg_2_0._tf)
	end

	setActive(arg_2_0._tf, arg_2_1)
end

function var_0_0.IsShowing(arg_3_0)
	return isActive(arg_3_0._tf)
end

function var_0_0.BindButton(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	local var_4_0 = findTF(arg_4_0._tf, arg_4_1)

	table.insert(arg_4_0._buttons, var_4_0)
	onButton(arg_4_0._event, var_4_0, function()
		if arg_4_0._disposed or not arg_4_0:IsShowing() then
			return
		end

		arg_4_0:Show(false)
		arg_4_2()
	end, arg_4_3 or SFX_CONFIRM)
end

function var_0_0.SetEndEvent(arg_6_0, arg_6_1)
	arg_6_0.animator = GetOrAddComponent(arg_6_0._tf, typeof(DftAniEvent))

	arg_6_0.animator:SetEndEvent(function()
		arg_6_1()
	end)
end

function var_0_0.SetTFText(arg_8_0, arg_8_1, arg_8_2)
	setText(arg_8_0._tf:Find(arg_8_1), arg_8_2)
end

function var_0_0.Dispose(arg_9_0)
	if arg_9_0._disposed then
		return
	end

	arg_9_0._disposed = true
	arg_9_0.animator = nil

	arg_9_0:Show(false)

	for iter_9_0, iter_9_1 in ipairs(arg_9_0._buttons) do
		removeOnButton(iter_9_1)
	end

	arg_9_0._buttons = {}
	arg_9_0._event = nil
	arg_9_0._tf = nil
end

return var_0_0
