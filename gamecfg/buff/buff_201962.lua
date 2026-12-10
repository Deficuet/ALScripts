return {
	time = 0,
	name = "2026信标BOSS 可怖meta 损失耐久时获得印记",
	init_effect = "",
	stack = 1,
	id = 201962,
	picture = "",
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffCount",
			trigger = {
				"onHPRatioUpdate"
			},
			arg_list = {
				maxHPRatio = 0.25,
				keep = true,
				countTarget = 1,
				countType = 201962
			}
		},
		{
			type = "BattleBuffAddBuff",
			trigger = {
				"onBattleBuffCount"
			},
			arg_list = {
				buff_id = 201963,
				target = "TargetSelf",
				countType = 201962
			}
		}
	}
}
