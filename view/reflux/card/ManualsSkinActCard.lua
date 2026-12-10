local var_0_0 = class("ManualsSkinActCard")

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0._go = arg_1_1
	arg_1_0._tf = arg_1_1.transform
	arg_1_0.iconTF = arg_1_0._tf:Find("icon")
	arg_1_0.maskTF = arg_1_0._tf:Find("mask")
	arg_1_0.descTF = arg_1_0._tf:Find("desc/Text")
	arg_1_0.tipTF = arg_1_0._tf:Find("tip")
end

function var_0_0.Update(arg_2_0, arg_2_1)
	arg_2_0.data = arg_2_1
	arg_2_0.config = arg_2_1.config

	setActive(arg_2_0.maskTF, arg_2_0.data.isFinishedPlus)
	GetImageSpriteFromAtlasAsync("activitybanner/" .. arg_2_0.config.banner_route, "", arg_2_0.iconTF)
	setText(arg_2_0.descTF, arg_2_0.config.gametip)
	setText(arg_2_0.tipTF, arg_2_0.config.gametip_extra)
end

function var_0_0.Dispose(arg_3_0)
	return
end

return var_0_0
