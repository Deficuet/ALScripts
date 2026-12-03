local var_0_0 = class("MainManualsSequence")

function var_0_0.Execute(arg_1_0, arg_1_1)
	local var_1_0 = not getProxy(RefluxProxy):isActive() and getProxy(PlayerProxy):getRawData().level >= 10
	local var_1_1 = getProxy(RefluxProxy):NeedAutoOpen()

	if var_1_0 and var_1_1 then
		getProxy(RefluxProxy):SetAutoPopFlag(true)
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.MANUALS)
	else
		arg_1_1()
	end
end

return var_0_0
