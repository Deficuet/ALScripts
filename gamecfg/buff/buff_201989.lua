return {
	time = 0,
	name = "2026诺曼底活动 潘多拉的赠礼 我方效果",
	init_effect = "",
	stack = 1,
	id = 201989,
	picture = "",
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffAddBuff",
			trigger = {
				"onAttach"
			},
			arg_list = {
				minTargetNumber = 1,
				buff_id = 201990,
				target = "TargetSelf",
				nationality = 97,
				check_target = {
					"TargetSelf",
					"TargetNationality"
				}
			}
		}
	}
}
