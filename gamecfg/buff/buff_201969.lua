return {
	time = 0,
	name = "2026信标BOSS 可怖meta 咏唱成功后自身永久增伤",
	init_effect = "",
	stack = 99,
	id = 201969,
	picture = "",
	last_effect = "",
	effect_list = {
		{
			type = "BattleBuffAddAttr",
			trigger = {
				"onAttach",
				"onStack",
				"onRemove"
			},
			arg_list = {
				attr = "damageRatioBullet",
				number = 0.05
			}
		}
	}
}
