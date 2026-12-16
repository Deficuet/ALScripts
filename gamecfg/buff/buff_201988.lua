return {
	time = 0,
	name = "2026诺曼底活动 潘多拉的赠礼",
	init_effect = "",
	stack = 1,
	id = 201988,
	picture = "",
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffAura",
			trigger = {
				"onAttach"
			},
			arg_list = {
				friendly_fire = true,
				buff_id = 201989,
				cld_data = {
					box = {
						range = 300
					}
				}
			}
		},
		{
			type = "BattleBuffAura",
			trigger = {
				"onAttach"
			},
			arg_list = {
				buff_id = 201991,
				cld_data = {
					box = {
						range = 300
					}
				}
			}
		}
	}
}
