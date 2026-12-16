local var_0_0 = class("ActivityPageSyncCommand", pm.SimpleCommand)

var_0_0.PAGE_ADD = "ActivityPageSyncCommand.PAGE_ADD"
var_0_0.PAGE_REMOVE = "ActivityPageSyncCommand.PAGE_REMOVE"

local var_0_1 = {
	"ActivityMediator",
	"CoreActivityMainMediator"
}

function var_0_0.execute(arg_1_0, arg_1_1)
	local var_1_0 = arg_1_1:getBody() or {}
	local var_1_1 = ActivityConst.PageSyncPolicy[var_1_0.reason]

	assert(var_1_1, "ActivityPageSyncCommand without policy:" .. tostring(var_1_0.reason))

	local var_1_2 = var_1_0.addIds or {}
	local var_1_3 = var_1_0.removeIds or {}

	if #var_1_2 == 0 and #var_1_3 == 0 then
		return
	end

	arg_1_0:sendNotification(ActivityProxy.UPDATED_TIP)

	if #var_1_2 > 0 then
		arg_1_0:sendNotification(var_0_0.PAGE_ADD, var_1_2)
	end

	if #var_1_3 > 0 then
		arg_1_0:RemovePages(var_1_3, var_1_1)
	end
end

function var_0_0.RemovePages(arg_2_0, arg_2_1, arg_2_2)
	if arg_2_2.closeOpened then
		local var_2_0 = var_0_0.GetLinkMediatorNames(arg_2_1)
		local var_2_1 = getProxy(ContextProxy):getCurrentContext()
		local var_2_2 = var_0_0.Concat(var_0_1, var_2_0)

		if var_2_1 and var_0_0.HasMediator(var_2_1, var_0_0.ToSet(var_2_2)) then
			arg_2_0:sendNotification(GAME.FORCE_RETURN_HOME, {
				tip = arg_2_2.tip and i18n(arg_2_2.tip)
			})

			return
		end

		var_0_0.RemoveFromStack(var_0_0.ToSet(var_2_0))
	end

	arg_2_0:sendNotification(var_0_0.PAGE_REMOVE, arg_2_1)
end

function var_0_0.GetLinkMediatorNames(arg_3_0)
	local var_3_0 = {}
	local var_3_1 = getProxy(ActivityProxy)

	for iter_3_0, iter_3_1 in ipairs(arg_3_0) do
		local var_3_2 = var_3_1:getActivityById(iter_3_1):getConfig("config_client").linkMediators or {}

		table.insertto(var_3_0, var_3_2)
	end

	return var_3_0
end

function var_0_0.RemoveFromStack(arg_4_0)
	if not next(arg_4_0) then
		return
	end

	local var_4_0 = getProxy(ContextProxy)
	local var_4_1 = {}

	for iter_4_0 = 1, var_4_0:getContextCount() - 1 do
		local var_4_2 = var_4_0:GetPrevContext(iter_4_0)

		if var_0_0.IsMediatorIn(var_4_2, arg_4_0) then
			table.insert(var_4_1, var_4_2)
		else
			var_0_0.RemoveChildren(var_4_2, arg_4_0)
		end
	end

	for iter_4_1, iter_4_2 in ipairs(var_4_1) do
		var_4_0:RemoveContext(iter_4_2)
	end
end

function var_0_0.RemoveChildren(arg_5_0, arg_5_1)
	for iter_5_0 = #arg_5_0.children, 1, -1 do
		local var_5_0 = arg_5_0.children[iter_5_0]

		if var_0_0.IsMediatorIn(var_5_0, arg_5_1) then
			arg_5_0:removeChild(var_5_0)
		else
			var_0_0.RemoveChildren(var_5_0, arg_5_1)
		end
	end
end

function var_0_0.HasMediator(arg_6_0, arg_6_1)
	if var_0_0.IsMediatorIn(arg_6_0, arg_6_1) then
		return true
	end

	for iter_6_0, iter_6_1 in ipairs(arg_6_0.children) do
		if var_0_0.HasMediator(iter_6_1, arg_6_1) then
			return true
		end
	end

	return false
end

function var_0_0.IsMediatorIn(arg_7_0, arg_7_1)
	return arg_7_0.mediator ~= nil and arg_7_1[arg_7_0.mediator.__cname] == true
end

function var_0_0.ToSet(arg_8_0)
	local var_8_0 = {}

	for iter_8_0, iter_8_1 in ipairs(arg_8_0) do
		var_8_0[iter_8_1] = true
	end

	return var_8_0
end

function var_0_0.Concat(arg_9_0, arg_9_1)
	local var_9_0 = {}

	for iter_9_0, iter_9_1 in ipairs(arg_9_0) do
		table.insert(var_9_0, iter_9_1)
	end

	for iter_9_2, iter_9_3 in ipairs(arg_9_1) do
		table.insert(var_9_0, iter_9_3)
	end

	return var_9_0
end

return var_0_0
