return {
	time = 5,
	name = "2026信标BOSS 可怖meta 雷之奥秘 破甲",
	init_effect = "",
	stack = 10,
	id = 201979,
	picture = "",
	last_effect = "Pojia02",
	desc = "",
	effect_list = {
		{
			type = "BattleBuffAddAttr",
			trigger = {
				"onAttach",
				"onStack",
				"onRemove"
			},
			arg_list = {
				attr = "injureRatio",
				number = 0.1
			}
		}
	}
}
