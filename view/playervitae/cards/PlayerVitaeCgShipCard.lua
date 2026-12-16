local var_0_0 = class("PlayerVitaeCgShipCard", import(".PlayerVitaeEducateBaseCard"))

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	var_0_0.super.Ctor(arg_1_0, arg_1_1, arg_1_2)

	arg_1_0.paintingTr = arg_1_1:Find("ship_icon/painting")
	arg_1_0.nameTxt = arg_1_1:Find("detail/name_bg/name_mask/name"):GetComponent("ScrollText")
end

function var_0_0.Flush(arg_2_0)
	arg_2_0:Clear()
	onButton(arg_2_0, arg_2_0._tf, function()
		arg_2_0:emit(PlayerVitaeMediator.ON_SEL_CG_CHAR)
	end, SFX_PANEL)

	local var_2_0 = getProxy(PlayerProxy):getRawData()
	local var_2_1 = VirtualCgCharShip.New(var_2_0:GetCgCharacter())
	local var_2_2 = var_2_1:getPrefab()

	arg_2_0.nameTxt:SetText(var_2_1.name)

	arg_2_0.ship = var_2_1

	LoadSpriteAsync("cgpaintingvitaeicon/" .. arg_2_0.ship:getPrefab(), "", function(arg_4_0)
		if not IsNil(arg_2_0.paintingTr) then
			arg_2_0.paintingTr:GetComponent("Image").sprite = arg_4_0
		end
	end)
end

function var_0_0.Clear(arg_5_0)
	if arg_5_0.ship then
		-- block empty
	end

	removeOnButton(arg_5_0._tf)
end

return var_0_0
