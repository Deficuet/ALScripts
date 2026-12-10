pg = pg or {}
pg.GuildPaintingMgr = singletonClass("GuildPaintingMgr")

local var_0_0 = pg.GuildPaintingMgr

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Enter(arg_2_0, arg_2_1)
	arg_2_0._tf = arg_2_1
end

function var_0_0.Update(arg_3_0, arg_3_1, arg_3_2, arg_3_3)
	if HXSet.isHx() and CUSTOM_HX then
		arg_3_1 = pg.ship_skin_template[107030].painting
		arg_3_3 = true
	end

	arg_3_0.isShipPainting = arg_3_3

	arg_3_0:Show()

	if arg_3_0.name == arg_3_1 then
		return
	end

	arg_3_0:Clear()

	if arg_3_0.isShipPainting then
		arg_3_0:GetLoader():GetPaintingPrefab({
			arg_3_0._tf,
			arg_3_1,
			"chuanwu"
		}, true, nil)
	else
		arg_3_0:GetLoader():GetPaintingPrefab({
			arg_3_0._tf,
			arg_3_1,
			"chuanwu",
			nil,
			"guildpainting/"
		}, true, nil)
	end

	arg_3_0.name = arg_3_1

	if arg_3_2 then
		arg_3_0._tf.localPosition = arg_3_2
	end
end

function var_0_0.Show(arg_4_0)
	if not IsNil(arg_4_0._tf) then
		setActive(arg_4_0._tf, true)
	end
end

function var_0_0.Hide(arg_5_0)
	if not IsNil(arg_5_0._tf) then
		setActive(arg_5_0._tf, false)
	end
end

function var_0_0.Clear(arg_6_0)
	if arg_6_0.name then
		arg_6_0:GetLoader():RemoveInst(arg_6_0._tf)

		arg_6_0.name = nil
	end
end

function var_0_0.Exit(arg_7_0)
	arg_7_0:Clear()
end
