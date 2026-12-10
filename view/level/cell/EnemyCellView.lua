local var_0_0 = class("EnemyCellView")

function var_0_0.GetLoader(arg_1_0)
	return pg.AutoLoaderMgr.GetInstance():GetAutoLoader("level", AutoLoader)
end

function var_0_0.Ctor(arg_2_0)
	arg_2_0._extraEffectList = {}
end

function var_0_0.SetPoolType(arg_3_0, arg_3_1)
	arg_3_0.poolType = arg_3_1
end

function var_0_0.GetPoolType(arg_4_0)
	return arg_4_0.poolType
end

function var_0_0.ClearExtraEffects(arg_5_0)
	arg_5_0:GetLoader():RemoveInst(arg_5_0.tf)
	table.clear(arg_5_0._extraEffectList)
end

function var_0_0.LoadExtraEffects(arg_6_0, arg_6_1)
	if arg_6_1 and #arg_6_1 > 0 then
		local var_6_0 = "effect/" .. arg_6_1

		arg_6_0:GetLoader():RegisterInst(arg_6_0.tf, arg_6_0:GetLoader():GetPrefab(var_6_0, arg_6_1, true, function(arg_7_0)
			arg_6_0._extraEffectList[var_6_0] = arg_7_0

			local var_7_0 = arg_7_0.transform.localScale

			setParent(arg_7_0, arg_6_0.tf, false)

			arg_7_0.transform.localScale = var_7_0

			arg_6_0:ResetCanvasOrder()
		end))
	end
end

function var_0_0.RefreshEnemyTplIcons(arg_8_0, arg_8_1, arg_8_2)
	local var_8_0 = arg_8_0.tf:Find("random_buff_container")

	if not var_8_0 then
		return
	end

	local var_8_1 = {}

	if arg_8_1.icon_type == 1 then
		local var_8_2 = arg_8_1.type

		if ChapterConst.EnemySize[var_8_2] == 1 or not ChapterConst.EnemySize[var_8_2] then
			table.insert(var_8_1, "xiao")
		elseif ChapterConst.EnemySize[var_8_2] == 2 then
			table.insert(var_8_1, "zhong")
		elseif ChapterConst.EnemySize[var_8_2] == 3 then
			table.insert(var_8_1, "da")
		end
	end

	if arg_8_1.bufficon and #arg_8_1.bufficon > 0 then
		table.insertto(var_8_1, arg_8_1.bufficon)
	end

	underscore(arg_8_2:GetWeather(arg_8_0.line.row, arg_8_0.line.column)):chain():filter(function(arg_9_0)
		return arg_9_0 == ChapterConst.FlagWeatherFog
	end):each(function(arg_10_0)
		table.insert(var_8_1, pg.weather_data_template[arg_10_0].buff_icon)
	end)
	setActive(var_8_0, true)
	LevelGrid.AlignListContainer(var_8_0, #var_8_1)

	for iter_8_0, iter_8_1 in ipairs(var_8_1) do
		if #iter_8_1 > 0 then
			local var_8_3 = var_8_0:GetChild(iter_8_0 - 1)

			arg_8_0:GetLoader():GetImageSprite("ui/share/ship_gizmos_atlas", iter_8_1, var_8_3)
		end
	end
end

function var_0_0.Clear(arg_11_0)
	LevelCellView.Clear(arg_11_0)
	arg_11_0.ClearExtraEffects(arg_11_0)
end

return var_0_0
