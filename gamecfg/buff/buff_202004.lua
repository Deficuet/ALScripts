return {
	time = 0,
	name = "2026诺曼底活动 剧情战 塞壬支援",
	init_effect = "",
	stack = 1,
	id = 202004,
	picture = "",
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffAddBuff",
			trigger = {
				"onUpdate"
			},
			arg_list = {
				buff_id = 202005,
				target = "TargetSelf",
				time = 1
			}
		},
		{
			type = "BattleBuffAddBuff",
			trigger = {
				"onUpdate"
			},
			arg_list = {
				buff_id = 202007,
				target = "TargetSelf",
				time = 2
			}
		}
	}
}
