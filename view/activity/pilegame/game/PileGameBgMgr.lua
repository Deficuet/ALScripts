local var_0_0 = class("PileGameBgMgr")

var_0_0.bgMaps = {
	"1",
	"2",
	"3",
	"4",
	"5",
	"6",
	"7",
	"8",
	"9",
	"10",
	"11",
	"12"
}
var_0_0.effects = {
	nil,
	"diediele_1yanhua",
	nil,
	"diediele_2liuxin",
	"diediele_2liuxin",
	[12] = "diediele_3xinxin"
}

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0.tr = arg_1_1
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Init(arg_3_0, arg_3_1)
	arg_3_0.list = {
		arg_3_0.tr:Find("Image1"),
		arg_3_0.tr:Find("Image2"),
		arg_3_0.tr:Find("Image3")
	}
	arg_3_0.names = {}
	arg_3_0.requestDic = {}

	local var_3_0 = {}

	for iter_3_0 = 1, 2 do
		setActive(arg_3_0.list[iter_3_0], false)
		table.insert(var_3_0, function(arg_4_0)
			local var_4_0 = arg_3_0:GetBg(iter_3_0)

			arg_3_0:LoadImage(var_4_0, function(arg_5_0)
				setActive(arg_3_0.list[iter_3_0], true)

				arg_3_0.list[iter_3_0]:GetComponent(typeof(Image)).sprite = arg_5_0

				arg_4_0()
			end)

			arg_3_0.names[arg_3_0.list[iter_3_0]] = var_4_0

			arg_3_0:LoadEffect(var_4_0, arg_3_0.list[iter_3_0])
		end)
	end

	seriesAsync(var_3_0, function()
		local var_6_0 = 0

		for iter_6_0, iter_6_1 in ipairs(arg_3_0.list) do
			local var_6_1 = arg_3_0.list[iter_6_0 - 1]

			if var_6_1 then
				var_6_0 = var_6_0 + var_6_1.rect.height
			end

			setAnchoredPosition(iter_6_1, {
				x = 0,
				z = 0,
				y = var_6_0
			})
		end

		arg_3_1()
	end)
end

function var_0_0.DoMove(arg_7_0, arg_7_1)
	local var_7_0

	for iter_7_0, iter_7_1 in ipairs(arg_7_0.list) do
		if iter_7_1 then
			var_7_0 = var_7_0 or iter_7_0

			local var_7_1 = getAnchoredPosition(iter_7_1)

			setAnchoredPosition(iter_7_1, {
				y = var_7_1.y - arg_7_1
			})
		end
	end

	arg_7_0:DoCheck(var_7_0)
end

function var_0_0.DoCheck(arg_8_0, arg_8_1)
	local var_8_0 = arg_8_0.list[arg_8_1]
	local var_8_1 = arg_8_0.list[arg_8_1 + 2]
	local var_8_2 = getAnchoredPosition(var_8_0)

	if var_8_2.y + var_8_0.rect.height + arg_8_0.list[arg_8_1 + 1].rect.height - arg_8_0.tr.rect.height >= 50 then
		local var_8_3 = var_8_1:GetComponent(typeof(Image))
		local var_8_4 = arg_8_0:GetBg(arg_8_1 + 2)

		if arg_8_0.names[var_8_1] ~= var_8_4 then
			arg_8_0:LoadImage(var_8_4, function(arg_9_0)
				setActive(var_8_1, true)

				var_8_3.sprite = arg_9_0

				var_8_3:SetNativeSize()
			end)
			arg_8_0:LoadEffect(var_8_4, var_8_1)

			arg_8_0.names[var_8_1] = var_8_4
		end
	end

	if math.abs(var_8_2.y) >= var_8_0.rect.height then
		var_8_0:GetComponent(typeof(Image)).sprite = nil
		arg_8_0.names[var_8_0] = nil

		var_8_0:SetAsFirstSibling()

		arg_8_0.list[arg_8_1 + 3] = var_8_0
		arg_8_0.list[arg_8_1] = false

		local var_8_5 = getAnchoredPosition(var_8_1)

		setAnchoredPosition(var_8_0, {
			y = var_8_5.y + var_8_1.rect.height
		})
		arg_8_0:ReturnEffect(var_8_0)
	end
end

function var_0_0.GetBg(arg_10_0, arg_10_1)
	return var_0_0.bgMaps[arg_10_1] or var_0_0.bgMaps[#var_0_0.bgMaps]
end

function var_0_0.LoadImage(arg_11_0, arg_11_1, arg_11_2)
	LoadSpriteAsync("clutter/bg" .. arg_11_1, nil, function(arg_12_0)
		arg_11_2(arg_12_0)
	end)
end

function var_0_0.LoadEffect(arg_13_0, arg_13_1, arg_13_2)
	local var_13_0 = var_0_0.effects[tonumber(arg_13_1)]

	if var_13_0 then
		if arg_13_0.requestDic[var_13_0] then
			arg_13_0:GetLoader():CancelRequest(arg_13_0.requestDic[var_13_0])

			arg_13_0.requestDic[var_13_0] = nil
		end

		arg_13_0:GetLoader():RemoveInst(arg_13_2)
		arg_13_0:GetLoader():RegisterInst(arg_13_2, arg_13_0:GetLoader():GetPrefab("ui/" .. var_13_0, "", true, function(arg_14_0)
			arg_14_0.name = var_13_0

			SetParent(arg_14_0, arg_13_2)
			setActive(arg_14_0, true)
		end))
	end
end

function var_0_0.ReturnEffect(arg_15_0, arg_15_1)
	arg_15_0:GetLoader():RemoveInst(arg_15_1)
end

function var_0_0.Clear(arg_16_0)
	eachChild(arg_16_0.tr, function(arg_17_0)
		arg_17_0:GetComponent(typeof(Image)).sprite = nil

		arg_16_0:ReturnEffect(arg_17_0)
	end)

	arg_16_0.list = nil
	arg_16_0.names = nil
end

return var_0_0
