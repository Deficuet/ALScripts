local var_0_0 = class("TowerClimbingResMgr")
local var_0_1 = {
	salatuojia = "TowerClimbingPlayer1"
}

local function var_0_2(arg_1_0)
	return var_0_1[arg_1_0]
end

function var_0_0.GetBlock(arg_2_0, arg_2_1)
	LoadAnyAsync("ui/" .. arg_2_0, "", typeof(GameObject), arg_2_1)
end

function var_0_0.GetPlayer(arg_3_0, arg_3_1)
	local var_3_0 = var_0_2(arg_3_0)

	assert(var_3_0, arg_3_0)
	LoadAnyAsync("ui/" .. var_3_0, "", typeof(GameObject), arg_3_1)
end

function var_0_0.GetGround(arg_4_0, arg_4_1)
	LoadAnyAsync("ui/" .. arg_4_0, "", typeof(GameObject), arg_4_1)
end

function var_0_0.ReturnBlock(arg_5_0, arg_5_1)
	Destroy(arg_5_1)
end

function var_0_0.ReturnPlayer(arg_6_0, arg_6_1)
	local var_6_0 = var_0_2(arg_6_0)

	assert(var_6_0, arg_6_0)
	Destroy(arg_6_1)
end

function var_0_0.ReturnGround(arg_7_0, arg_7_1)
	Destroy(arg_7_1)
end

return var_0_0
