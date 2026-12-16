local var_0_0 = class("ForceReturnHomeCommand", pm.SimpleCommand)
local var_0_1
local var_0_2

local function var_0_3()
	if var_0_1 then
		var_0_1:Stop()

		var_0_1 = nil
	end

	var_0_2 = nil
end

function var_0_0.execute(arg_2_0, arg_2_1)
	local var_2_0 = arg_2_1:getBody() or {}

	if pg.NewStoryMgr.GetInstance():IsRunning() then
		var_0_2 = var_2_0.tip or var_0_2

		if not var_0_1 then
			var_0_1 = Timer.New(function()
				if pg.NewStoryMgr.GetInstance():IsRunning() then
					return
				end

				local var_3_0 = var_0_2

				var_0_3()
				arg_2_0:ReturnHome(var_3_0)
			end, 1, -1)

			var_0_1:Start()
		end

		return
	end

	var_0_3()
	arg_2_0:ReturnHome(var_2_0.tip)
end

function var_0_0.ReturnHome(arg_4_0, arg_4_1)
	local var_4_0 = getProxy(ContextProxy):getCurrentContext()

	if not var_4_0 or var_4_0.mediator == LoginMediator then
		return
	end

	if arg_4_1 then
		pg.TipsMgr.GetInstance():ShowTips(arg_4_1)
	end

	if var_4_0.mediator == NewMainMediator then
		for iter_4_0 = #var_4_0.children, 1, -1 do
			arg_4_0:sendNotification(GAME.REMOVE_LAYERS, {
				context = var_4_0.children[iter_4_0]
			})
		end

		return
	end

	local var_4_1 = var_4_0:retriveLastChild()

	if var_4_1 and var_4_1 ~= var_4_0 then
		arg_4_0:sendNotification(GAME.REMOVE_LAYERS, {
			context = var_4_1
		})
	end

	arg_4_0:sendNotification(GAME.GO_SCENE, SCENE.MAINUI)
end

return var_0_0
