return {
	time = 2,
	name = "2026诺曼底活动 剧情战 诺曼底开幕弹条",
	init_effect = "",
	stack = 1,
	id = 201999,
	picture = "",
	last_effect = "",
	desc = "",
	effect_list = {
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onRemove"
			},
			arg_list = {
				skill_id = 201999,
				target = "TargetSelf"
			}
		}
	}
}
