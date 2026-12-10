local var_0_0 = class("PlayerVitaeBaseCard")
local var_0_1 = 160
local var_0_2 = 25

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Ctor(arg_2_0, arg_2_1, arg_2_2)
	arg_2_0.event = arg_2_2

	pg.DelegateInfo.New(arg_2_0)
	arg_2_0:Init(arg_2_1)
end

function var_0_0.Init(arg_3_0, arg_3_1)
	arg_3_0._go = arg_3_1
	arg_3_0._tf = arg_3_1.transform
	arg_3_0.width = arg_3_0._tf.sizeDelta.x
	arg_3_0.mask = arg_3_0._tf:Find("mask")

	arg_3_0:OnInit()
end

function var_0_0.UpdatePosition(arg_4_0, arg_4_1)
	local var_4_0 = var_0_1 + (arg_4_0.width + var_0_2) * (arg_4_1 - 1)

	arg_4_0._tf.anchoredPosition3D = Vector3(var_4_0, 0, 0)

	arg_4_0._tf:SetSiblingIndex(arg_4_1 - 1)
end

function var_0_0.Update(arg_5_0, arg_5_1, arg_5_2, arg_5_3, arg_5_4, arg_5_5)
	arg_5_0:OnUpdate(arg_5_1, arg_5_2, arg_5_3, arg_5_4, arg_5_5)
	arg_5_0:UpdatePosition(arg_5_1)
end

function var_0_0.Enable(arg_6_0)
	setActive(arg_6_0._tf, true)
end

function var_0_0.Disable(arg_7_0)
	setActive(arg_7_0._tf, false)
end

function var_0_0.Clone(arg_8_0)
	local var_8_0 = cloneTplTo(arg_8_0._go, arg_8_0._go.parent)

	return _G[arg_8_0.__cname].New(var_8_0, arg_8_0.event)
end

function var_0_0.emit(arg_9_0, ...)
	if arg_9_0.event then
		arg_9_0.event:emit(...)
	end
end

function var_0_0.Dispose(arg_10_0)
	pg.DelegateInfo.Dispose(arg_10_0)
	arg_10_0:OnDispose()
end

function var_0_0.OnInit(arg_11_0)
	return
end

function var_0_0.OnUpdate(arg_12_0, arg_12_1, arg_12_2, arg_12_3, arg_12_4, arg_12_5)
	return
end

function var_0_0.OnDispose(arg_13_0)
	return
end

return var_0_0
