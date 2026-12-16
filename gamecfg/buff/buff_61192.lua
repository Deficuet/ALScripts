return {
	init_effect = "",
	name = "",
	time = 15,
	color = "red",
	picture = "",
	desc = "",
	stack = 1,
	id = 61192,
	icon = 61190,
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffShield",
			trigger = {
				"onStack",
				"onTakeDamage"
			},
			arg_list = {
				maxHPRatio = 0.02
			}
		}
	}
}
