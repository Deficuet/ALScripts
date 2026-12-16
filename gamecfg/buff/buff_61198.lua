return {
	init_effect = "",
	name = "战术模拟关表现用",
	time = 4,
	color = "red",
	picture = "",
	desc = "",
	stack = 1,
	id = 61198,
	icon = 61190,
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onUpdate"
			},
			arg_list = {
				quota = 1,
				time = 3,
				target = "TargetSelf",
				skill_id = 61198
			}
		}
	}
}
