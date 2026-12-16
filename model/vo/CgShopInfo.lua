local var_0_0 = class("CgShopInfo")

function var_0_0.Ctor(arg_1_0, arg_1_1, arg_1_2)
	arg_1_0.payConfig = arg_1_1
	arg_1_0.cgConfig = arg_1_2
	arg_1_0.id = arg_1_0.payConfig.id
	arg_1_0.buyCount = 0
end

function var_0_0.getCgConfig(arg_2_0, arg_2_1)
	return arg_2_0.cgConfig[arg_2_1]
end

function var_0_0.getPayConfig(arg_3_0, arg_3_1)
	return arg_3_0.payConfig[arg_3_1]
end

function var_0_0.setBuyCount(arg_4_0, arg_4_1)
	arg_4_0.buyCount = arg_4_1 or 0
end

function var_0_0.getBuyCount(arg_5_0)
	return arg_5_0.buyCount
end

function var_0_0.getExist(arg_6_0)
	return false
end

function var_0_0.GetResource(arg_7_0)
	local var_7_0 = {}
	local var_7_1 = tonumber(arg_7_0:getCgConfig("tag"))

	if var_7_1 == 1 then
		table.insert(var_7_0, "painting/" .. arg_7_0:getCgConfig("painting"))
	elseif var_7_1 == 2 then
		table.insert(var_7_0, "spinepainting/" .. arg_7_0:getCgConfig("painting"))
	elseif var_7_1 == 3 then
		table.insert(var_7_0, "live2d/" .. arg_7_0:getCgConfig("painting"))
	end

	table.insert(var_7_0, "cgpaintingshopicon/" .. arg_7_0:getCgConfig("prefab"))

	return var_7_0
end

function var_0_0.isOwn(arg_8_0)
	return getProxy(PlayerProxy):getRawData():ExistCgId(arg_8_0:getCgConfig("id"))
end

return var_0_0
