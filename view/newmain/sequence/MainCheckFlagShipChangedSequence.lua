local var_0_0 = class("MainCheckFlagShipChangedSequence")

function var_0_0.Execute(arg_1_0, arg_1_1)
	seriesAsync({
		function(arg_2_0)
			arg_1_0:CheckFlagShipChanged(arg_2_0)
		end,
		function(arg_3_0)
			arg_1_0:RefresehFlagShip(arg_3_0)
		end
	}, arg_1_1)
end

function var_0_0.RefresehFlagShip(arg_4_0, arg_4_1)
	seriesAsync({
		function(arg_5_0)
			onNextTick(arg_5_0)
		end,
		function(arg_6_0)
			pg.m02:sendNotification(GAME.REFRESH_MAIN_SCENE_FLAGSHIP)
			arg_6_0()
		end,
		function(arg_7_0)
			onNextTick(arg_7_0)
		end
	}, arg_4_1)
end

function var_0_0.CheckFlagShipChanged(arg_8_0, arg_8_1)
	if getProxy(SettingsProxy):IsOpenRandomFlagShip() then
		arg_8_1()

		return
	end

	local var_8_0, var_8_1 = getProxy(SettingsProxy):GetNpcFlagShipRecord()

	if #var_8_0 <= 0 then
		arg_8_1()

		return
	end

	local var_8_2 = getProxy(PlayerProxy):getRawData()
	local var_8_3 = _.select(var_8_2.characters, function(arg_9_0)
		local var_9_0 = getProxy(BayProxy):RawGetShipById(arg_9_0)

		return var_9_0 and var_9_0:isActivityNpc()
	end)
	local var_8_4 = _.select(var_8_0, function(arg_10_0)
		local var_10_0 = arg_10_0[1]
		local var_10_1 = arg_10_0[2]

		return not table.contains(var_8_3, var_10_0)
	end)

	if #var_8_4 <= 0 then
		arg_8_1()

		return
	end

	getProxy(SettingsProxy):SetNpcFlagShipRecord(var_8_2.characters)

	if var_8_1 == 1 and #var_8_2.characters == 1 and var_8_0[1][1] ~= var_8_2.characters[1] then
		local var_8_5 = var_8_2:GetFlagShip()
		local var_8_6 = var_8_0[1][2]
		local var_8_7 = pg.ship_data_statistics[var_8_6].name

		arg_8_0:ShowTip(i18n("npc_time_over_and_replace", var_8_7, var_8_5:getName()), arg_8_1)

		return
	end

	local var_8_8 = _.map(var_8_4, function(arg_11_0)
		local var_11_0 = arg_11_0[1]
		local var_11_1 = arg_11_0[2]

		return pg.ship_data_statistics[var_11_1].name
	end)
	local var_8_9 = table.concat(var_8_8, "、")

	arg_8_0:ShowTip(i18n("npc_time_over", var_8_9), arg_8_1)
end

function var_0_0.ShowTip(arg_12_0, arg_12_1, arg_12_2)
	seriesAsync({
		function(arg_13_0)
			onNextTick(arg_13_0)
		end,
		function(arg_14_0)
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				content = arg_12_1,
				onYes = arg_14_0,
				onNo = arg_14_0
			})
		end,
		function(arg_15_0)
			onNextTick(arg_15_0)
		end
	}, arg_12_2)
end

return var_0_0
