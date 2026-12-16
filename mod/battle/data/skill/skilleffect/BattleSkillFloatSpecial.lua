ys = ys or {}

local var_0_0 = ys

var_0_0.Battle.BattleSkillFloatSpecial = class("BattleSkillFloatSpecial", var_0_0.Battle.BattleSkillEffect)
var_0_0.Battle.BattleSkillFloatSpecial.__name = "BattleSkillFloatSpecial"

local var_0_1 = var_0_0.Battle.BattleSkillFloatSpecial

function var_0_1.Ctor(arg_1_0, arg_1_1, arg_1_2)
	var_0_1.super.Ctor(arg_1_0, arg_1_1, arg_1_2)

	arg_1_0._prefabName = arg_1_0._tempData.arg_list.prefabName
end

function var_0_1.DoDataEffect(arg_2_0, arg_2_1)
	arg_2_0:doSkillFloatSpecial(arg_2_1)
end

function var_0_1.DoDataEffectWithoutTarget(arg_3_0, arg_3_1)
	arg_3_0:doSkillFloatSpecial(arg_3_1)
end

function var_0_1.doSkillFloatSpecial(arg_4_0, arg_4_1)
	var_0_0.Battle.BattleDataProxy.GetInstance():DispatchSkillFloatSpecial(arg_4_0._prefabName, arg_4_1:GetIFF())
end
