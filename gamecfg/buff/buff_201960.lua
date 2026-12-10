return {
	time = 0,
	name = "2026信标BOSS 可怖meta 监听耐久转阶段",
	init_effect = "",
	stack = 1,
	id = 201960,
	picture = "",
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onAttach",
				"onHPRatioUpdate"
			},
			arg_list = {
				quota = 1,
				skill_id = 295031,
				hpUpperBound = 0.7,
				target = "TargetSelf",
				hpLowerBound = 0.4001
			}
		},
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onAttach",
				"onHPRatioUpdate"
			},
			arg_list = {
				hpUpperBound = 0.4,
				skill_id = 295032,
				target = "TargetSelf",
				quota = 1
			}
		}
	}
}
