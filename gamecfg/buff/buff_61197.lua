return {
	init_effect = "",
	name = "",
	time = 11,
	color = "red",
	picture = "",
	desc = "",
	stack = 1,
	id = 61197,
	icon = 61190,
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onUpdate"
			},
			arg_list = {
				target = "TargetSelf",
				time = 10,
				skill_id = 61197
			}
		}
	}
}
