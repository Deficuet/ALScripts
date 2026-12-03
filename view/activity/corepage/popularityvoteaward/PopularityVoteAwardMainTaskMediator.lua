local var_0_0 = class("PopularityVoteAwardMainTaskMediator", import("view.base.ContextMediator"))

var_0_0.ON_TASK_SUBMIT_ONESTEP = "PopularityVoteAwardMainTaskMediator.ON_TASK_SUBMIT_ONESTEP"

function var_0_0.register(arg_1_0)
	arg_1_0:bind(var_0_0.ON_TASK_SUBMIT_ONESTEP, function(arg_2_0, arg_2_1, arg_2_2, arg_2_3)
		arg_1_0:sendNotification(GAME.SUBMIT_ACTIVITY_TASK, {
			act_id = arg_2_1,
			task_ids = arg_2_2,
			awardCallback = function()
				if arg_2_3 then
					arg_2_3(true)
				end
			end
		})
	end)
end

function var_0_0.listNotificationInterests(arg_4_0)
	return {
		ActivityProxy.ACTIVITY_UPDATED,
		TaskProxy.TASK_ADDED,
		TaskProxy.TASK_UPDATED,
		TaskProxy.TASK_REMOVED,
		TaskProxy.TASK_DELETE
	}
end

function var_0_0.handleNotification(arg_5_0, arg_5_1)
	local var_5_0 = arg_5_1:getName()
	local var_5_1 = arg_5_1:getBody()

	if var_5_0 == ActivityProxy.ACTIVITY_UPDATED then
		local var_5_2 = arg_5_0.viewComponent.ptAct

		if var_5_2 and var_5_2.id == var_5_1.id then
			arg_5_0.viewComponent.ptAct = var_5_1

			arg_5_0.viewComponent.ptData:Update(var_5_1)
			arg_5_0.viewComponent:UpdatePtList()
		end
	elseif var_5_0 == TaskProxy.TASK_ADDED or var_5_0 == TaskProxy.TASK_UPDATED or var_5_0 == TaskProxy.TASK_REMOVED or var_5_0 == TaskProxy.TASK_DELETE then
		local var_5_3 = arg_5_0.viewComponent.taskAct

		if var_5_3 and table.contains(var_5_3:getConfig("config_data"), var_5_1.id) then
			arg_5_0.viewComponent:UpdateTaskList()
		end
	end
end

return var_0_0
