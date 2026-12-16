return {
	effect_list = {
		{
			type = "BattleBuffCount",
			trigger = {
				"onFire"
			},
			arg_list = {
				countTarget = 8,
				countType = 30760,
				index = {
					1
				}
			}
		},
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onBattleBuffCount"
			},
			arg_list = {
				target = "TargetSelf",
				skill_id = 30762,
				countType = 30760
			}
		}
	},
	{
		desc = "主炮每进行8次攻击，触发专属弹幕-乔治·莱格II"
	},
	desc_get = "主炮每进行8次攻击，触发专属弹幕-乔治·莱格II",
	name = "专属弹幕-乔治·莱格II",
	init_effect = "",
	time = 0,
	color = "red",
	picture = "",
	desc = "主炮每进行8次攻击，触发专属弹幕-乔治·莱格II",
	stack = 1,
	id = 30762,
	icon = 30760,
	last_effect = ""
}
