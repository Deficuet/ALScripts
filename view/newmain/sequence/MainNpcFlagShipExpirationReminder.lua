local var_0_0 = class("MainNpcFlagShipExpirationReminder")

function var_0_0.Execute(arg_1_0, arg_1_1)
	local var_1_0, var_1_1, var_1_2 = arg_1_0:ShouldTip()

	if var_1_0 then
		var_0_0.Tip = true

		arg_1_0:ShowMsgBox(var_1_1, var_1_2, arg_1_1)
	else
		arg_1_1()
	end
end

function var_0_0.ShouldTip(arg_2_0)
	if var_0_0.Tip then
		return false
	end

	local var_2_0 = pg.gameset.npc_tip_time.key_value
	local var_2_1 = getProxy(PlayerProxy):getRawData():GetCharacters()

	for iter_2_0, iter_2_1 in ipairs(var_2_1) do
		local var_2_2 = getProxy(BayProxy):RawGetShipById(iter_2_1)
		local var_2_3 = arg_2_0:GetActivityLeftDay(var_2_2)

		if var_2_2 and var_2_2:isActivityNpc() and var_2_3 <= var_2_0 then
			return true, var_2_2.activityNpc, var_2_3
		end
	end

	return false
end

function var_0_0.GetActivityLeftDay(arg_3_0, arg_3_1)
	if not arg_3_1 then
		return 0
	end

	local var_3_0 = getProxy(ActivityProxy):RawGetActivityById(arg_3_1.activityNpc)

	if not var_3_0 or var_3_0:isEnd() then
		return 0
	end

	return var_3_0:GetLeftDay()
end

function var_0_0.ShowMsgBox(arg_4_0, arg_4_1, arg_4_2, arg_4_3)
	pg.MsgboxMgr.GetInstance():ShowMsgBox({
		content = i18n("npc_time_tip", arg_4_2),
		onYes = function()
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
				id = arg_4_1
			})
		end,
		onNo = arg_4_3,
		yesText = i18n("npc_time_skip_btn_txt")
	})
end

return var_0_0
