return {
	time = 5,
	name = "2026诺曼底活动 Z46meta 震荡波效果",
	init_effect = "",
	stack = 1,
	id = 201994,
	picture = "",
	last_effect = "xuanyun",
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
				mul = -4000
			}
		},
		{
			type = "BattleBuffAddAttrRatio",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				attr = "dodgeRate",
				number = -1000
			}
		}
	}
}
