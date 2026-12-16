return {
	desc_get = "",
	name = "",
	init_effect = "",
	time = 2,
	color = "blue",
	picture = "",
	desc = "减速回复",
	stack = 1,
	id = 153176,
	icon = 153170,
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffFixVelocity",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				add = 0,
				mul = -8000
			}
		},
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onUpdate"
			},
			arg_list = {
				quota = 4,
				time = 0.4,
				target = "TargetSelf",
				skill_id = 153176
			}
		},
		{
			type = "BattleBuffCleanse",
			trigger = {
				"onRemove"
			},
			arg_list = {
				buff_id_list = {
					153177
				}
			}
		}
	}
}
