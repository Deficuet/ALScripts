return {
	init_effect = "",
	name = "",
	time = 5,
	color = "",
	picture = "",
	desc = "",
	stack = 1,
	id = 153217,
	icon = 80110,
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
