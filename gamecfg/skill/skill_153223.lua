return {
	uiEffect = "",
	name = "",
	cd = 0,
	castCV = "skill",
	id = 153223,
	picture = "0",
	desc = "",
	aniEffect = {
		effect = "kongxiang_jineng",
		offset = {
			0,
			-2,
			0
		}
	},
	effect_list = {
		{
			type = "BattleSkillAddBuff",
			casterAniEffect = "",
			target_choise = "TargetHarmRandomByWeight",
			targetAniEffect = "",
			arg_list = {
				buff_id = 153229
			}
		},
		{
			type = "BattleSkillAddBuff",
			casterAniEffect = "",
			target_choise = "TargetSelf",
			targetAniEffect = "",
			arg_list = {
				buff_id = 153225
			}
		}
	}
}
