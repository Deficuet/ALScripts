return {
	effect_list = {
		{
			type = "BattleBuffCount",
			trigger = {
				"onFire"
			},
			arg_list = {
				countTarget = 12,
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
				skill_id = 30761,
				countType = 30760
			}
		}
	},
	{
		desc = "主炮每进行12次攻击，触发专属弹幕-乔治·莱格I"
	},
	desc_get = "主炮每进行12次攻击，触发专属弹幕-乔治·莱格I",
	name = "专属弹幕-乔治·莱格I",
	init_effect = "",
	time = 0,
	color = "red",
	picture = "",
	desc = "主炮每进行12次攻击，触发专属弹幕-乔治·莱格I",
	stack = 1,
	id = 30761,
	icon = 30760,
	last_effect = ""
}
