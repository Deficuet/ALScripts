pg = pg or {}

local var_0_0 = pg

var_0_0.FontMgr = singletonClass("FontMgr")

local var_0_1 = var_0_0.FontMgr

var_0_1.FONT_NAME_IMPACT = "impact"

function var_0_1.Init(arg_1_0, arg_1_1)
	print("initializing font manager...")

	local var_1_0 = {}

	for iter_1_0, iter_1_1 in pairs({
		impact = "impact",
		remfont = "remfont",
		lvnumber = "lvnumber",
		heitibold = "ZhunYuan_Bold",
		crifont = "crifont",
		heiti = "zhunyuan",
		explofont = "explofont",
		bankgthd = "bankgthd",
		countnumber = "countnumber",
		weaponcountfont = "weaponcountfont",
		missfont = "missfont",
		treatfont = "treatfont",
		MStiffHei = "MStiffHei",
		chuanjiadanFont = "chuanjiadanFont",
		number = "number",
		sourcehanserifcn = "sourcehanserifcn-bold_0",
		weijichuanFont = "weijichuanFont"
	}) do
		table.insert(var_1_0, function(arg_2_0)
			AssetBundleHelper.StoreAssetBundle("font/" .. iter_1_1, arg_2_0)
		end)
	end

	parallelAsync(var_1_0, function(arg_3_0)
		arg_1_1(arg_3_0)
	end)
end

local var_0_2 = {
	ZhunYuan_Bold = true,
	ZhunYuan = true,
	["SourceHanSerifCN-Bold_0"] = true,
	MStiffHei = true
}
local var_0_3

function var_0_1.GetDefaultFont()
	if not var_0_3 or IsNil(var_0_3) then
		var_0_3 = LoadAny("font/zhunyuan", "", typeof(UnityEngine.Font))
	end

	return var_0_3
end

function var_0_1.IsHanCheckExempt(arg_5_0)
	return var_0_2[arg_5_0] == true
end

function var_0_1.FindFirstHanPosition(arg_6_0)
	local var_6_0 = 1
	local var_6_1 = #arg_6_0
	local var_6_2 = string.byte

	while var_6_0 <= var_6_1 do
		local var_6_3 = var_6_2(arg_6_0, var_6_0)

		if var_6_3 < 192 then
			var_6_0 = var_6_0 + 1
		elseif var_6_3 < 224 then
			var_6_0 = var_6_0 + 2
		elseif var_6_3 < 240 then
			local var_6_4, var_6_5 = var_6_2(arg_6_0, var_6_0 + 1, var_6_0 + 2)

			if var_6_4 and var_6_5 and var_6_4 >= 128 and var_6_4 <= 191 and var_6_5 >= 128 and var_6_5 <= 191 then
				local var_6_6 = var_6_3 % 16 * 4096 + var_6_4 % 64 * 64 + var_6_5 % 64

				if var_6_6 >= 19968 and var_6_6 <= 40959 or var_6_6 >= 13312 and var_6_6 <= 19903 or var_6_6 >= 63744 and var_6_6 <= 64255 then
					return var_6_0
				end
			end

			var_6_0 = var_6_0 + 3
		else
			local var_6_7, var_6_8, var_6_9 = var_6_2(arg_6_0, var_6_0 + 1, var_6_0 + 3)

			if var_6_3 <= 244 and var_6_7 and var_6_8 and var_6_9 and var_6_7 >= 128 and var_6_7 <= 191 and var_6_8 >= 128 and var_6_8 <= 191 and var_6_9 >= 128 and var_6_9 <= 191 then
				local var_6_10 = var_6_3 % 8 * 262144 + var_6_7 % 64 * 4096 + var_6_8 % 64 * 64 + var_6_9 % 64

				if var_6_10 >= 131072 and var_6_10 <= 192095 or var_6_10 >= 194560 and var_6_10 <= 195103 or var_6_10 >= 196608 and var_6_10 <= 210047 then
					return var_6_0
				end
			end

			var_6_0 = var_6_0 + 4
		end
	end

	return nil
end

function var_0_1.SplitTextAtFirstHan(arg_7_0)
	local var_7_0 = var_0_1.FindFirstHanPosition(arg_7_0)

	if not var_7_0 then
		return arg_7_0, "", nil
	end

	return string.sub(arg_7_0, 1, var_7_0 - 1), string.sub(arg_7_0, var_7_0), var_7_0
end

function var_0_1.SplitTextFontRuns(arg_8_0, arg_8_1)
	local var_8_0 = {}
	local var_8_1 = {}
	local var_8_2
	local var_8_3
	local var_8_4 = {
		b = true,
		color = true,
		size = true,
		material = true,
		i = true
	}

	local function var_8_5()
		if not var_8_2 then
			return
		end

		for iter_9_0 = #var_8_1, 1, -1 do
			var_8_2[#var_8_2 + 1] = "</" .. var_8_1[iter_9_0].name .. ">"
		end

		var_8_0[#var_8_0 + 1] = {
			text = table.concat(var_8_2),
			useHanFont = var_8_3
		}
		var_8_2 = nil
	end

	local var_8_6 = 1
	local var_8_7 = #arg_8_0

	while var_8_6 <= var_8_7 do
		local var_8_8
		local var_8_9
		local var_8_10
		local var_8_11

		if arg_8_1 and string.byte(arg_8_0, var_8_6) == 60 then
			local var_8_12, var_8_13, var_8_14, var_8_15 = string.find(arg_8_0, "<(/?)(%a+)[^>]*>", var_8_6)

			if var_8_12 == var_8_6 and var_8_4[var_8_15] then
				var_8_8, var_8_9, var_8_10 = var_8_13, var_8_14 == "/", var_8_15
				var_8_11 = string.sub(arg_8_0, var_8_6, var_8_13)
			end
		end

		if var_8_8 then
			if var_8_2 then
				var_8_2[#var_8_2 + 1] = var_8_11
			end

			if var_8_9 then
				if var_8_1[#var_8_1] and var_8_1[#var_8_1].name == var_8_10 then
					var_8_1[#var_8_1] = nil
				end
			else
				var_8_1[#var_8_1 + 1] = {
					name = var_8_10,
					token = var_8_11
				}
			end

			var_8_6 = var_8_8 + 1
		else
			local var_8_16 = string.byte(arg_8_0, var_8_6)
			local var_8_17 = var_8_16 >= 128

			if var_8_2 and var_8_3 ~= var_8_17 then
				var_8_5()
			end

			if not var_8_2 then
				var_8_2, var_8_3 = {}, var_8_17

				for iter_8_0, iter_8_1 in ipairs(var_8_1) do
					var_8_2[#var_8_2 + 1] = iter_8_1.token
				end
			end

			local var_8_18 = var_8_16 < 192 and 1 or var_8_16 < 224 and 2 or var_8_16 < 240 and 3 or 4

			var_8_2[#var_8_2 + 1] = string.sub(arg_8_0, var_8_6, var_8_6 + var_8_18 - 1)
			var_8_6 = var_8_6 + var_8_18
		end
	end

	var_8_5()

	return var_8_0
end

function var_0_1.CheckTextFontHaveHan(arg_10_0, arg_10_1)
	if not arg_10_0 or var_0_1.IsHanCheckExempt(arg_10_0.name) then
		return false, nil
	end

	local var_10_0 = var_0_1.FindFirstHanPosition(arg_10_1)

	return var_10_0 ~= nil, var_10_0
end
