local var_0_0 = class("VirtualCgCharShip", import("model.vo.Ship"))

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0.cgId = arg_1_1
	arg_1_0.templateConfig = pg.ship_skin_illustration[arg_1_1]
	arg_1_0.mainVoiceContent = {}
	arg_1_0.mainVoiceCount = 0
	arg_1_0.cvKey = arg_1_0.templateConfig.cv_key
	arg_1_0.cvGroup = arg_1_0.templateConfig.cv_group

	if arg_1_0.templateConfig.main then
		for iter_1_0 in string.gmatch(arg_1_0.templateConfig.main, "[^|]+") do
			arg_1_0.mainVoiceCount = arg_1_0.mainVoiceCount + 1

			table.insert(arg_1_0.mainVoiceContent, iter_1_0)
		end
	end

	var_0_0.super.Ctor(arg_1_0, {
		id = 99999999,
		configId = 999024
	})

	arg_1_0.skinId = 100000
	arg_1_0.name = arg_1_0.templateConfig.name
end

function var_0_0.GetRecordPosKey(arg_2_0)
	return 1000000 + arg_2_0.cgId
end

function var_0_0.GetCvMainVoiceData(arg_3_0, arg_3_1)
	local var_3_0, var_3_1 = arg_3_0:GetMainVoiceContent(arg_3_1)

	return arg_3_0:GetCvKey(), var_3_0, var_3_1
end

function var_0_0.GetCvKey(arg_4_0)
	return "cv-" .. arg_4_0.templateConfig.cv_key
end

function var_0_0.GetMainVoiceContent(arg_5_0, arg_5_1)
	local var_5_0 = ""

	if not arg_5_1 or arg_5_1 > #arg_5_0.mainVoiceContent then
		arg_5_1 = math.random(1, #arg_5_0.mainVoiceContent)
	end

	local var_5_1 = "cg_main_" .. arg_5_1
	local var_5_2 = tonumber(arg_5_0.templateConfig.cv_group) or 0

	if var_5_2 > 0 then
		var_5_1 = var_5_1 .. "_" .. tostring(var_5_2)
	end

	return var_5_1, arg_5_0.mainVoiceContent[arg_5_1]
end

function var_0_0.getPainting(arg_6_0)
	return arg_6_0.templateConfig.painting
end

function var_0_0.getName(arg_7_0)
	return arg_7_0.templateConfig.name or ""
end

function var_0_0.getPrefab(arg_8_0)
	return arg_8_0.templateConfig.prefab
end

function var_0_0.getCgConfig(arg_9_0, arg_9_1)
	return arg_9_0.templateConfig[arg_9_1]
end

function var_0_0.getSkinId(arg_10_0)
	return arg_10_0.skinId
end

function var_0_0.GetResource(arg_11_0)
	local var_11_0 = {}
	local var_11_1 = tonumber(arg_11_0:getCgConfig("tag"))

	if var_11_1 == 1 then
		table.insert(var_11_0, "painting/" .. arg_11_0:getPainting())
	elseif var_11_1 == 2 then
		table.insert(var_11_0, "spinepainting/" .. arg_11_0:getPainting())
	elseif var_11_1 == 3 then
		table.insert(var_11_0, "live2d/" .. arg_11_0:getPainting())
	end

	return var_11_0
end

return var_0_0
