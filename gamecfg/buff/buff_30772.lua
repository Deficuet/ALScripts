return {
	effect_list = {
		{
			type = "BattleBuffCount",
			trigger = {
				"onFire"
			},
			arg_list = {
				countType = 30770,
				countTarget = 10,
				gunnerBonus = true,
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
				skill_id = 30772,
				countType = 30770
			}
		}
	},
	{
		desc = "主炮每进行8次攻击，触发专属弹幕-空想II"
	},
	desc_get = "主炮每进行10次攻击，触发专属弹幕-空想II",
	name = "专属弹幕-空想II",
	init_effect = "",
	time = 0,
	color = "red",
	picture = "",
	desc = "主炮每进行10次攻击，触发专属弹幕-空想II",
	stack = 1,
	id = 30772,
	icon = 30770,
	last_effect = ""
}
