return {
	time = 0,
	name = "2026信标BOSS 可怖meta 阶段标记",
	init_effect = "",
	stack = 1,
	id = 295034,
	picture = "",
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffAddTag",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				tag = "phase4"
			}
		}
	}
}
