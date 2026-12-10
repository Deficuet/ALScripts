local var_0_0 = class("GuildBasePage", import("...base.BaseSubView"))

function var_0_0.getUIName(arg_1_0)
	local var_1_0, var_1_1 = arg_1_0:getTargetUI()
	local var_1_2 = getProxy(GuildProxy):getRawData()

	if not var_1_2 then
		return arg_1_0.uiname
	end

	local var_1_3 = var_1_2:getFaction()

	if var_1_3 == GuildConst.FACTION_TYPE_BLHX then
		arg_1_0.uiname = var_1_0
	elseif var_1_3 == GuildConst.FACTION_TYPE_CSZZ then
		arg_1_0.uiname = var_1_1
	end

	return arg_1_0.uiname
end

function var_0_0.getTargetUI(arg_2_0)
	assert(false)
end

return var_0_0
