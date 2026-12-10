local var_0_0 = class("CardPoolMgr")
local var_0_1 = 5
local var_0_2 = 3

function var_0_0.Ctor(arg_1_0)
	arg_1_0.poolRoot = GameObject.New("CardPoolRoot")
	arg_1_0.poolDic = {}
end

function var_0_0.GetCardGameObjectById(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
	arg_2_0.poolDic[arg_2_1] = arg_2_0.poolDic[arg_2_1] or {}

	if #arg_2_0.poolDic[arg_2_1] == 0 then
		local var_2_0 = pg.bar_card[arg_2_1].unit_res
		local var_2_1 = pg.island_unit_item[var_2_0].model

		if arg_2_3 then
			arg_2_2(LoadAny(var_2_1, nil))
		else
			LoadAnyAsync(var_2_1, "", nil, arg_2_2)
		end
	else
		local var_2_2 = arg_2_0.poolDic[arg_2_1][1]

		if IsNil(var_2_2) then
			table.remove(arg_2_0.poolDic[arg_2_1], 1)
			arg_2_0:GetCardGameObjectById(arg_2_1, arg_2_2, arg_2_3)
		else
			setActive(var_2_2.transform, true)
			table.remove(arg_2_0.poolDic[arg_2_1], 1)
			arg_2_2(var_2_2)
		end
	end
end

function var_0_0.ReturnGameObjectById(arg_3_0, arg_3_1, arg_3_2)
	if IsNil(arg_3_2) then
		return
	end

	if (arg_3_1 == 0 and var_0_1 or var_0_2) <= #arg_3_0.poolDic[arg_3_1] then
		GameObject.Destroy(arg_3_2.gameObject)
	else
		table.insert(arg_3_0.poolDic[arg_3_1], arg_3_2)
		setActive(arg_3_2.transform, false)
		setParent(arg_3_2.transform, arg_3_0.poolRoot.transform, false)
	end
end

function var_0_0.Destroy(arg_4_0)
	for iter_4_0, iter_4_1 in pairs(arg_4_0.poolDic) do
		for iter_4_2 = #iter_4_1, 1, -1 do
			local var_4_0 = iter_4_1[iter_4_2]

			GameObject.Destroy(var_4_0.gameObject)
		end
	end

	arg_4_0.poolDic = {}

	if arg_4_0.poolRoot then
		GameObject.Destroy(arg_4_0.poolRoot)

		arg_4_0.poolRoot = nil
	end
end

return var_0_0
