return {
	init_effect = "",
	name = "",
	time = 3,
	color = "",
	picture = "",
	desc = "",
	stack = 1,
	id = 153208,
	icon = 153220,
	last_effect = "Darkness",
	effect_list = {
		{
			type = "BattleBuffAddAttrRatio",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				attr = "dodgeRate",
				number = -500
			}
		}
	}
}
