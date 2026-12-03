local var_0_0 = class("WorldPortShoppingCommand", pm.SimpleCommand)

function var_0_0.execute(arg_1_0, arg_1_1)
	local var_1_0 = arg_1_1:getBody().goodsList

	if not var_1_0 or not next(var_1_0) then
		return
	end

	local var_1_1 = {}
	local var_1_2 = {}

	for iter_1_0, iter_1_1 in pairs(var_1_0) do
		if iter_1_1.vo.count < iter_1_1.buyCount then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

			return
		end

		local var_1_3 = iter_1_1.vo.moneyItem
		local var_1_4 = var_1_3.type .. "_" .. var_1_3.id

		var_1_2[var_1_4] = var_1_2[var_1_4] or {
			total = 0,
			type = var_1_3.type,
			id = var_1_3.id,
			drop = var_1_3
		}
		var_1_2[var_1_4].total = var_1_2[var_1_4].total + var_1_3.count * iter_1_1.buyCount

		table.insert(var_1_1, {
			key = iter_1_0,
			value = iter_1_1.buyCount
		})
	end

	for iter_1_2, iter_1_3 in pairs(var_1_2) do
		if iter_1_3.drop:getOwnedCount() < iter_1_3.total then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buyProp_noResource_error", iter_1_3.drop:getName()))

			return
		end
	end

	pg.ConnectionMgr.GetInstance():Send(33411, {
		shop_type = 1,
		goods_list = var_1_1
	}, 33412, function(arg_2_0)
		if arg_2_0.result == 0 then
			for iter_2_0, iter_2_1 in pairs(var_1_2) do
				reducePlayerOwn(Drop.New({
					type = iter_2_1.type,
					id = iter_2_1.id,
					count = iter_2_1.total
				}))
			end

			for iter_2_2, iter_2_3 in pairs(var_1_0) do
				iter_2_3.vo:UpdateCount(iter_2_3.vo.count - iter_2_3.buyCount)
			end

			local var_2_0 = nowWorld()
			local var_2_1 = var_2_0:GetActiveMap():GetPort()
			local var_2_2 = underscore.filter(var_2_1.goods, function(arg_3_0)
				return arg_3_0.count > 0
			end)

			var_2_0:GetAtlas():UpdatePortMark(var_2_1.id, #var_2_2 > 0)

			local var_2_3 = PlayerConst.addTranDrop(arg_2_0.drop_list)

			arg_1_0:sendNotification(GAME.WORLD_PORT_SHOPPING_DONE, {
				drops = var_2_3
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("world_port_shopping_error_", arg_2_0.result))
		end
	end)
end

return var_0_0
