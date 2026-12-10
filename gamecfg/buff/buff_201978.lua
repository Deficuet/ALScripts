return {
	time = 4,
	name = "2026信标BOSS 可怖meta 冰之奥秘 减速",
	init_effect = "",
	stack = 1,
	id = 201978,
	picture = "",
	last_effect = "dh_lengdongfeidan_dongjie",
	effect_list = {
		{
			type = "BattleBuffFixVelocity",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				add = 0,
				mul = -6000
			}
		}
	}
}
