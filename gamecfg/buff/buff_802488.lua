return {
	init_effect = "",
	name = "定身",
	time = 1.5,
	picture = "",
	desc = "",
	stack = 1,
	id = 802488,
	icon = 802480,
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffStun",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {}
		},
		{
			type = "BattleBuffAddTag",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				tag = "stuned"
			}
		}
	}
}
