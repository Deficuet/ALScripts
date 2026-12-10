local var_0_0 = class("TowerClimbBgMgr")
local var_0_1 = {
	{
		"1",
		"2",
		"3"
	},
	{
		"4",
		"5",
		"6"
	},
	{
		"7",
		"8",
		"9"
	}
}

var_0_0.effects = {
	{
		{
			"pata_jiandan",
			{
				0,
				-179.5
			}
		}
	},
	{
		{
			"pata_jiandan",
			{
				0,
				46
			}
		}
	},
	{
		{
			"pata_jiandan",
			{
				0,
				61.5
			}
		}
	},
	{
		{
			"pata_jiandan",
			{
				0,
				-179.5
			}
		}
	},
	{
		{
			"pata_jiandan",
			{
				0,
				46
			}
		}
	},
	{
		{
			"pata_jiandan",
			{
				0,
				61.5
			}
		}
	},
	{
		{
			"pata_kunan",
			{
				0,
				-834.5
			}
		},
		{
			"pata_shandian01",
			{
				370,
				-47.5
			}
		},
		{
			"pata_shandian02",
			{
				370,
				601.5
			}
		}
	},
	{
		{
			"pata_shandian03",
			{
				-210,
				-764
			}
		},
		{
			"pata_shandian04",
			{
				220,
				-259
			}
		},
		{
			"pata_shandian03",
			{
				-210,
				252
			}
		},
		{
			"pata_shandian04",
			{
				252,
				639
			}
		}
	},
	{
		{
			"pata_shandian03",
			{
				-299,
				-99.50002
			}
		},
		{
			"pata_shandian04",
			{
				324,
				174.5
			}
		},
		{
			"pata_kunan",
			{
				0,
				52.5
			}
		}
	}
}

function var_0_0.Ctor(arg_1_0, arg_1_1)
	arg_1_0.tr = arg_1_1
end

function var_0_0.GetLoader(arg_2_0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

function var_0_0.Init(arg_3_0, arg_3_1, arg_3_2)
	var_0_0.bgMaps = var_0_1[arg_3_1]

	assert(var_0_0.bgMaps, arg_3_1)

	arg_3_0.list = {
		arg_3_0.tr:Find("Image1"),
		arg_3_0.tr:Find("Image2"),
		arg_3_0.tr:Find("Image3")
	}
	arg_3_0.names = {}

	local var_3_0 = {}

	for iter_3_0 = 1, 2 do
		setActive(arg_3_0.list[iter_3_0], false)
		table.insert(var_3_0, function(arg_4_0)
			local var_4_0 = arg_3_0:GetBg(iter_3_0)

			arg_3_0:LoadImage(var_4_0, function(arg_5_0)
				setActive(arg_3_0.list[iter_3_0], true)

				arg_3_0.list[iter_3_0]:GetComponent(typeof(Image)).sprite = arg_5_0

				arg_3_0.list[iter_3_0]:GetComponent(typeof(Image)):SetNativeSize()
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

		arg_3_2()
	end)
end

function var_0_0.DoMove(arg_7_0, arg_7_1, arg_7_2)
	local var_7_0 = {}
	local var_7_1

	for iter_7_0, iter_7_1 in ipairs(arg_7_0.list) do
		if iter_7_1 then
			var_7_1 = var_7_1 or iter_7_0

			table.insert(var_7_0, function(arg_8_0)
				local var_8_0 = getAnchoredPosition(iter_7_1)

				LeanTween.value(iter_7_1.gameObject, iter_7_1.anchoredPosition.y, var_8_0.y - arg_7_1 * 0.8, 0.2):setOnUpdate(System.Action_float(function(arg_9_0)
					setAnchoredPosition(iter_7_1, {
						y = arg_9_0
					})
				end)):setEase(LeanTweenType.easeOutQuad):setOnComplete(System.Action(arg_8_0))
			end)
		end
	end

	parallelAsync(var_7_0, function()
		arg_7_0:DoCheck(var_7_1)
		arg_7_2()
	end)
end

function var_0_0.DoCheck(arg_11_0, arg_11_1)
	local var_11_0 = arg_11_0.list[arg_11_1]
	local var_11_1 = arg_11_0.list[arg_11_1 + 2]
	local var_11_2 = getAnchoredPosition(var_11_0)

	if var_11_2.y + var_11_0.rect.height + arg_11_0.list[arg_11_1 + 1].rect.height - arg_11_0.tr.rect.height >= 50 then
		local var_11_3 = var_11_1:GetComponent(typeof(Image))
		local var_11_4 = arg_11_0:GetBg(arg_11_1 + 2)

		if arg_11_0.names[var_11_1] ~= var_11_4 then
			arg_11_0:LoadImage(var_11_4, function(arg_12_0)
				setActive(var_11_1, true)

				var_11_3.sprite = arg_12_0

				var_11_3:SetNativeSize()
			end)
			arg_11_0:LoadEffect(var_11_4, var_11_1)

			arg_11_0.names[var_11_1] = var_11_4
		end
	end

	if math.abs(var_11_2.y) >= var_11_0.rect.height then
		var_11_0:GetComponent(typeof(Image)).sprite = nil
		arg_11_0.names[var_11_0] = nil

		var_11_0:SetAsFirstSibling()

		arg_11_0.list[arg_11_1 + 3] = var_11_0
		arg_11_0.list[arg_11_1] = false

		local var_11_5 = getAnchoredPosition(var_11_1)

		setAnchoredPosition(var_11_0, {
			y = var_11_5.y + var_11_1.rect.height
		})
		arg_11_0:ReturnEffect(var_11_0)
	end
end

function var_0_0.GetBg(arg_13_0, arg_13_1)
	return var_0_0.bgMaps[arg_13_1] or var_0_0.bgMaps[#var_0_0.bgMaps]
end

function var_0_0.LoadImage(arg_14_0, arg_14_1, arg_14_2)
	LoadSpriteAsync("clutter/towerclimbing_bg" .. arg_14_1, nil, function(arg_15_0)
		arg_14_2(arg_15_0)
	end)
end

function var_0_0.LoadEffect(arg_16_0, arg_16_1, arg_16_2)
	local var_16_0 = var_0_0.effects[tonumber(arg_16_1)]

	if var_16_0 then
		for iter_16_0, iter_16_1 in ipairs(var_16_0) do
			local var_16_1 = iter_16_1[1]
			local var_16_2 = iter_16_1[2]

			arg_16_0:GetLoader():RemoveInst(arg_16_2)
			arg_16_0:GetLoader():RegisterInst(arg_16_2, arg_16_0:GetLoader():GetPrefab("ui/" .. var_16_1, "", true, function(arg_17_0)
				arg_17_0.name = var_16_1

				SetParent(arg_17_0, arg_16_2)

				arg_17_0.transform.anchoredPosition3D = Vector3(var_16_2[1], var_16_2[2], -200)

				setActive(arg_17_0, true)
			end))
		end
	end
end

function var_0_0.ReturnEffect(arg_18_0, arg_18_1)
	arg_18_0:GetLoader():RemoveInst(arg_18_1)
end

function var_0_0.Clear(arg_19_0)
	eachChild(arg_19_0.tr, function(arg_20_0)
		arg_20_0:GetComponent(typeof(Image)).sprite = nil

		arg_19_0:ReturnEffect(arg_20_0)
	end)

	arg_19_0.list = nil
	arg_19_0.names = nil
end

return var_0_0
