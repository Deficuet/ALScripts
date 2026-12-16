local var_0_0 = class("CgSkin", import(".BaseVO"))

function var_0_0.GetCgShopList()
	local var_1_0 = {}

	for iter_1_0, iter_1_1 in ipairs(pg.ship_skin_illustration.all or {}) do
		local var_1_1 = pg.ship_skin_illustration[iter_1_1]

		if var_0_0.GetCgSkinShopInTime(iter_1_1) then
			table.insert(var_1_0, var_1_1)
		end
	end

	return var_1_0
end

function var_0_0.GetCgSkinShopInTime(arg_2_0)
	local var_2_0 = pg.ship_skin_illustration[arg_2_0]

	if var_2_0 and var_2_0.pay_id > 0 then
		local var_2_1 = pg.pay_data_display[var_2_0.pay_id]

		if var_2_1 then
			local var_2_2, var_2_3 = pg.TimeMgr.GetInstance():inTime(var_2_1.time)

			if var_2_2 then
				return true
			end
		end
	end

	return false
end

function var_0_0.GetCgConfigList()
	local var_3_0 = {}

	for iter_3_0, iter_3_1 in ipairs(pg.ship_skin_illustration.all) do
		local var_3_1 = pg.ship_skin_illustration[iter_3_1]

		if var_3_1 and var_3_1.show == 1 then
			table.insert(var_3_0, var_3_1)
		end
	end

	return var_3_0
end

function var_0_0.GetCgPrint(arg_4_0)
	local var_4_0 = {}

	for iter_4_0, iter_4_1 in ipairs(arg_4_0) do
		table.insert(var_4_0, "painting/" .. pg.ship_skin_illustration[iter_4_1].prefab)
	end

	return var_4_0
end

function var_0_0.IsPayedCgSkin(arg_5_0)
	local var_5_0 = false
	local var_5_1 = pg.pay_data_display[arg_5_0].drop_item

	if var_5_1 and #var_5_1 > 0 then
		for iter_5_0, iter_5_1 in ipairs(var_5_1) do
			if iter_5_1[1] == DROP_TYPE_CG then
				local var_5_2 = getProxy(PlayerProxy):getRawData()

				table.insert(var_5_2.cgList, iter_5_1[2])
				getProxy(PlayerProxy):updatePlayer(var_5_2)

				var_5_0 = true
			end
		end
	end

	return var_5_0
end

return var_0_0
