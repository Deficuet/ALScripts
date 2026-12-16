local var_0_0 = class("CgSkinShopMediator", import("...base.ContextMediator"))

function var_0_0.register(arg_1_0)
	return
end

function var_0_0.initNotificationHandleDic(arg_2_0)
	arg_2_0.handleDic = {
		[NewShopMainScene.CLOSE_ALL_LAYER] = function(arg_3_0, arg_3_1)
			arg_3_0.viewComponent:closeView()
		end,
		[PlayerProxy.UPDATED] = function(arg_4_0, arg_4_1)
			arg_4_0.viewComponent:UpdateMainView(nil)
		end,
		[GAME.CG_SKIN_CHARGE_DONE] = function(arg_5_0, arg_5_1)
			arg_5_0:addSubLayers(Context.New({
				mediator = NewCgSkinMediator,
				viewComponent = NewCgSkinLayer,
				data = {
					cg_list = arg_5_1:getBody()
				}
			}))
		end
	}
end

return var_0_0
