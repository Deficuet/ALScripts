return {
	time = 0.5,
	name = "2026诺曼底活动 剧情战 塞壬支援",
	init_effect = "",
	stack = 1,
	id = 202005,
	picture = "",
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffAddBuff",
			trigger = {
				"onAttach",
				"onStack"
			},
			arg_list = {
				buff_id = 202006,
				maxTargetNumber = 4,
				check_target = {
					"TargetEntityUnit",
					"TargetShipTag"
				},
				ship_tag_list = {
					"TAG1"
				}
			}
		}
	}
}
