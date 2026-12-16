return {
	init_effect = "",
	name = "",
	time = 5,
	picture = "",
	desc = "标记",
	stack = 1,
	id = 153205,
	icon = 153220,
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffAddTag",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				tag = "LoveAdventCannonForm"
			}
		}
	}
}
