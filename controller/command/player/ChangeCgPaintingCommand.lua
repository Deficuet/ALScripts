local var_0_0 = class("ChangeCgPaintingCommand", pm.SimpleCommand)

function var_0_0.execute(arg_1_0, arg_1_1)
	local var_1_0 = arg_1_1:getBody().id

	pg.ConnectionMgr.GetInstance():Send(11036, {
		id = var_1_0
	}, 11037, function(arg_2_0)
		if arg_2_0.result == 0 then
			local var_2_0 = getProxy(PlayerProxy):getRawData()

			var_2_0.cgCharacter = var_1_0

			getProxy(PlayerProxy):updatePlayer(var_2_0)
		end
	end)
end

return var_0_0
