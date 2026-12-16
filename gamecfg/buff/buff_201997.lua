return {
	time = 8,
	name = "2026诺曼底活动 EX普通 秩序重塑",
	init_effect = "qiuxingshandian_beiji",
	stack = 1,
	id = 201997,
	picture = "",
	last_effect = "nuomandi_sign",
	desc = "",
	effect_list = {
		{
			type = "BattleBuffFixVelocity",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				add = 0,
				mul = -3000
			}
		},
		{
			type = "BattleBuffAddAttr",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				attr = "injureRatio",
				number = 0.4
			}
		}
	}
}
