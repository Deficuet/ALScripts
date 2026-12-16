return {
	desc_get = "",
	name = "",
	init_effect = "",
	time = 0,
	color = "yellow",
	picture = "",
	desc = "支援攻击计时",
	stack = 1,
	id = 153191,
	icon = 153190,
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onUpdate"
			},
			arg_list = {
				quota = 1,
				time = 18,
				skill_id = 153191
			}
		}
	}
}
