local var_0_0 = class("CatterySettlementCard")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

local var_0_1 = 1

function var_0_0.Ctor(arg_2_0, arg_2_1)
	arg_2_0.tr = arg_2_1
	arg_2_0.go = arg_2_1.gameObject
	arg_2_0.emptyTF = findTF(arg_2_0.tr, "empty")
	arg_2_0.commanderTF = findTF(arg_2_0.tr, "commander")
	arg_2_0.nameTxt = findTF(arg_2_0.commanderTF, "name"):GetComponent(typeof(Text))
	arg_2_0.char = findTF(arg_2_0.commanderTF, "mask/char")
	arg_2_0.expTxt = findTF(arg_2_0.commanderTF, "exp/Text"):GetComponent(typeof(Text))
	arg_2_0.slider = findTF(arg_2_0.commanderTF, "exp_bar"):GetComponent(typeof(Slider))
	arg_2_0.levelTxt = findTF(arg_2_0.commanderTF, "level"):GetComponent(typeof(Text))
end

function var_0_0.Update(arg_3_0, arg_3_1, arg_3_2)
	arg_3_0.cattery = arg_3_1
	arg_3_0.exp = arg_3_2

	local var_3_0 = arg_3_1:ExistCommander()

	if var_3_0 then
		arg_3_0:UpdateCommander()
	end

	setActive(arg_3_0.emptyTF, not var_3_0)
	setActive(arg_3_0.commanderTF, var_3_0)
end

function var_0_0.UpdateCommander(arg_4_0)
	local var_4_0 = arg_4_0.exp
	local var_4_1 = arg_4_0.cattery:GetCommander()
	local var_4_2 = arg_4_0:GetOldCommander(var_4_1, var_4_0)

	arg_4_0.oldCommander = var_4_2
	arg_4_0.commander = var_4_1

	arg_4_0:LoadCommander(var_4_1)

	arg_4_0.slider.value = var_4_2.exp / var_4_2:getNextLevelExp()
	arg_4_0.levelTxt.text = "LV." .. var_4_2:getLevel()
	arg_4_0.expTxt.text = var_4_2.exp .. "/" .. var_4_2:getNextLevelExp()
	arg_4_0.nameTxt.text = var_4_2:getName()
end

function var_0_0.InitAnim(arg_5_0, arg_5_1)
	local var_5_0 = arg_5_0.commander:getLevel()
	local var_5_1 = arg_5_0.oldCommander:getLevel()
	local var_5_2 = arg_5_0.commander:getNextLevelExp()
	local var_5_3 = arg_5_0.commander.exp / var_5_2

	if var_5_1 < var_5_0 then
		table.insert(arg_5_1, function(arg_6_0)
			arg_5_0:DoUpgradeAnim(arg_6_0)
		end)
	else
		table.insert(arg_5_1, function(arg_7_0)
			arg_5_0:AddExpAnim(arg_5_0.slider.value, var_5_3, arg_5_0.oldCommander.exp, arg_5_0.commander.exp, var_5_2, arg_7_0)
		end)
	end
end

function var_0_0.Action(arg_8_0, arg_8_1)
	if not arg_8_0.commander then
		arg_8_1()

		return
	end

	local var_8_0 = {}

	arg_8_0:InitAnim(var_8_0)
	parallelAsync(var_8_0, arg_8_1)
end

function var_0_0.DoUpgradeAnim(arg_9_0, arg_9_1)
	local var_9_0 = arg_9_0.commander:getLevel()
	local var_9_1 = arg_9_0.oldCommander:getLevel()
	local var_9_2 = var_9_1
	local var_9_3 = arg_9_0.commander:getNextLevelExp()
	local var_9_4 = arg_9_0.commander.exp / var_9_3

	local function var_9_5()
		var_9_2 = var_9_2 + 1
		arg_9_0.levelTxt.text = "LV." .. var_9_2
	end

	local var_9_6 = {}
	local var_9_7 = var_9_1 + 1

	table.insert(var_9_6, function(arg_11_0)
		local var_11_0 = arg_9_0.oldCommander:getNextLevelExp()
		local var_11_1 = arg_9_0.oldCommander.exp

		arg_9_0:AddExpAnim(arg_9_0.slider.value, 1, var_11_1, var_11_0, var_11_0, function()
			var_9_5()
			arg_11_0()
		end)
	end)

	while var_9_7 ~= var_9_0 do
		var_9_7 = var_9_7 + 1

		table.insert(var_9_6, function(arg_13_0)
			local var_13_0 = arg_9_0.oldCommander:getConfigExp(var_9_2)

			arg_9_0:AddExpAnim(0, 1, 0, var_13_0, var_13_0, function()
				var_9_5()
				arg_13_0()
			end)
		end)
	end

	table.insert(var_9_6, function(arg_15_0)
		arg_9_0:AddExpAnim(0, var_9_4, 0, arg_9_0.commander.exp, var_9_3, arg_15_0)
	end)
	seriesAsync(var_9_6, arg_9_1)
end

function var_0_0.LoadCommander(arg_16_0, arg_16_1)
	arg_16_0:ReturnCommander()

	arg_16_0.painting = arg_16_1:getPainting()

	arg_16_0:GetLoader():GetPaintingPrefab({
		arg_16_0.char,
		arg_16_0.painting,
		"result",
		nil,
		"commanderpainting/"
	}, false, nil)
end

function var_0_0.ReturnCommander(arg_17_0)
	if arg_17_0.painting then
		arg_17_0:GetLoader():RemoveInst(arg_17_0.char)

		arg_17_0.painting = nil
	end
end

function var_0_0.Clear(arg_18_0)
	if LeanTween.isTweening(go(arg_18_0.slider)) then
		LeanTween.cancel(go(arg_18_0.slider))
	end

	if LeanTween.isTweening(go(arg_18_0.expTxt)) then
		LeanTween.cancel(go(arg_18_0.expTxt))
	end
end

function var_0_0.Dispose(arg_19_0)
	arg_19_0:Clear()
	arg_19_0:ReturnCommander()
end

function var_0_0.GetOldCommander(arg_20_0, arg_20_1, arg_20_2)
	local var_20_0 = Clone(arg_20_1)

	var_20_0:ReduceExp(arg_20_2)

	return var_20_0
end

function var_0_0.AddExpAnim(arg_21_0, arg_21_1, arg_21_2, arg_21_3, arg_21_4, arg_21_5, arg_21_6)
	parallelAsync({
		function(arg_22_0)
			LeanTween.value(go(arg_21_0.slider), arg_21_1, arg_21_2, var_0_1):setOnUpdate(System.Action_float(function(arg_23_0)
				arg_21_0.slider.value = arg_23_0
			end)):setOnComplete(System.Action(arg_22_0))
		end,
		function(arg_24_0)
			LeanTween.value(go(arg_21_0.expTxt), arg_21_3, arg_21_4, var_0_1):setOnUpdate(System.Action_float(function(arg_25_0)
				local var_25_0 = math.ceil(arg_25_0)

				arg_21_0.expTxt.text = "<color=#94d53eFF>" .. var_25_0 .. "/</color>" .. "<color=" .. arg_21_0:GetColor() .. ">" .. arg_21_5 .. "</color>"
			end)):setOnComplete(System.Action(arg_24_0))
		end
	}, function()
		if arg_21_6 then
			arg_21_6()
		end
	end)
end

function var_0_0.GetColor(arg_27_0)
	return "#9f9999"
end

return var_0_0
