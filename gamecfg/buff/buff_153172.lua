return {
	desc_get = "",
	name = "定身",
	init_effect = "",
	time = 1,
	color = "blue",
	picture = "",
	desc = "航速变为0，之后2秒内逐渐恢复",
	stack = 1,
	id = 153172,
	icon = 153170,
	last_effect = "Darkness",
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
		},
		{
			type = "BattleBuffAddBuff",
			trigger = {
				"onRemove"
			},
			arg_list = {
				buff_id = 153176,
				target = "TargetSelf"
			}
		}
	}
}
