return {
	time = 0,
	name = "2026诺曼底活动 潘多拉的赠礼 拟态物R标记",
	init_effect = "",
	stack = 1,
	id = 201987,
	picture = "",
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffAddTag",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				tag = "BHR"
			}
		}
	}
}
