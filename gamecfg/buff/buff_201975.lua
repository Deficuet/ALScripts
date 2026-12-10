return {
	time = 10,
	name = "2026信标BOSS 可怖meta 咏唱成功（最后一次）",
	init_effect = "",
	stack = 1,
	id = 201975,
	picture = "",
	last_effect = "Bodongquan02",
	effect_list = {
		{
			type = "BattleBuffCastSkill",
			trigger = {
				"onAttach"
			},
			arg_list = {
				skill_id = 201974,
				target = "TargetSelf"
			}
		},
		{
			type = "BattleBuffAddBuff",
			trigger = {
				"onAttach"
			},
			arg_list = {
				buff_id = 201980,
				target = "TargetHarmFarthest"
			}
		}
	}
}
