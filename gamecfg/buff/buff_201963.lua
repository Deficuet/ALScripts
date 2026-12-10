return {
	init_effect = "",
	name = "2026信标BOSS 可怖meta 高速咏唱印记",
	time = 0,
	stack = 99,
	id = 201963,
	picture = "",
	last_effect = "kebu_alter_sign",
	last_effect_stack_text = {
		node = "scale/stack/text"
	},
	effect_list = {
		{
			type = "BattleBuffAddTag",
			trigger = {
				"onAttach",
				"onRemove"
			},
			arg_list = {
				tag = "instant"
			}
		}
	}
}
