return {
	effect_list = {
		{
			type = "BattleBuffCount",
			trigger = {
				"onFire"
			},
			arg_list = {
				countTarget = 15,
				countType = 30770,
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
				skill_id = 30771,
				countType = 30770
			}
		}
	},
	{
		desc = "主炮每进行15次攻击，触发专属弹幕-空想I"
	},
	desc_get = "主炮每进行15次攻击，触发专属弹幕-空想I",
	name = "专属弹幕-空想I",
	init_effect = "",
	time = 0,
	color = "red",
	picture = "",
	desc = "主炮每进行15次攻击，触发专属弹幕-空想I",
	stack = 1,
	id = 30771,
	icon = 30770,
	last_effect = ""
}
