local var_0_0 = class("MainURExchangeTipSequence")

var_0_0.ACTIVITY_ID = {
	51217
}
var_0_0.REMAIN_TIME = 259200
var_0_0.FORMAL_SHIP_STAGE = 7
var_0_0.isTip = false

function var_0_0.Execute(arg_1_0, arg_1_1)
	if var_0_0.isTip or not arg_1_0:ShouldTip() then
		arg_1_1()

		return
	end

	var_0_0.isTip = true

	arg_1_0:ShowMsgBox(arg_1_1)
end

function var_0_0.ShouldTip(arg_2_0)
	if arg_2_0:HasFormalShip() then
		return false
	end

	for iter_2_0, iter_2_1 in ipairs(var_0_0.ACTIVITY_ID) do
		local var_2_0 = getProxy(ActivityProxy):getActivityById(iter_2_1)

		if arg_2_0:IsInRemainTime(var_2_0) and not arg_2_0:IsReachStage(var_2_0) then
			return true
		end
	end

	return false
end

function var_0_0.IsInRemainTime(arg_3_0, arg_3_1)
	if not arg_3_1 or arg_3_1:isEnd() then
		return false
	end

	if not arg_3_1.stopTime or arg_3_1.stopTime <= 0 then
		return false
	end

	local var_3_0 = arg_3_1.stopTime - pg.TimeMgr.GetInstance():GetServerTime()

	return var_3_0 > 0 and var_3_0 <= var_0_0.REMAIN_TIME
end

function var_0_0.IsReachStage(arg_4_0, arg_4_1)
	return ActivityPtData.New(arg_4_1):GetLevel() >= var_0_0.FORMAL_SHIP_STAGE
end

function var_0_0.HasFormalShip(arg_5_0)
	local var_5_0 = pg.gameset.special_npc_flag.key_value

	for iter_5_0, iter_5_1 in ipairs(getProxy(BayProxy):findShipsByGroup(var_5_0)) do
		if not iter_5_1:isActivityNpc() then
			return true
		end
	end

	return false
end

function var_0_0.ShowMsgBox(arg_6_0, arg_6_1)
	arg_6_0.page = BlackSunURExchangeMsgBox.New(pg.UIMgr.GetInstance().OverlayMain)

	arg_6_0.page:ExecuteAction("Show", function()
		arg_6_0:Clear()
		arg_6_1()
	end)
end

function var_0_0.Clear(arg_8_0)
	if arg_8_0.page then
		arg_8_0.page:Destroy()

		arg_8_0.page = nil
	end
end

function var_0_0.Dispose(arg_9_0)
	arg_9_0:Clear()
end

return var_0_0
